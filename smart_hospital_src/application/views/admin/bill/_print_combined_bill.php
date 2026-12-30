<?php
$currency_symbol = $this->customlib->getHospitalCurrencyFormat();
include(APPPATH . 'views/admin/shared/_print_css.php');

$patient_name = '';
$patient_id   = '';
$case_ref_id  = '';
$bill_date    = '';
$doctor_name  = '';
$gender       = '';
$age          = '';
$mobileno     = '';

if (!empty($patho_bill)) {
    $patient_name = $patho_bill->patient_name ?? '';
    $patient_id   = $patho_bill->patient_id ?? '';
    $case_ref_id  = $patho_bill->case_reference_id ?? '';
    $bill_date    = $patho_bill->date ?? '';
    $doctor_name  = $patho_bill->doctor_name ?? '';
    $gender       = $patho_bill->gender ?? '';
    $age          = $patho_bill->age ?? '';
    $mobileno     = $patho_bill->mobileno ?? '';
} elseif (!empty($radio_bill)) {
    $patient_name = $radio_bill->patient_name ?? '';
    $patient_id   = $radio_bill->patient_id ?? '';
    $case_ref_id  = $radio_bill->case_reference_id ?? '';
    $bill_date    = $radio_bill->date ?? '';
    $doctor_name  = $radio_bill->doctor_name ?? '';
    $gender       = $radio_bill->gender ?? '';
    $age          = $radio_bill->age ?? '';
    $mobileno     = $radio_bill->mobileno ?? '';
}

$total_subtotal = 0;
$total_discount = 0;
$total_tax      = 0;
$total_net      = 0;
$total_paid     = 0;

if (!empty($patho_bill)) {
    $total_discount += (float) ($patho_bill->discount ?? 0);
    $total_tax      += (float) ($patho_bill->tax ?? 0);
    $total_paid     += (float) ($patho_bill->total_deposit ?? 0);
    if (!empty($patho_bill->pathology_report)) {
        foreach ($patho_bill->pathology_report as $rv) {
            $total_subtotal += (float) $rv->apply_charge;
        }
    }
}
if (!empty($radio_bill)) {
    $total_discount += (float) ($radio_bill->discount ?? 0);
    $total_tax      += (float) ($radio_bill->tax ?? 0);
    $total_paid     += (float) ($radio_bill->total_deposit ?? 0);
    if (!empty($radio_bill->radiology_report)) {
        foreach ($radio_bill->radiology_report as $rv) {
            $total_subtotal += (float) $rv->apply_charge;
        }
    }
}

$total_net = ($total_subtotal - $total_discount) + $total_tax;
$total_due = max(0, $total_net - $total_paid);
$discount_pct = ($total_subtotal > 0) ? ($total_discount * 100 / $total_subtotal) : 0;
$tax_denom    = $total_subtotal - $total_discount;
$tax_pct      = ($tax_denom > 0) ? ($total_tax * 100 / $tax_denom) : 0;
?>

<div class="fixed-print-header">
    <?php if (!empty($print_details[0]['print_header'])) { ?>
        <img src="<?php echo $this->media_storage->getImageURL($print_details[0]['print_header']); ?>" class="img-fluid">
    <?php } ?>
</div>

