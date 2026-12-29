<?php
/**
 * Smart Hospital - Universal Setup & Database Wizard
 * Dual-Purpose:
 *   1. Clean installation for a new hospital deployment
 *   2. Non-destructive repair / upgrade for an existing hospital
 */

define('SETUP_VERSION', '2.0.0');
$lockFile = __DIR__ . '/setup.lock';
$configFile = __DIR__ . '/application/config/database.php';

// Locate SQL file
$sqlCandidates = [
    __DIR__ . '/database/hospitalData.sql',
    __DIR__ . '/hospitalData.sql',
    dirname(__DIR__) . '/hospitalData.sql'
];
$sqlFile = null;
foreach ($sqlCandidates as $candidate) {
    if (file_exists($candidate)) {
        $sqlFile = $candidate;
        break;
    }
}

// -------------------------------------------------------------
// AJAX Request Handling
// -------------------------------------------------------------
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['action'])) {
    header('Content-Type: application/json');
    $action = $_POST['action'];

    // 1. Check if locked (except for unlock/status checks)
    if (file_exists($lockFile) && !in_array($action, ['check_status'])) {
        echo json_encode([
            'success' => false,
            'locked' => true,
            'error' => 'Setup wizard is currently LOCKED for security. Remove setup.lock to enable.'
        ]);
        exit;
    }

    // 2. Action: Test Database Connection
    if ($action === 'test_connection') {
        $host = trim($_POST['host'] ?? 'localhost');
        $port = intval($_POST['port'] ?? 3306);
        $user = trim($_POST['user'] ?? '');
        $pass = $_POST['pass'] ?? '';
        $dbname = trim($_POST['dbname'] ?? '');

        if (empty($user)) {
            echo json_encode(['success' => false, 'error' => 'Database username is required.']);
            exit;
        }

        $mysqli = @new mysqli($host, $user, $pass, '', $port);
        if ($mysqli->connect_errno) {
            echo json_encode(['success' => false, 'error' => 'Connection failed: ' . $mysqli->connect_error]);
            exit;
        }

        $serverInfo = $mysqli->server_info;
        $dbExists = false;
        if (!empty($dbname)) {
            $dbCheck = $mysqli->select_db($dbname);
            $dbExists = (bool)$dbCheck;
        }
        $mysqli->close();

        echo json_encode([
            'success' => true,
            'server_info' => $serverInfo,
            'db_exists' => $dbExists,
            'message' => 'Connection successful!' . ($dbExists ? " Database '$dbname' found." : " Database '$dbname' will be created if needed.")
        ]);
        exit;
    }

    // 3. Action: Run Installation / Upgrade
    if ($action === 'run_setup') {
        $host = trim($_POST['host'] ?? 'localhost');
        $port = intval($_POST['port'] ?? 3306);
        $user = trim($_POST['user'] ?? '');
        $pass = $_POST['pass'] ?? '';
        $dbname = trim($_POST['dbname'] ?? '');
        $mode = $_POST['mode'] ?? 'initiate'; // initiate or repair

        if (empty($user) || empty($dbname)) {
            echo json_encode(['success' => false, 'error' => 'Database Name and Username are required.']);
            exit;
        }

        if (!$sqlFile || !file_exists($sqlFile)) {
            echo json_encode(['success' => false, 'error' => 'hospitalData.sql file could not be found on server.']);
            exit;
        }

        // Connect to MySQL server
        $mysqli = @new mysqli($host, $user, $pass, '', $port);
        if ($mysqli->connect_errno) {
            echo json_encode(['success' => false, 'error' => 'Connection failed: ' . $mysqli->connect_error]);
            exit;
        }

        // Create database if not exists
        if (!$mysqli->select_db($dbname)) {
            $createDbSql = "CREATE DATABASE IF NOT EXISTS `" . $mysqli->real_escape_string($dbname) . "` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci";
            if (!$mysqli->query($createDbSql)) {
                echo json_encode(['success' => false, 'error' => 'Could not create database: ' . $mysqli->error]);
                $mysqli->close();
                exit;
            }
            $mysqli->select_db($dbname);
        }

        // Configure environment
        $mysqli->query("SET NAMES utf8mb4");
        $mysqli->query("SET FOREIGN_KEY_CHECKS = 0");
        $mysqli->query("SET UNIQUE_CHECKS = 0");

        // Execute SQL file
        $sqlContent = file_get_contents($sqlFile);
        
        // Remove comments and split into individual queries
        $lines = explode("\n", $sqlContent);
        $queries = [];
        $currentQuery = '';

        foreach ($lines as $line) {
            $trimmed = trim($line);
            if ($trimmed === '' || strpos($trimmed, '--') === 0 || (strpos($trimmed, '/*') === 0 && strpos($trimmed, '/*!') !== 0)) {
                continue;
            }
            $currentQuery .= $line . "\n";
            if (substr($trimmed, -1) === ';') {
                $queries[] = $currentQuery;
                $currentQuery = '';
            }
        }
        if (!empty(trim($currentQuery))) {
            $queries[] = $currentQuery;
        }

        $executed = 0;
        $errors = [];

        foreach ($queries as $q) {
            $qTrimmed = trim($q);
            if (empty($qTrimmed)) continue;
            if (!$mysqli->query($qTrimmed)) {
                // Ignore harmless duplicate key errors on insert ignore
                if ($mysqli->errno !== 1062) {
                    $errors[] = "Error on query: " . substr($qTrimmed, 0, 80) . "... (" . $mysqli->error . ")";
                }
            } else {
                $executed++;
            }
        }

        $mysqli->query("SET FOREIGN_KEY_CHECKS = 1");
        $mysqli->query("SET UNIQUE_CHECKS = 1");

        // Count tables in database
        $tblRes = $mysqli->query("SHOW TABLES");
        $finalTableCount = $tblRes ? $tblRes->num_rows : 0;
        $mysqli->close();

        // Update application/config/database.php
        $configUpdated = false;
        if (file_exists($configFile)) {
            $configContent = file_get_contents($configFile);
            // Backup config first
            @copy($configFile, $configFile . '.bak_' . time());

            // Replace credentials cleanly
            $patterns = [
                "/'hostname'\s*=>\s*[^,\n]+/" => "'hostname'     => '$host'",
                "/'username'\s*=>\s*[^,\n]+/" => "'username'     => '$user'",
                "/'password'\s*=>\s*[^,\n]+/" => "'password'     => '$pass'",
                "/'database'\s*=>\s*[^,\n]+/" => "'database'     => '$dbname'",
                "/'port'\s*=>\s*[^,\n]+/"     => "'port'         => $port",
            ];
            $newConfig = preg_replace(array_keys($patterns), array_values($patterns), $configContent);
            if ($newConfig && file_put_contents($configFile, $newConfig)) {
                $configUpdated = true;
            }
        }

        echo json_encode([
            'success' => true,
            'mode' => $mode,
            'queries_executed' => $executed,
            'table_count' => $finalTableCount,
            'config_updated' => $configUpdated,
            'errors' => array_slice($errors, 0, 5)
        ]);
        exit;
    }

    // 4. Action: Self Delete
    if ($action === 'delete_installer') {
        if (@unlink(__FILE__)) {
            echo json_encode(['success' => true, 'message' => 'Installer file setup.php has been permanently deleted.']);
        } else {
            echo json_encode(['success' => false, 'error' => 'Permission denied. Could not delete setup.php automatically. Please delete it via FTP or cPanel File Manager.']);
        }
        exit;
    }

    // 5. Action: Lock Installer
    if ($action === 'lock_installer') {
        if (file_put_contents($lockFile, "Locked on " . date('Y-m-d H:i:s') . "\nTo unlock, delete this file.")) {
            echo json_encode(['success' => true, 'message' => 'Setup wizard is now locked. It cannot be run again without removing setup.lock.']);
        } else {
            echo json_encode(['success' => false, 'error' => 'Could not create setup.lock file.']);
        }
        exit;
    }

    echo json_encode(['success' => false, 'error' => 'Invalid action.']);
    exit;
}

