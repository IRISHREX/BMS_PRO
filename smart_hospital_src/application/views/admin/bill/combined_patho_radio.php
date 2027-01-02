<?php
$currency_symbol = $this->customlib->getHospitalCurrencyFormat();
?>
<div class="row">
    <div class="col-md-12">
        <div class="card mb-3">
            <div class="card-header d-flex align-items-center justify-content-between">
                <h3 class="card-title mb-0"><i class="fas fa-notes-medical me-1"></i> Combined Pathology &amp; Radiology Billing</h3>
                <a href="<?php echo base_url('admin/bill/dashboard'); ?>" class="btn btn-sm btn-outline-secondary">
                    <i class="fa fa-arrow-left me-1"></i> <?php echo $this->lang->line('back'); ?>
                </a>
            </div>
            <form id="combinedBillForm" method="post" accept-charset="utf-8">
                <?php echo $this->customlib->getCSRF(); ?>
                <div class="card-body">
                    <div class="row g-3 mb-3">
                        <div class="col-md-4">
                            <label class="form-label fw-semibold"><?php echo $this->lang->line('patient'); ?> <small class="req">*</small></label>
                            <select name="patientid" id="cb_patientid" class="form-control select2" required>
                                <option value=""><?php echo $this->lang->line('select_patient'); ?></option>
                                <?php foreach ($patients as $p) { ?>
                                    <option value="<?php echo $p['id']; ?>"><?php echo html_escape($p['patient_name'] . ' (' . $p['id'] . ')'); ?></option>
                                <?php } ?>
                            </select>
                        </div>
                        <div class="col-md-3">
                            <label class="form-label fw-semibold"><?php echo $this->lang->line('date'); ?> <small class="req">*</small></label>
                            <input type="text" name="date" id="cb_date" class="form-control datetime" value="<?php echo date($this->customlib->getHospitalDateFormat(true, true)); ?>" required>
                        </div>
                        <div class="col-md-2">
                            <label class="form-label fw-semibold"><?php echo $this->lang->line('case_id'); ?></label>
                            <input type="text" name="case_reference_id" id="cb_case_id" class="form-control" placeholder="Auto / Optional">
                        </div>
                        <div class="col-md-3">
                            <label class="form-label fw-semibold"><?php echo $this->lang->line('consultant_doctor'); ?></label>
                            <select name="consultant_doctor" id="cb_doctor" class="form-control select2">
                                <option value=""><?php echo $this->lang->line('select'); ?></option>
                                <?php foreach ($doctors as $d) { ?>
                                    <option value="<?php echo $d['id']; ?>"><?php echo html_escape($d['name'] . ' ' . $d['surname'] . ' (' . $d['employee_id'] . ')'); ?></option>
                                <?php } ?>
                            </select>
                        </div>
                    </div>

                    <div class="sh-form-card mb-3">
                        <div class="sh-card-header d-flex justify-content-between align-items-center">
                            <span class="sh-card-header-title">Tests (Pathology &amp; Radiology)</span>
                            <button type="button" class="btn btn-info btn-sm" id="cb_add_row">
                                <i class="fa fa-plus"></i> <?php echo $this->lang->line('add'); ?>
                            </button>
                        </div>
                        <div class="p-2 table-responsive">
                            <table class="table table-sm table-striped table-bordered table-hover mb-0" id="cb_table">
                                <thead>
                                    <tr>
                                        <th width="16%">Department <small class="req">*</small></th>
                                        <th width="30%"><?php echo $this->lang->line('test_name'); ?> <small class="req">*</small></th>
                                        <th width="10%"><?php echo $this->lang->line('report_days'); ?></th>
                                        <th width="15%"><?php echo $this->lang->line('report_date'); ?> <small class="req">*</small></th>
                                        <th width="10%"><?php echo $this->lang->line('tax'); ?> (%)</th>
                                        <th width="14%" class="text-end"><?php echo $this->lang->line('amount') . ' (' . $currency_symbol . ')'; ?></th>
                                        <th width="5%"></th>
                                    </tr>
                                </thead>
                                <tbody id="cb_rows"></tbody>
                            </table>
                        </div>
                    </div>

                    <div class="row g-3">
                        <div class="col-md-6">
                            <div class="sh-form-card h-100 p-3">
                                <div class="row g-2">
                                    <div class="col-md-6">
                                        <label class="form-label fw-semibold"><?php echo $this->lang->line('doctor_name'); ?></label>
                                        <input type="text" name="doctor_name" id="cb_doctor_name" class="form-control form-control-sm">
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label fw-semibold"><?php echo $this->lang->line('referred_by'); ?></label>
                                        <select name="referral_person_id" class="form-control form-control-sm select2">
                                            <option value=""><?php echo $this->lang->line('select'); ?></option>
                                            <?php foreach ($referral_person_list as $rp) { ?>
                                                <option value="<?php echo $rp->person_id; ?>"><?php echo html_escape($rp->name . ' (' . $rp->category_name . ')'); ?></option>
                                            <?php } ?>
                                        </select>
                                    </div>
                                    <div class="col-md-12">
                                        <label class="form-label fw-semibold"><?php echo $this->lang->line('note'); ?></label>
                                        <textarea name="note" rows="3" class="form-control form-control-sm"></textarea>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <div class="sh-form-card h-100 overflow-hidden">
                                <div class="d-flex justify-content-between align-items-center px-3 py-2 border-bottom">
                                    <span class="fw-semibold small"><?php echo $this->lang->line('total') . ' (' . $currency_symbol . ')'; ?></span>
                                    <input type="text" name="total" id="cb_total" value="0.00" class="form-control form-control-sm text-end sh-bill-summary-input" readonly>
                                </div>
                                <div class="d-flex justify-content-between align-items-center px-3 py-2 border-bottom">
                                    <span class="fw-semibold small"><?php echo $this->lang->line('discount') . ' (' . $currency_symbol . ')'; ?></span>
                                    <div class="d-flex gap-2">
                                        <div class="input-group input-group-sm" style="width:110px;">
                                            <input type="text" name="discount_percent" id="cb_discount_percent" value="0" class="form-control text-end">
                                            <span class="input-group-text">%</span>
                                        </div>
                                        <input type="text" name="discount" id="cb_discount" value="0" class="form-control form-control-sm text-end sh-bill-summary-input">
                                    </div>
                                </div>
                                <div class="d-flex justify-content-between align-items-center px-3 py-2 border-bottom">
                                    <span class="fw-semibold small"><?php echo $this->lang->line('tax') . ' (' . $currency_symbol . ')'; ?></span>
                                    <input type="text" name="tax" id="cb_tax" value="0.00" class="form-control form-control-sm text-end sh-bill-summary-input" readonly>
                                </div>
                                <div class="d-flex justify-content-between align-items-center px-3 py-2 border-bottom">
                                    <span class="fw-bold small"><?php echo $this->lang->line('net_amount') . ' (' . $currency_symbol . ')'; ?></span>
                                    <input type="text" name="net_amount" id="cb_net_amount" value="0.00" class="form-control form-control-sm text-end fw-bold sh-bill-summary-input" readonly>
                                </div>
                                <div class="p-3">
                                    <div class="row g-2">
                                        <div class="col-6">
                                            <label class="form-label fw-semibold small mb-1"><?php echo $this->lang->line('payment_mode'); ?></label>
                                            <select name="payment_mode" class="form-select form-select-sm">
                                                <?php foreach ($payment_mode as $k => $v) { ?>
                                                    <option value="<?php echo $k; ?>"><?php echo $v; ?></option>
                                                <?php } ?>
                                            </select>
                                        </div>
                                        <div class="col-6">
                                            <label class="form-label fw-semibold small mb-1"><?php echo $this->lang->line('paid_amount') . ' (' . $currency_symbol . ')'; ?></label>
                                            <input type="text" name="paid_amount" id="cb_paid_amount" value="0.00" class="form-control form-control-sm text-end">
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="card-footer d-flex justify-content-end gap-2">
                    <button type="submit" class="btn btn-primary" data-print="0" id="cb_save_btn">
                        <i class="fa fa-check-circle me-1"></i> <?php echo $this->lang->line('save'); ?>
                    </button>
                    <button type="submit" class="btn btn-success" data-print="1" id="cb_save_print_btn">
                        <i class="fa fa-print me-1"></i> Save &amp; Print Merged Bill
                    </button>
                </div>
            </form>
        </div>

        <div class="card">
            <div class="card-header">
                <h3 class="card-title mb-0"><i class="fa fa-list me-1"></i> Recent Patient Diagnostic Bills (Merged &amp; Separate Print)</h3>
            </div>
            <div class="card-body table-responsive">
                <table class="table table-sm table-striped table-bordered table-hover">
                    <thead>
                        <tr>
                            <th><?php echo $this->lang->line('case_id'); ?></th>
                            <th><?php echo $this->lang->line('patient'); ?></th>
                            <th>Pathology Bill</th>
                            <th>Radiology Bill</th>
                            <th class="text-end"><?php echo $this->lang->line('net_amount') . ' (' . $currency_symbol . ')'; ?></th>
                            <th class="text-end noExport">Print Options</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php if (!empty($recent_bills)) {
                            foreach ($recent_bills as $rb) { ?>
                        <tr>
                            <td><?php echo html_escape($rb['case_reference_id'] ?: '-'); ?></td>
                            <td><?php echo html_escape(composePatientName($rb['patient_name'], $rb['patient_id'])); ?></td>
                            <td><?php echo !empty($rb['patho_id']) ? html_escape($patho_prefix . $rb['patho_id']) : '-'; ?></td>
                            <td><?php echo !empty($rb['radio_id']) ? html_escape($radio_prefix . $rb['radio_id']) : '-'; ?></td>
                            <td class="text-end"><?php echo amountFormat($rb['total_net']); ?></td>
                            <td class="text-end">
                                <button type="button" class="btn btn-xs btn-primary" onclick="printCombinedBill(<?php echo (int)$rb['patho_id']; ?>, <?php echo (int)$rb['radio_id']; ?>)">
                                    <i class="fa fa-print"></i> Merged
                                </button>
                                <?php if (!empty($rb['patho_id'])) { ?>
                                    <button type="button" class="btn btn-xs btn-info" onclick="printPathoBill(<?php echo (int)$rb['patho_id']; ?>)">
                                        <i class="fas fa-flask"></i> Pathology
                                    </button>
                                <?php } ?>
                                <?php if (!empty($rb['radio_id'])) { ?>
                                    <button type="button" class="btn btn-xs btn-warning" onclick="printRadioBill(<?php echo (int)$rb['radio_id']; ?>)">
                                        <i class="fas fa-microscope"></i> Radiology
                                    </button>
                                <?php } ?>
                            </td>
                        </tr>
                        <?php } } else { ?>
                        <tr><td colspan="6" class="text-center text-muted"><?php echo $this->lang->line('no_record_found'); ?></td></tr>
                        <?php } ?>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<!-- Print Options Modal after Save -->