<table class="table-print-full" width="100%">
    <thead>
        <tr><td><div class="header-space">&nbsp;</div></td></tr>
    </thead>
    <tbody>
        <tr><td>
            <div class="content-body" style="padding:10px 20px;">
                <div class="print-area">
                    <div class="sh-print-title" style="text-align:center; font-weight:700; font-size:15px; margin-bottom:10px;">
                        PATHOLOGY &amp; RADIOLOGY COMBINED BILL
                    </div>

                    <div class="row" style="margin-bottom:10px; font-size:10.5px;">
                        <div class="col-6">
                            <div><strong><?php echo $this->lang->line('patient'); ?>:</strong> <?php echo html_escape(composePatientName($patient_name, $patient_id)); ?></div>
                            <?php if (!empty($gender) || !empty($age)) { ?>
                                <div><strong><?php echo $this->lang->line('gender'); ?> / <?php echo $this->lang->line('age'); ?>:</strong> <?php echo html_escape(trim($gender . ' ' . $age)); ?></div>
                            <?php } ?>
                            <?php if (!empty($mobileno)) { ?>
                                <div><strong><?php echo $this->lang->line('phone'); ?>:</strong> <?php echo html_escape($mobileno); ?></div>
                            <?php } ?>
                        </div>
                        <div class="col-6 text-end">
                            <?php if (!empty($case_ref_id)) { ?>
                                <div><strong><?php echo $this->lang->line('case_id'); ?>:</strong> <?php echo html_escape($case_ref_id); ?></div>
                            <?php } ?>
                            <?php if (!empty($patho_bill)) { ?>
                                <div><strong>Pathology Bill No:</strong> <?php echo html_escape($patho_prefix . $patho_bill->id); ?></div>
                            <?php } ?>
                            <?php if (!empty($radio_bill)) { ?>
                                <div><strong>Radiology Bill No:</strong> <?php echo html_escape($radio_prefix . $radio_bill->id); ?></div>
                            <?php } ?>
                            <?php if (!empty($bill_date)) { ?>
                                <div><strong><?php echo $this->lang->line('date'); ?>:</strong> <?php echo $this->customlib->YYYYMMDDHisTodateFormat($bill_date, $this->customlib->getHospitalTimeFormat()); ?></div>
                            <?php } ?>
                            <?php if (!empty($doctor_name)) { ?>
                                <div><strong><?php echo $this->lang->line('doctor_name'); ?>:</strong> <?php echo html_escape($doctor_name); ?></div>
                            <?php } ?>
                        </div>
                    </div>

                    <div class="sh-section-divider"></div>

                    <table class="sh-print-table">
                        <thead>
                            <tr>
                                <th style="width:5%">#</th>
                                <th style="width:16%">Department</th>
                                <th style="width:37%"><?php echo $this->lang->line('test_name'); ?></th>
                                <th style="width:15%" class="text-end"><?php echo $this->lang->line('report_date'); ?></th>
                                <th style="width:12%" class="text-end"><?php echo $this->lang->line('tax'); ?></th>
                                <th style="width:15%" class="sh-text-right"><?php echo $this->lang->line('amount') . ' (' . $currency_symbol . ')'; ?></th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php
                            $row_no = 1;
                            if (!empty($patho_bill) && !empty($patho_bill->pathology_report)) {
                                foreach ($patho_bill->pathology_report as $rv) {
                                    $d_amt = ($rv->apply_charge * (float)$patho_bill->discount_percentage) / 100;
                                    $t_amt = ($rv->tax_percentage > 0) ? (($rv->apply_charge - $d_amt) * $rv->tax_percentage / 100) : 0;
                            ?>
                            <tr>
                                <td style="font-size:9.5px;"><?php echo $row_no++; ?></td>
                                <td style="font-size:9.5px;">Pathology</td>
                                <td style="font-size:9.5px;">
                                    <?php echo html_escape($rv->test_name ?: '-'); ?>
                                    <?php if (!empty($rv->short_name)) { ?>
                                        <span style="font-size:8.5px; color:#64748b;">(<?php echo html_escape($rv->short_name); ?>)</span>
                                    <?php } ?>
                                </td>
                                <td class="sh-text-right" style="font-size:9.5px;"><?php echo !empty($rv->reporting_date) ? $this->customlib->YYYYMMDDTodateFormat($rv->reporting_date) : '-'; ?></td>
                                <td class="sh-text-right" style="font-size:9.5px;"><?php echo ($rv->tax_percentage > 0) ? (amountFormat($t_amt) . ' (' . $rv->tax_percentage . '%)') : '-'; ?></td>
                                <td class="sh-text-right" style="font-size:9.5px;"><?php echo amountFormat($rv->apply_charge); ?></td>
                            </tr>
                            <?php
                                }
                            }
                            if (!empty($radio_bill) && !empty($radio_bill->radiology_report)) {
                                foreach ($radio_bill->radiology_report as $rv) {
                                    $d_amt = ($rv->apply_charge * (float)$radio_bill->discount_percentage) / 100;
                                    $t_amt = ($rv->tax_percentage > 0) ? (($rv->apply_charge - $d_amt) * $rv->tax_percentage / 100) : 0;
                            ?>
                            <tr>
                                <td style="font-size:9.5px;"><?php echo $row_no++; ?></td>
                                <td style="font-size:9.5px;">Radiology</td>
                                <td style="font-size:9.5px;">
                                    <?php echo html_escape($rv->test_name ?: '-'); ?>
                                    <?php if (!empty($rv->short_name)) { ?>
                                        <span style="font-size:8.5px; color:#64748b;">(<?php echo html_escape($rv->short_name); ?>)</span>
                                    <?php } ?>
                                </td>
                                <td class="sh-text-right" style="font-size:9.5px;"><?php echo !empty($rv->reporting_date) ? $this->customlib->YYYYMMDDTodateFormat($rv->reporting_date) : '-'; ?></td>
                                <td class="sh-text-right" style="font-size:9.5px;"><?php echo ($rv->tax_percentage > 0) ? (amountFormat($t_amt) . ' (' . $rv->tax_percentage . '%)') : '-'; ?></td>
                                <td class="sh-text-right" style="font-size:9.5px;"><?php echo amountFormat($rv->apply_charge); ?></td>
                            </tr>
                            <?php
                                }
                            }
                            ?>
                        </tbody>
                        <tfoot>
                            <tr class="sh-row-first">
                                <td colspan="5"><?php echo $this->lang->line('subtotal'); ?></td>
                                <td><?php echo $currency_symbol . amountFormat($total_subtotal); ?></td>
                            </tr>
                            <tr>
                                <td colspan="5"><?php echo $this->lang->line('discount'); ?></td>
                                <td><?php echo $currency_symbol . amountFormat($total_discount) . ($discount_pct > 0 ? ' (' . number_format($discount_pct, 2, '.', '') . '%)' : ''); ?></td>
                            </tr>
                            <tr>
                                <td colspan="5"><?php echo $this->lang->line('tax'); ?></td>
                                <td><?php echo $currency_symbol . amountFormat($total_tax) . ($tax_pct > 0 ? ' (' . amountFormat($tax_pct) . '%)' : ''); ?></td>
                            </tr>
                            <tr>
                                <td colspan="5"><?php echo $this->lang->line('net_amount'); ?></td>
                                <td><?php echo $currency_symbol . amountFormat($total_net); ?></td>
                            </tr>
                            <tr>
                                <td colspan="5"><?php echo $this->lang->line('paid_amount'); ?></td>
                                <td><?php echo $currency_symbol . amountFormat($total_paid); ?></td>
                            </tr>
                            <tr class="sh-row-total">
                                <td colspan="5"><?php echo $this->lang->line('due_amount') ?: 'Due Amount'; ?></td>
                                <td><?php echo $currency_symbol . amountFormat($total_due); ?></td>
                            </tr>
                        </tfoot>
                    </table>
                </div>
            </div>
        </td></tr>
    </tbody>
    <tfoot>
        <tr><td>
            <?php if (!empty($print_details[0]['print_footer'])) { ?>
                <div class="footer-space">&nbsp;</div>
            <?php } ?>
        </td></tr>
    </tfoot>
</table>

<?php if (!empty($print_details[0]['print_footer'])) { ?>
<div class="footer-fixed">
    <?php echo $print_details[0]['print_footer']; ?>
</div>
<?php } ?>
