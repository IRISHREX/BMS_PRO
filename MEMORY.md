# Memory

> Rule: Maximum 500 lines. If this file exceeds 500 lines, delete the initial (oldest) memory entries to stay within 500 lines.

## 1. Run Smart Hospital project locally (2026-12-29)
- **Title**: Run the Smart Hospital PHP/CodeIgniter project locally.
- **Steps Taken**:
  - Inspected workspace structure (`smart_hospital_src/`, `router.php`, `application/config/database.php`, `application/config/config.php`).
  - Verified PHP 8.2.12 (`C:\xampp2\php\php.exe`) and MySQL connectivity to `new_schema` on `localhost:3306` (207 tables).
  - Started the PHP built-in development server on `localhost:8080` using `smart_hospital_src/router.php` and verified HTTP 200 response.
- **Resolution**: Project is running locally at `http://localhost:8080` and connected to the `new_schema` database.

## 2. Create AGENT.md, TASK.md, and MEMORY.md (2026-12-29)
- **Title**: Create `AGENT.md`, `TASK.md`, and `MEMORY.md` with rules to maintain memory (max 500 lines, FIFO trimming, structured with title, steps taken, resolution) and one-liner tasks (states: `pending`, `completed`, `canceled`, with inline update timestamp).
- **Steps Taken**:
  - Checked that `AGENT.md`, `TASK.md`, and `MEMORY.md` did not already exist in the repository root.
  - Created `AGENT.md` defining the memory (500-line cap, FIFO pruning, required fields) and task (one-liner, 3 states, inline update timestamp) rules.
  - Created `TASK.md` and `MEMORY.md` initialized with the current session's tasks and memory entries.
- **Resolution**: All three files are created in the workspace root and populated according to the rules.

## 3. Add Git workflow rule to AGENT.md (2026-12-29)
- **Title**: Add a rule in `AGENT.md` requiring `git pull` before starting any new task and committing and pushing changes after completing a task.
- **Steps Taken**:
  - Added Section 3 (`Git Workflow`) to `AGENT.md` specifying `git pull` before new tasks and proper commit + `git push` after task completion.
  - Updated `TASK.md` and `MEMORY.md` to track the rule addition.
- **Resolution**: `AGENT.md`, `TASK.md`, and `MEMORY.md` are updated with the Git workflow rule.

## 4. Fetch latest code from SSH (2026-12-29)
- **Title**: Fetch the latest code from the Hostinger SSH server (`u832627210@147.93.17.56:65002`, `domains/mkinfotrack.com/public_html/hospital`).
- **Steps Taken**:
  - Ran `git pull` before starting the task.
  - Connected via Python `paramiko` over SSH/SFTP, archived the remote `hospital/` directory (excluding `application/third_party`, cache, and logs), and downloaded it in chunks.
  - Diffed the extracted files against `smart_hospital_src/`: found `setup.php`, `database/hospitalData.sql`, runtime-generated `uploads/`/`captcha_images/`, and environment-specific `application/config/database.php`.
  - Copied `setup.php` and `database/hospitalData.sql` into `smart_hospital_src/` while preserving local `application/config/database.php`.
- **Resolution**: Latest code from SSH (`setup.php` and `database/hospitalData.sql`) is synced into `smart_hospital_src/`, `TASK.md` and `MEMORY.md` are updated, and changes are committed and pushed to Git.

## 5. Pharmacy Purchase: Purchase Date, Stripe Qty, Free Qty & Auto-Calculation (2026-12-29)
- **Title**: Add `Purchase Date` (after MRP), `Stripe Qty` (after Packing Qty), and `Free Qty` (before Tax) to `/admin/pharmacy/purchase`, make `Quantity` readonly with formula `(Packing Qty * Stripe Qty) + Free Qty`, exclude `Free Qty` from `Amount`, and persist/display in DB, Edit, and Print views.
- **Steps Taken**:
  - Added `purchase_date` (`DATE NULL`), `stripe_qty` (`INT NOT NULL DEFAULT 0`), and `free_qty` (`INT NOT NULL DEFAULT 0`) columns to `new_schema.medicine_batch_details`.
  - Updated `purchase.php` and `editSupplierBill.php` with the 3 new inputs, `readonly` `Quantity`, and updated `update_amount()` / `multiply()` formulas (`quantity = packing_qty * stripe_qty + free_qty`, `amount` billed on `packing_qty * stripe_qty` only).
  - Updated `Pharmacy::addBillSupplier()` and `Pharmacy::updateSupplierBill()` to save `purchase_date`, `stripe_qty`, and `free_qty` (guarded with `field_exists`).
  - Updated `printPurchase.php` and `printSupplierBill.php` to display the 3 new columns and verified all 5 PHP files with `php -l`.
- **Resolution**: Implemented, syntax-checked, and pushed to Git.