<div class="modal fade" id="cbPrintModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"><i class="fa fa-check-circle text-success me-1"></i> Bill Saved Successfully</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body text-center">
                <p class="mb-3">Choose a bill format to print:</p>
                <div class="d-flex justify-content-center gap-2 flex-wrap" id="cb_print_buttons"></div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-outline-secondary btn-sm" onclick="window.location.reload();">Done / New Bill</button>
            </div>
        </div>
    </div>
</div>

<script type="text/javascript">
(function() {
    var pathoTests = <?php echo json_encode($pathology_tests ?: array()); ?>;
    var radioTests = <?php echo json_encode($radiology_tests ?: array()); ?>;
    var rowCounter = 0;
    var shouldPrintAfterSave = 0;
    var discountMode = 'amount';

    function buildTestOptions(dept) {
        var list = (dept === 'radiology') ? radioTests : pathoTests;
        var html = '<option value=""><?php echo $this->lang->line('select'); ?></option>';
        for (var i = 0; i < list.length; i++) {
            var t = list[i];
            var label = t.test_name + (t.short_name ? ' (' + t.short_name + ')' : '');
            html += '<option value="' + t.id + '">' + $('<div>').text(label).html() + '</option>';
        }
        return html;
    }

    function addRow(defaultDept) {
        rowCounter++;
        var dept = defaultDept || 'pathology';
        var tr = '<tr id="cb_row_' + rowCounter + '" data-row="' + rowCounter + '">' +
            '<td><select name="dept[]" class="form-select form-select-sm cb_dept">' +
                '<option value="pathology"' + (dept === 'pathology' ? ' selected' : '') + '>Pathology</option>' +
                '<option value="radiology"' + (dept === 'radiology' ? ' selected' : '') + '>Radiology</option>' +
            '</select></td>' +
            '<td><select name="test_id[]" class="form-select form-select-sm cb_test select2">' + buildTestOptions(dept) + '</select></td>' +
            '<td><input type="text" name="report_days[]" class="form-control form-control-sm text-end cb_days" readonly></td>' +
            '<td><input type="text" name="report_date[]" class="form-control form-control-sm cb_report_date date" value="<?php echo date($this->customlib->getHospitalDateFormat()); ?>" required></td>' +
            '<td><input type="text" name="tax_percent[]" class="form-control form-control-sm text-end cb_tax" value="0" readonly></td>' +
            '<td><input type="text" name="amount[]" class="form-control form-control-sm text-end cb_amount" value="0.00" readonly></td>' +
            '<td class="text-center"><button type="button" class="btn btn-sm btn-outline-danger cb_remove_row"><i class="fa fa-times"></i></button></td>' +
        '</tr>';
        $('#cb_rows').append(tr);
        $('#cb_row_' + rowCounter + ' .select2').select2({width: '100%'});
    }

    function recalc() {
        var subtotal = 0;
        var rows = [];
        $('#cb_rows tr').each(function() {
            var amt = parseFloat($(this).find('.cb_amount').val()) || 0;
            var taxPct = parseFloat($(this).find('.cb_tax').val()) || 0;
            subtotal += amt;
            rows.push({ amt: amt, taxPct: taxPct });
        });

        var discountAmt = 0;
        var discountPct = 0;
        if (discountMode === 'percent') {
            discountPct = parseFloat($('#cb_discount_percent').val()) || 0;
            discountAmt = (subtotal * discountPct) / 100;
            if (subtotal > 0 && discountAmt > subtotal) discountAmt = subtotal;
            $('#cb_discount').val(discountAmt.toFixed(2));
            discountMode = 'amount';
        } else {
            discountAmt = parseFloat($('#cb_discount').val()) || 0;
            if (discountAmt < 0) discountAmt = 0;
            if (subtotal > 0 && discountAmt > subtotal) discountAmt = subtotal;
            discountPct = (subtotal > 0) ? ((discountAmt / subtotal) * 100) : 0;
            $('#cb_discount_percent').val(discountPct.toFixed(2));
        }

        var ratio = (subtotal > 0) ? (discountAmt / subtotal) : 0;
        var totalTax = 0;
        for (var i = 0; i < rows.length; i++) {
            var discounted = rows[i].amt - (rows[i].amt * ratio);
            totalTax += (discounted * rows[i].taxPct) / 100;
        }

        var net = (subtotal - discountAmt) + totalTax;
        $('#cb_total').val(subtotal.toFixed(2));
        $('#cb_tax').val(totalTax.toFixed(2));
        $('#cb_net_amount').val(net.toFixed(2));
        $('#cb_paid_amount').val(net.toFixed(2));
    }

    $(document).ready(function() {
        $('.select2').select2({width: '100%'});
        addRow('pathology');
        addRow('radiology');

        $('#cb_add_row').on('click', function() { addRow('pathology'); });

        $(document).on('click', '.cb_remove_row', function() {
            if ($('#cb_rows tr').length > 1) {
                $(this).closest('tr').remove();
                recalc();
            }
        });

        $(document).on('change', '.cb_dept', function() {
            var $tr = $(this).closest('tr');
            var dept = $(this).val();
            var $test = $tr.find('.cb_test');
            if ($test.hasClass('select2-hidden-accessible')) {
                $test.select2('destroy');
            }
            $test.html(buildTestOptions(dept)).select2({width: '100%'});
            $tr.find('.cb_days').val('');
            $tr.find('.cb_tax').val('0');
            $tr.find('.cb_amount').val('0.00');
            recalc();
        });

        $(document).on('change', '.cb_test', function() {
            var $tr = $(this).closest('tr');
            var dept = $tr.find('.cb_dept').val();
            var id = $(this).val();
            if (!id) {
                $tr.find('.cb_days').val('');
                $tr.find('.cb_tax').val('0');
                $tr.find('.cb_amount').val('0.00');
                recalc();
                return;
            }
            $.ajax({
                url: base_url + 'admin/bill/get_combined_test_details',
                type: 'POST',
                data: { dept: dept, id: id },
                dataType: 'json',
                success: function(res) {
                    if (res && res.status === 'success') {
                        var reportDays = parseInt(res.report_days, 10) || 0;
                        $tr.find('.cb_days').val(reportDays);
                        $tr.find('.cb_tax').val(res.tax_percentage || 0);
                        $tr.find('.cb_amount').val((parseFloat(res.standard_charge) || 0).toFixed(2));
                        var targetDate = new Date();
                        targetDate.setDate(targetDate.getDate() + reportDays);
                        var $dateInput = $tr.find('.cb_report_date');
                        if (window.SHPicker && typeof SHPicker.setDate === 'function' && $dateInput.length) {
                            SHPicker.setDate($dateInput[0], targetDate);
                        } else if (typeof moment === 'function') {
                            var phpFmt = '<?php echo $this->customlib->getHospitalDateFormat(); ?>';
                            var mFmt = phpFmt.replace('d', 'DD').replace('m', 'MM').replace('Y', 'YYYY');
                            $dateInput.val(moment(targetDate).format(mFmt));
                        } else {
                            var dd = String(targetDate.getDate()).padStart(2, '0');
                            var mm = String(targetDate.getMonth() + 1).padStart(2, '0');
                            $dateInput.val(dd + '-' + mm + '-' + targetDate.getFullYear());
                        }
                        recalc();
                    }
                }
            });
        });

        $('#cb_discount').on('input paste keyup', function() {
            discountMode = 'amount';
            recalc();
        });

        $('#cb_discount_percent').on('input paste keyup', function() {
            discountMode = 'percent';
            recalc();
        });

        $('#cb_doctor').on('change', function() {
            var txt = $(this).find('option:selected').text();
            if ($(this).val()) {
                $('#cb_doctor_name').val(txt.replace(/\s*\([^)]*\)\s*$/, '').trim());
            }
        });

        $('#combinedBillForm button[type="submit"]').on('click', function() {
            shouldPrintAfterSave = $(this).data('print') ? 1 : 0;
        });

        $('#combinedBillForm').on('submit', function(e) {
            e.preventDefault();
            var $btn = $('#cb_save_btn, #cb_save_print_btn');
            $btn.prop('disabled', true);
            $.ajax({
                url: base_url + 'admin/bill/add_combined_bill',
                type: 'POST',
                data: $(this).serialize(),
                dataType: 'json',
                success: function(res) {
                    $btn.prop('disabled', false);
                    if (res.status === 'fail') {
                        var msg = '';
                        if (typeof res.error === 'object') {
                            $.each(res.error, function(k, v) { if (v) msg += v; });
                        } else {
                            msg = res.message || 'Validation failed.';
                        }
                        errorMsg(msg);
                    } else {
                        successMsg(res.message);
                        var btns = '<button type="button" class="btn btn-primary" onclick="printCombinedBill(' + (res.patho_bill_id || 0) + ', ' + (res.radio_bill_id || 0) + ')"><i class="fa fa-print me-1"></i> Print Merged Bill</button>';
                        if (res.patho_bill_id) {
                            btns += '<button type="button" class="btn btn-info" onclick="printPathoBill(' + res.patho_bill_id + ')"><i class="fas fa-flask me-1"></i> Print Pathology Bill</button>';
                        }
                        if (res.radio_bill_id) {
                            btns += '<button type="button" class="btn btn-warning" onclick="printRadioBill(' + res.radio_bill_id + ')"><i class="fas fa-microscope me-1"></i> Print Radiology Bill</button>';
                        }
                        $('#cb_print_buttons').html(btns);
                        var modalEl = document.getElementById('cbPrintModal');
                        var modalInstance = bootstrap.Modal.getOrCreateInstance(modalEl);
                        if (shouldPrintAfterSave) {
                            $(modalEl).one('shown.bs.modal', function() {
                                printCombinedBill(res.patho_bill_id || 0, res.radio_bill_id || 0);
                            });
                        }
                        modalInstance.show();
                    }
                },
                error: function() {
                    $btn.prop('disabled', false);
                    errorMsg('<?php echo $this->lang->line('error_occurred_please_try_again'); ?>');
                }
            });
        });
    });

    window.printCombinedBill = function(pathoId, radioId) {
        $.ajax({
            url: base_url + 'admin/bill/print_combined_bill',
            type: 'POST',
            data: { patho_id: pathoId, radio_id: radioId },
            dataType: 'json',
            success: function(res) {
                if (res && res.page) {
                    popup(res.page);
                }
            }
        });
    };

    window.printPathoBill = function(id) {
        $.ajax({
            url: base_url + 'admin/pathology/getBillDetails?print=1',
            type: 'POST',
            data: { id: id, print: 1 },
            dataType: 'json',
            success: function(res) {
                if (res && res.page) {
                    popup(res.page);
                }
            }
        });
    };

    window.printRadioBill = function(id) {
        $.ajax({
            url: base_url + 'admin/radio/getBillDetails',
            type: 'POST',
            data: { id: id, print: 1 },
            dataType: 'json',
            success: function(res) {
                if (res && res.page) {
                    popup(res.page);
                }
            }
        });
    };
})();
</script>