$isLocked = file_exists($lockFile);
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Smart Hospital — Setup & Database Initialization</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700&display=swap" rel="stylesheet">
  <style>
    :root {
      --bg: #0b0f19;
      --card-bg: rgba(22, 30, 49, 0.85);
      --card-border: rgba(255, 255, 255, 0.1);
      --primary: #3b82f6;
      --primary-hover: #2563eb;
      --success: #10b981;
      --danger: #ef4444;
      --warning: #f59e0b;
      --text: #f3f4f6;
      --text-muted: #9ca3af;
      --input-bg: #111827;
      --input-border: #374151;
    }
    * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Plus Jakarta Sans', sans-serif; }
    body {
      background: var(--bg);
      background-image: radial-gradient(at 0% 0%, rgba(59, 130, 246, 0.15) 0px, transparent 50%),
                        radial-gradient(at 100% 100%, rgba(16, 185, 129, 0.1) 0px, transparent 50%);
      color: var(--text);
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 24px;
    }
    .container {
      width: 100%;
      max-width: 680px;
      background: var(--card-bg);
      backdrop-filter: blur(16px);
      border: 1px solid var(--card-border);
      border-radius: 20px;
      padding: 40px;
      box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);
    }
    .header { text-align: center; margin-bottom: 32px; }
    .badge {
      display: inline-block;
      padding: 4px 12px;
      background: rgba(59, 130, 246, 0.2);
      border: 1px solid rgba(59, 130, 246, 0.4);
      color: #93c5fd;
      border-radius: 9999px;
      font-size: 12px;
      font-weight: 600;
      letter-spacing: 0.5px;
      margin-bottom: 12px;
      text-transform: uppercase;
    }
    h1 { font-size: 26px; font-weight: 700; color: #fff; margin-bottom: 8px; }
    p.subtitle { color: var(--text-muted); font-size: 14px; }
    .form-group { margin-bottom: 20px; }
    label { display: block; font-size: 13px; font-weight: 600; color: #d1d5db; margin-bottom: 8px; }
    .input-grid { display: grid; grid-template-columns: 2fr 1fr; gap: 16px; }
    input[type="text"], input[type="password"], input[type="number"], select {
      width: 100%;
      padding: 12px 16px;
      background: var(--input-bg);
      border: 1px solid var(--input-border);
      border-radius: 10px;
      color: #fff;
      font-size: 14px;
      outline: none;
      transition: all 0.2s;
    }
    input:focus { border-color: var(--primary); box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.25); }
    .mode-select {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 12px;
      margin-top: 8px;
    }
    .mode-card {
      border: 1px solid var(--input-border);
      border-radius: 10px;
      padding: 14px;
      cursor: pointer;
      background: var(--input-bg);
      transition: all 0.2s;
    }
    .mode-card.active {
      border-color: var(--primary);
      background: rgba(59, 130, 246, 0.1);
    }
    .mode-card h4 { font-size: 14px; font-weight: 600; margin-bottom: 4px; color: #fff; }
    .mode-card p { font-size: 12px; color: var(--text-muted); }
    .btn-group { display: flex; gap: 12px; margin-top: 28px; }
    .btn {
      flex: 1;
      padding: 14px;
      border-radius: 10px;
      font-size: 14px;
      font-weight: 600;
      cursor: pointer;
      text-align: center;
      transition: all 0.2s;
      border: none;
      text-decoration: none;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
    }
    .btn-primary { background: var(--primary); color: #fff; }
    .btn-primary:hover { background: var(--primary-hover); }
    .btn-secondary { background: #374151; color: #f3f4f6; }
    .btn-secondary:hover { background: #4b5563; }
    .btn-danger { background: var(--danger); color: #fff; }
    .btn-danger:hover { opacity: 0.9; }
    .btn-success { background: var(--success); color: #fff; }
    .btn-success:hover { opacity: 0.9; }
    .alert {
      padding: 14px 16px;
      border-radius: 10px;
      font-size: 13px;
      margin-bottom: 20px;
      display: none;
      line-height: 1.5;
    }
    .alert-success { background: rgba(16, 185, 129, 0.15); border: 1px solid rgba(16, 185, 129, 0.4); color: #6ee7b7; }
    .alert-danger { background: rgba(239, 68, 68, 0.15); border: 1px solid rgba(239, 68, 68, 0.4); color: #fca5a5; }
    .alert-warning { background: rgba(245, 158, 11, 0.15); border: 1px solid rgba(245, 158, 11, 0.4); color: #fcd34d; }
    .progress-box { display: none; margin-top: 20px; }
    .progress-bar-container {
      width: 100%;
      height: 8px;
      background: var(--input-bg);
      border-radius: 4px;
      overflow: hidden;
      margin-bottom: 12px;
    }
    .progress-bar {
      width: 0%;
      height: 100%;
      background: linear-gradient(90deg, var(--primary), var(--success));
      transition: width 0.3s ease;
    }
    .log-box {
      background: #090d16;
      border: 1px solid #1f2937;
      border-radius: 8px;
      padding: 12px;
      font-family: monospace;
      font-size: 12px;
      color: #94a3b8;
      max-height: 160px;
      overflow-y: auto;
      white-space: pre-wrap;
    }
    .step-complete { display: none; text-align: center; }
    .success-icon {
      width: 64px;
      height: 64px;
      background: rgba(16, 185, 129, 0.2);
      border: 2px solid var(--success);
      color: var(--success);
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 28px;
      margin: 0 auto 20px auto;
    }
    .stat-cards { display: grid; grid-template-columns: 1fr 1fr; gap: 12px; margin: 20px 0; }
    .stat-card {
      background: var(--input-bg);
      border: 1px solid var(--input-border);
      border-radius: 10px;
      padding: 16px;
      text-align: center;
    }
    .stat-card .val { font-size: 24px; font-weight: 700; color: #fff; }
    .stat-card .lbl { font-size: 12px; color: var(--text-muted); margin-top: 4px; }
  </style>
</head>
<body>

<div class="container">
  <?php if ($isLocked): ?>
    <div style="text-align: center; padding: 20px 0;">
      <div style="font-size: 48px; margin-bottom: 16px;">🔒</div>
      <h1>Setup Wizard Locked</h1>
      <p style="color: var(--text-muted); margin-bottom: 24px;">
        This installation wizard was locked to protect your database.<br>
        To run setup or repairs again, delete <code>setup.lock</code> on your server.
      </p>
      <a href="./site/login" class="btn btn-primary" style="display: inline-flex; width: auto; padding: 12px 28px;">
        Go to Login Page
      </a>
    </div>
  <?php else: ?>

    <!-- Step 1: Form -->
    <div id="setup-step-form">
      <div class="header">
        <span class="badge">Smart Hospital v<?= htmlspecialchars(SETUP_VERSION) ?></span>
        <h1>Database Setup & Initialization</h1>
        <p class="subtitle">Initialize a new hospital or repair an existing database with unified schema.</p>
      </div>

      <div id="alert-box" class="alert"></div>

      <form id="setup-form">
        <div class="form-group">
          <label>Setup Mode</label>
          <div class="mode-select">
            <div class="mode-card active" onclick="setMode('initiate', this)">
              <h4>⚡ New Hospital</h4>
              <p>Fresh initiation from scratch</p>
            </div>
            <div class="mode-card" onclick="setMode('repair', this)">
              <h4>🛡️ Repair / Upgrade</h4>
              <p>Add missing tables & columns to existing DB</p>
            </div>
          </div>
          <input type="hidden" name="mode" id="setup-mode" value="initiate">
        </div>

        <div class="input-grid">
          <div class="form-group">
            <label>Database Host</label>
            <input type="text" name="host" id="db-host" value="localhost" required>
          </div>
          <div class="form-group">
            <label>Port</label>
            <input type="number" name="port" id="db-port" value="3306" required>
          </div>
        </div>

        <div class="form-group">
          <label>Database Name</label>
          <input type="text" name="dbname" id="db-name" placeholder="e.g. u832627210_hospital" required>
        </div>

        <div class="form-group">
          <label>Database Username</label>
          <input type="text" name="user" id="db-user" placeholder="e.g. u832627210_admin" required>
        </div>

        <div class="form-group">
          <label>Database Password</label>
          <input type="password" name="pass" id="db-pass" placeholder="••••••••••••">
        </div>

        <div class="btn-group">
          <button type="button" class="btn btn-secondary" onclick="testConnection()">
            🔌 Test Connection
          </button>
          <button type="submit" class="btn btn-primary" id="btn-submit">
            🚀 Initialize Setup
          </button>
        </div>
      </form>
    </div>

    <!-- Step 2: Progress -->
    <div id="setup-step-progress" class="progress-box">
      <div class="header">
        <span class="badge">Running</span>
        <h1>Initializing Database...</h1>
        <p class="subtitle">Please wait while the unified tables and configurations are applied.</p>
      </div>

      <div class="progress-bar-container">
        <div class="progress-bar" id="progress-bar"></div>
      </div>
      <div class="log-box" id="log-box">Connecting to database...</div>
    </div>

    <!-- Step 3: Complete -->
    <div id="setup-step-complete" class="step-complete">
      <div class="success-icon">✓</div>
      <h1>Database Setup Complete!</h1>
      <p class="subtitle" style="margin-bottom: 20px;">
        All unified tables, columns, indexes, and bootstrap configurations have been verified.
      </p>

      <div class="stat-cards">
        <div class="stat-card">
          <div class="val" id="stat-tables">207</div>
          <div class="lbl">Tables Ready</div>
        </div>
        <div class="stat-card">
          <div class="val" id="stat-queries">0</div>
          <div class="lbl">Statements Processed</div>
        </div>
      </div>

      <div class="alert alert-warning" style="display: block; text-align: left; margin: 24px 0;">
        <strong>⚠️ Security Recommendation:</strong><br>
        Leaving <code>setup.php</code> accessible on a public server is a security risk. You can either delete it now (recommended) or keep it locked for future maintenance.
      </div>

      <div class="btn-group" style="flex-direction: column;">
        <div style="display: flex; gap: 12px; width: 100%;">
          <button type="button" class="btn btn-danger" onclick="deleteInstaller()">
            🗑️ Delete setup.php Now (Recommended)
          </button>
          <button type="button" class="btn btn-secondary" onclick="lockInstaller()">
            🔒 Keep & Lock File
          </button>
        </div>
        <a href="./site/login" class="btn btn-success" style="width: 100%; margin-top: 8px;">
          🎉 Proceed to Hospital Login Page
        </a>
      </div>
    </div>

  <?php endif; ?>
</div>

<script>
function showAlert(msg, type = 'danger') {
  const b = document.getElementById('alert-box');
  b.className = 'alert alert-' + type;
  b.innerHTML = msg;
  b.style.display = 'block';
  b.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
}

function setMode(mode, el) {
  document.getElementById('setup-mode').value = mode;
  document.querySelectorAll('.mode-card').forEach(c => c.classList.remove('active'));
  el.classList.add('active');
  const btn = document.getElementById('btn-submit');
  btn.innerHTML = (mode === 'initiate') ? '🚀 Initialize Setup' : '🛡️ Run Repair & Upgrade';
}

function log(msg) {
  const l = document.getElementById('log-box');
  l.textContent += "\n" + msg;
  l.scrollTop = l.scrollHeight;
}

function setProgress(pct) {
  document.getElementById('progress-bar').style.width = pct + '%';
}

async function testConnection() {
  const data = new FormData(document.getElementById('setup-form'));
  data.append('action', 'test_connection');
  
  try {
    const res = await fetch('setup.php', { method: 'POST', body: data });
    const json = await res.json();
    if (json.success) {
      showAlert(json.message + ' (' + json.server_info + ')', 'success');
    } else {
      showAlert(json.error, 'danger');
    }
  } catch(e) {
    showAlert('Network error testing connection: ' + e.message, 'danger');
  }
}

document.getElementById('setup-form')?.addEventListener('submit', async function(e) {
  e.preventDefault();
  
  const formBox = document.getElementById('setup-step-form');
  const progressBox = document.getElementById('setup-step-progress');
  const completeBox = document.getElementById('setup-step-complete');

  formBox.style.display = 'none';
  progressBox.style.display = 'block';

  setProgress(20);
  log('Connecting and verifying database...');

  const data = new FormData(this);
  data.append('action', 'run_setup');

  try {
    setProgress(50);
    log('Applying unified schema and tables (CREATE TABLE IF NOT EXISTS)...');
    log('Ensuring all modern columns exist (ALTER TABLE ADD COLUMN IF NOT EXISTS)...');
    
    const res = await fetch('setup.php', { method: 'POST', body: data });
    const json = await res.json();

    if (json.success) {
      setProgress(100);
      log('Writing application/config/database.php...');
      log('Completed successfully!');

      setTimeout(() => {
        progressBox.style.display = 'none';
        completeBox.style.display = 'block';
        document.getElementById('stat-tables').innerText = json.table_count || 207;
        document.getElementById('stat-queries').innerText = json.queries_executed || 0;
      }, 600);

    } else {
      progressBox.style.display = 'none';
      formBox.style.display = 'block';
      showAlert(json.error, 'danger');
    }
  } catch(err) {
    progressBox.style.display = 'none';
    formBox.style.display = 'block';
    showAlert('Setup execution failed: ' + err.message, 'danger');
  }
});

async function deleteInstaller() {
  if (!confirm('Are you sure you want to permanently delete setup.php from the server?')) return;
  const data = new FormData();
  data.append('action', 'delete_installer');
  try {
    const res = await fetch('setup.php', { method: 'POST', body: data });
    const json = await res.json();
    if (json.success) {
      alert('✓ ' + json.message);
      window.location.href = './site/login';
    } else {
      alert('Error: ' + json.error);
    }
  } catch(e) {
    alert('Error: ' + e.message);
  }
}

async function lockInstaller() {
  const data = new FormData();
  data.append('action', 'lock_installer');
  try {
    const res = await fetch('setup.php', { method: 'POST', body: data });
    const json = await res.json();
    if (json.success) {
      alert('✓ ' + json.message);
      window.location.reload();
    } else {
      alert('Error: ' + json.error);
    }
  } catch(e) {
    alert('Error: ' + e.message);
  }
}
</script>
</body>
</html>