## 6. Fix Billing Discount, PDF, Combined Pathology/Radiology, Pharmacy Tax & Extra Stock (2026-12-30)
- **Title**: Fix flat discount amount calculation, show original test amounts in billing PDFs, add combined Pathology & Radiology booking with merged/separate bill print, verify pharmacy purchase fields (already in `e7026514`), remove tax from pharmacy Generate Bill & Sale Return, and fix Medicine Extra Stock save & history.
- **Steps Taken**:
  - Updated discount handlers in `bill/pathology/pathology.php`, `bill/radiology/radiology.php`, `pathology/reportDetail.php`, and `radio/reportDetail.php` to deduct exact entered flat discount amount and avoid ReferenceError on `get_percentage`.
  - Updated `pathology/_getBillDetails.php` and `radio/_getBillDetails.php` line-item amount column to display original `apply_charge`.
  - Added combined Pathology & Radiology billing (`Bill::combined`, `get_combined_test_details`, `add_combined_bill`, `print_combined_bill`, `combined_patho_radio.php`, `_print_combined_bill.php`) with merged + department-wise separate print buttons and dashboard/index links.
  - Verified commit `e7026514` covers `purchase_date`, `stripe_qty`, `free_qty` and auto-calculation on pharmacy purchase; added the missing columns to `hospitalData.sql`.
  - Removed visible tax columns/summary rows and excluded tax from calculations in `_createBill.php`, `_editBill.php`, `_createSaleReturn.php`, `pharmacyBill.php`, `saleReturnBills.php`, and `pharmacy/_getBillDetails.php`.
  - Added auto-creation of missing `medicine_extra_stock` table in `Pharmacy_model::ensureExtraStockTable()` and `hospitalData.sql`, guarded expiry parsing and DB return check in `Pharmacy::addExtraStock()`, removed duplicate hidden input, and added AJAX error handlers in `search.php`.
  - Verified all 20 touched PHP files with `php -l` (0 errors).
- **Resolution**: All 6 requested items are implemented and syntax-verified cleanly.

## 7. Discount Cap at Subtotal & Combined Billing Report Date Auto-Advance (2026-12-30)
- **Title**: Cap flat discount amount at subtotal on /admin/bill/pathology and /admin/bill/radiology so Net Amount never goes negative; auto-advance Report Date by Report Days when selecting a test on /admin/bill/combined.
- **Steps Taken**:
  - Added clamping logic in discount handlers of `bill/pathology/pathology.php`, `bill/radiology/radiology.php`, `pathology/reportDetail.php`, `radio/reportDetail.php`: entering a discount > subtotal caps it at subtotal (`100.00%`), Net Amount becomes `0.00`.
  - Added Report Date auto-advance in `bill/combined_patho_radio.php`: selecting a test with `Report Days > 0` sets `Report Date` to `today + report_days` via `SHPicker.setDate` / `moment` / fallback date formatting.
  - Verified all 5 patched PHP files with `php -l` locally and remotely (0 lint errors).
  - Committed `7fabc83f` on branch `fix/billing-pharmacy-updates` and pushed to GitHub.
  - Deployed directly into `domains/mkinfotrack.com/public_html/hospital` on `u832627210@147.93.17.56:65002`; `application/config/database.php` left untouched.
- **Resolution**: Patch committed, pushed to GitHub, deployed live, and syntax-verified cleanly.

## 8. Fix Exact Sale Return Flat Discount & Header Purchase Date (2026-12-30)
- **Title**: Fix Sale Return discount rounding bug (`PHAB4`: `1200` with `200` discount showing `200.04` / `999.96` instead of `200.00` / `1000.00`) and add `Purchase Date` next to `Bill Date` in Pharmacy Purchase modal header.
- **Steps Taken**:
  - Updated `sr_loadBill()` and `sr_update_amount()` in `views/admin/pharmacy/pharmacyBill.php` to store original bill `total` and `discount` and compute exact proportional discount `(grandTotal * orig_discount) / orig_total` in `bill_ratio` mode (manual `%` override still supported).
  - Updated `Pharmacy_model::addSaleReturn()` to recalculate remaining bill totals using exact proportional discount and `tax = 0`.
  - Added `header_purchase_date` next to `Bill Date` (`txtDate10`) in `views/admin/pharmacy/purchase.php`, auto-filling empty row `purchase_date[]` inputs, with fallback in `Pharmacy::addBillSupplier()`.
  - Verified all 4 modified PHP files with `php -l` locally and remotely (0 errors).
- **Resolution**: Exact sale return discount (`1200 - 200 = 1000.00`, `600 - 100 = 500.00`) and header Purchase Date are committed, pushed, and deployed live.

## 9. Make Discount Amount the Source of Truth Across All Billing Pages (2027-01-02)
- **Title**: Ensure billing calculations always focus on the entered Discount ($) amount rather than Discount (%) so adding/removing/editing tests on a bill preserves the discount amount and recalculates the percentage instead of changing the discount amount.
- **Steps Taken**:
  - Updated `update_amount(__this, from_percent = false)` and split `.discount_percent` listener in `views/admin/bill/pathology/pathology.php`, `views/admin/bill/radiology/radiology.php`, `views/admin/pathology/reportDetail.php`, and `views/admin/radio/reportDetail.php` so all test/price/qty/tax changes preserve `.discount` and recalculate `.discount_percent` via `update_amount_by_discount()`. Only typing into `.discount_percent` recalculates `.discount`.
  - Updated `recalc()` in `views/admin/bill/combined_patho_radio.php` to reset `discountMode = 'amount'` after applying a percentage entry so subsequent test changes preserve `#cb_discount`.
  - Verified all 5 modified PHP files with `php -l` (0 syntax errors).
- **Resolution**: Implemented across all billing pages, syntax-checked, and pushed to `fix/billing-pharmacy-updates`.
