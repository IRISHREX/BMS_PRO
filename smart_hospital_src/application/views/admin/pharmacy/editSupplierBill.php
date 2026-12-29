<?php
$currency_symbol = $this->customlib->getHospitalCurrencyFormat();
$genderList = $this->customlib->getGender();
?>
<link rel="stylesheet" href="<?php echo base_url(); ?>backend/dist/css/dropify.min.css">
<link href="<?php echo base_url(); ?>backend/dist/css/nprogress.css" rel="stylesheet">
<script src="<?php echo base_url(); ?>backend/dist/js/nprogress.js"></script>
<script src="<?php echo base_url(); ?>backend/dist/js/dropify.min.js"></script>
<!-- -->
<form id="editbill" accept-charset="utf-8" method="post">
                <?php foreach ($detail as $pkey => $pvalue) {
                    ?>
                    <input type="hidden" name="previous_bill_id[]" value="<?php echo $pvalue['id'] ?>">

                <?php } ?>
                <input name="bill_basic_id" type="hidden" class="form-control" value="<?php echo $result['id']; ?>" />
                <input name="purchase_no" type="hidden" class="form-control" value="<?php echo $pvalue['id']; ?>" />
                <input name="invoice_no" id="editinvoiceno" type="hidden" class="form-control" value="<?php echo html_escape($result['invoice_no']); ?>" />
                <input name="supplier_id" id="editsupplierid" type="hidden" class="form-control" value="<?php echo $result['supplier_id']; ?>" />
                <input name="date" id="editdate_supplier" type="hidden" class="form-control" value="<?php echo $this->customlib->YYYYMMDDHisTodateFormat($result['date']); ?>" />
                <span id="editBillMeta"
                    data-supplier-id="<?php echo $result['supplier_id']; ?>"
                    data-invoice-no="<?php echo html_escape($result['invoice_no']); ?>"
                    data-date="<?php echo $this->customlib->YYYYMMDDHisTodateFormat($result['date']); ?>"
                    data-purchase-no="<?php echo $result['id']; ?>"
                ></span>

                <script type="text/javascript">
                    function geteditQuantity(id, batch = '') {
                        if (batch == "") {
                            var batch_no = $('#batch_edit_no' + id).val();
                        } else {
                            var batch_no = batch;
                        }
                       
                        if (batch_no != "") {
                            $('#quantity_edit').html("");
                            $.ajax({
                                type: "GET",
                                url: base_url + "admin/pharmacy/getQuantityedit",
                                data: {'batch_no': batch_no},
                                dataType: 'json',
                                success: function (data) {

                                    $('#medicine_batch_id' + id).val(data.id);
                                    $('#purchase_price_edit' + id).val(data.purchase_price);
                                }
                            });
                    }
                    }
 
                    function geteditExpire(id) {
                        var batch_no = $("#batch_edit_no" + id).val();
                        $.ajax({
                            type: "POST",
                            url: base_url + "admin/pharmacy/getExpireDate",
                            data: {'batch_no': batch_no},
                            dataType: 'json',
                            success: function (data) {
                                if (data != null && data.expiry) {
                                    $('#edit_expiry_date' + id).val(data.expiry);
                                    geteditQuantity(id, batch_no);
                                }
                            }
                        });
                    }

                    function getmedicine_edit_name(id, rowid, selectid = '') {
                        $(".select2").select2();
                        $("#medicine_edit_name" + rowid).html("<option value='l'><?php echo $this->lang->line('loading') ?></option>");
                        $('#medicine_edit_name' + rowid).select2("val", 'l');
                        var div_data = "";
                        $("#medicine_edit_name" + rowid).html("<option value=''><?php echo $this->lang->line('select') ?></option>");
                        $.ajax({
                            url: '<?php echo base_url(); ?>admin/pharmacy/get_medicine_name',
                            type: "POST",
                            data: {medicine_category_id: id},
                            dataType: 'json',
                            success: function (res) {
                                $.each(res, function (i, obj)
                                {
                                    var sel = "";
                                    if (obj.id == selectid) {
                                        sel = "selected";
                                    }
                                    div_data += "<option " + sel + " value=" + obj.id + " >" + obj.medicine_name + "</option>";
                                });
                                $("#medicine_edit_name" + rowid).html("<option value=''><?php echo $this->lang->line('select') ?></option>");

                                $('#medicine_edit_name' + rowid).append(div_data);
                                $(".select2").select2().select2('val', res.medicine_name);
                            }

                        });
                    }
					
                    function geteditbatchnolist(id, rowid, selectid) {
                        var div_data = "";
                        $('#medicine_batch_id' + rowid).val('');
                        $('#quantity_edit').html('');
                        $('#totaleditqty' + rowid).html('');
                        $('#available_edit_quantity' + rowid).val('');
                        $('#purchase_price_edit' + rowid).val('');
                        $('#edit_expiry_date' + rowid).val('');
                        $("#batch_edit_no" + rowid).html("<option value='l'><?php echo $this->lang->line('loading') ?></option>");
                        $.ajax({
                            type: "POST",
                            url: base_url + "admin/pharmacy/getBatchNoList",
                            data: {'medicine': id},
                            dataType: 'json',
                            success: function (res) {
                                console.log(res);
                                $.each(res, function (i, obj)
                                {
                                    var sel = "";
                                    if (obj.batch_no == selectid) {
                                        sel = "selected";
                                    }
                                    div_data += "<option " + sel + " value='" + obj.batch_no + "'>" + obj.batch_no + "</option>";
                                });
                                $("#batch_edit_no" + rowid).html("<option value=''><?php echo $this->lang->line('select') ?></option>");
                                $('#batch_edit_no' + rowid).append(div_data);
                                if (res.length > 0) { $('#mrp_edit_more' + rowid).val(res[0].mrp); }
                                geteditExpire(rowid)
                            }
                        });
                    }
                </script>
                <!-- Card 1: Medicine Table -->
                <div class="sh-form-card mb-3">
                    <div class="sh-card-header">
                        <span class="sh-card-header-title"><?php echo $this->lang->line('medicine_name'); ?></span>
                    </div>
                    <div class="p-2">
                        <div class="table-responsive">
                            <table class="table table-sm table-striped table-bordered table-hover tblProducts mb-0" id="edittableID">
                                <thead>
                                <tr class="white-space-nowrap">
                                    <th width="12%"><?php echo $this->lang->line('medicine_name'); ?><small class="req"> *</small></th>
                                    <th width="12%"><?php echo $this->lang->line('medicine_category'); ?><small class="req"> *</small></th>
                                    <th><?php echo $this->lang->line('batch_no'); ?><small class="req"> *</small></th>
                                    <th><?php echo $this->lang->line('expiry_date'); ?><small class="req"> *</small></th>
                                    <th><?php echo $this->lang->line('mrp') . " (" . $currency_symbol . ")"; ?><small class="req"> *</small></th>
                                    <th><?php echo $this->lang->line('purchase_date'); ?></th>
                                    <th><?php echo $this->lang->line('sale_price') . " (" . $currency_symbol . ")"; ?><small class="req"> *</small></th>
                                    <th><?php echo $this->lang->line('packing_qty'); ?></th>
                                    <th>Stripe Qty</th>
                                    <th class="text-end"><?php echo $this->lang->line('quantity'); ?><small class="req"> *</small></th>
                                    <th class="text-end"><?php echo $this->lang->line('purchase_price') . " (" . $currency_symbol . ")"; ?><small class="req"> *</small></th>
                                    <th class="text-end">Free Qty</th>
                                    <th class="text-end"><?php echo $this->lang->line('tax'); ?><small class="req"> *</small></th>
                                    <th class="text-end"><?php echo $this->lang->line('discount'); ?></th>
                                    <th class="text-end"><?php echo $this->lang->line('amount') . " (" . $currency_symbol . ")"; ?><small class="req"> *</small></th>
                                    <th></th>
                                </tr>
                                </thead>
                                <tbody>
                                <?php $i = 0; foreach ($detail as $key => $value) { ?>
                                <tr id="row<?php echo $i ?>" class="white-space-nowrap">
                                    <td>
                                        <input name="id" type="hidden" value="<?php echo $value['id']; ?>">
                                        <select class="form-control select2 medicine_name" id="medicine_edit_name<?php echo $i ?>" name='medicine_name[]' onchange="getmedicinedetails(this.value, '<?php echo $i ?>')">
                                            <option value=""><?php echo $this->lang->line('select'); ?></option>
                                            <?php if (!empty($medicines)) { foreach ($medicines as $mkey => $mvalue) { ?>
                                            <option value="<?php echo $mvalue['id']; ?>" <?php if ($value['pharmacy_id'] == $mvalue['id']) echo "selected"; ?>><?php echo html_escape($mvalue['medicine_name']); ?></option>
                                            <?php } } ?>
                                        </select>
                                        <span class="text-danger"><?php echo form_error('medicine_name[]'); ?></span>
                                    </td>
                                    <td>
                                        <select class="form-control medicine_category" id="medicine_category_id<?php echo $i ?>" name='medicine_category_id[]'>
                                            <option value=""><?php echo $this->lang->line('select'); ?></option>
                                            <?php foreach ($medicineCategory as $dkey => $dvalue) { ?>
                                            <option value="<?php echo $dvalue["id"]; ?>" <?php if ($value["medicine_category_id"] == $dvalue["id"]) echo "selected"; ?>><?php echo html_escape($dvalue["medicine_category"]); ?></option>
                                            <?php } ?>
                                        </select>
                                        <span class="text-danger"><?php echo form_error('medicine_category_id[]'); ?></span>
                                    </td>
                                    <td>
                                        <input type="text" name="batch_no[]" id="batch_edit_no<?php echo $i ?>" class="form-control batch_no" value="<?php echo $value['batch_no']; ?>">
                                        <span class="text-danger"><?php echo form_error('batch_no[]'); ?></span>
                                    </td>
                                    <td>
                                        <input type="text" name="expiry_date[]" id="edit_expiry_date<?php echo $i ?>" class="form-control expires_date" value="<?php echo $this->customlib->getMedicine_expire_month($value['expiry']); ?>">
                                        <span class="text-danger"><?php echo form_error('expiry_date[]'); ?></span>
                                    </td>
                                    <td>
                                        <input type="text" name="mrp[]" id="mrp_edit_more<?php echo $i ?>" class="form-control" value="<?php echo $value['mrp']; ?>">
                                        <span class="text-danger"><?php echo form_error('mrp[]'); ?></span>
                                    </td>
                                    <td>
                                        <input type="text" name="purchase_date[]" id="purchase_date_edit<?php echo $i ?>" class="form-control date purchase_date" value="<?php echo !empty($value['purchase_date']) ? $this->customlib->YYYYMMDDTodateFormat($value['purchase_date']) : ''; ?>" autocomplete="off">
                                    </td>
                                    <td>
                                        <input type="text" name="sale_rate[]" id="sale_rate_edit<?php echo $i ?>" class="form-control" value="<?php echo $value['sale_rate']; ?>">
                                        <span class="text-danger"><?php echo form_error('sale_rate[]'); ?></span>
                                    </td>
                                    <td>
                                        <input type="number" min="0" step="1" name="packing_qty[]" id="packing_qty_edit<?php echo $i ?>" class="form-control packing_qty" value="<?php echo $value['packing_qty']; ?>">
                                    </td>
                                    <td>
                                        <input type="number" min="0" step="1" name="stripe_qty[]" id="stripe_qty_edit<?php echo $i ?>" class="form-control stripe_qty" value="<?php echo isset($value['stripe_qty']) ? $value['stripe_qty'] : 0; ?>">
                                    </td>
                                    <td>
                                        <input type="text" name="quantity[]" onchange="multiply(<?php echo $i ?>)" onfocus="geteditQuantity(<?php echo $i ?>)" value="<?php echo $value['quantity']; ?>" id="quantity_edit<?php echo $i ?>" class="form-control text-end quantity" readonly>
                                        <input type="hidden" name="medicine_batch_id[]" id="medicine_batch_id<?php echo $i ?>">
                                        <input type="hidden" name="bill_detail_id[]" value="<?php echo $value["id"] ?>">
                                    </td>
                                    <td class="text-end">
                                        <input type="text" name="purchase_price[]" onchange="multiply(<?php echo $i ?>)" id="purchase_price_edit<?php echo $i ?>" class="form-control text-end purchase_price" value="<?php echo $value['purchase_price']; ?>">
                                        <span class="text-danger"><?php echo form_error('purchase_price[]'); ?></span>
                                    </td>
                                    <td>
                                        <input type="number" min="0" step="1" name="free_qty[]" id="free_qty_edit<?php echo $i ?>" class="form-control text-end free_qty" value="<?php echo isset($value['free_qty']) ? $value['free_qty'] : 0; ?>">
                                    </td>
                                    <td class="text-end">
                                        <div class="input-group">
                                            <input type="text" class="form-control right-border-none purchase_tax" name="purchase_tax[]" id="purchase_tax_edit<?php echo $i ?>" value="<?php echo $value["tax"] ?>" autocomplete="off">
                                            <span class="input-group-text">%</span>
                                        </div>
                                    </td>
                                    <td class="text-end">
                                        <div class="input-group">
                                            <input type="text" class="form-control right-border-none purchase_discount" name="purchase_discount[]" id="purchase_discount_edit<?php echo $i ?>" autocomplete="off">
                                            <span class="input-group-text">%</span>
                                        </div>
                                    </td>
                                    <td class="text-end" width="10%">
                                        <input type="text" name="amount[]" id="amount_edit<?php echo $i ?>" class="form-control text-end amount" value="<?php echo $value['amount']; ?>">
                                        <span class="text-danger"><?php echo form_error('amount[]'); ?></span>
                                    </td>
                                    <td>
                                        <?php if ($i != 0) { ?>
                                        <button type="button" onclick="delete_row('<?php echo $i ?>')" class="btn btn-sm btn-outline-danger"><i class="fa fa-remove"></i></button>
                                        <?php } else { ?>
                                        <button type="button" onclick="editMore()" class="btn btn-info btn-sm"><i class="fa fa-plus"></i></button>
                                        <?php } ?>
                                    </td>
                                </tr>
                                <?php $i++; } ?>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <!-- Cards 2 & 3: Note/File + Billing Summary -->
                <div class="d-flex flex-wrap gap-3">
                    <!-- Card 2: Note + Attach -->
                    <div class="sh-card-wrap">
                        <div class="sh-form-card h-100">
                            <div class="sh-card-header">
                                <span class="sh-card-header-title"><?php echo $this->lang->line('note'); ?></span>
                            </div>
                            <div class="px-2 py-3">
                                <div class="mb-3">
                                    <textarea name="note" id="note" class="form-control"><?php echo $result["note"] ?></textarea>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label"><?php echo $this->lang->line('attach_document'); ?></label>
                                    <input type="file" name="file" id="fileedit" class="form-control filestyle">
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- Card 3: Billing Summary (edit variant — no payment section) -->
                    <div class="sh-card-wrap">
                        <div class="sh-form-card h-100 overflow-hidden">
                            <div class="sh-card-header">
                                <span class="sh-card-header-title"><?php echo $this->lang->line('net_amount'); ?> (<?php echo $currency_symbol; ?>)</span>
                            </div>
                            <div class="sh-summary-row border-bottom">
                                <span><?php echo $this->lang->line('total'); ?> (<?php echo $currency_symbol; ?>)</span>
                                <input type="text" placeholder="<?= $this->lang->line('total') ?>" value="<?php echo $result["total"] ?>" name="total" id="edittotal" class="form-control sh-summary-input text-end">
                            </div>
                            <div class="sh-summary-row border-bottom">
                                <span><?php echo $this->lang->line('discount'); ?> (<?php echo $currency_symbol; ?>)</span>
                                <div class="d-flex align-items-center gap-1">
                                    <input type="text" name="discount_percent" id="editdiscount_percent" class="form-control sh-summary-input-pct text-end discount_percent" placeholder="%">
                                    <span class="text-muted small">%</span>
                                    <input type="text" name="discount" id="editdiscount" value="<?php echo $result["discount"] ?>" class="form-control sh-summary-input text-end">
                                </div>
                            </div>
                            <div class="sh-summary-row border-bottom">
                                <span><?php echo $this->lang->line('tax'); ?> (<?php echo $currency_symbol; ?>)</span>
                                <input type="text" name="tax" id="edittax" value="<?php echo $result["tax"] ?>" class="form-control sh-summary-input sh-summary-input-tax text-end">
                            </div>
                            <div class="sh-summary-row border-bottom">
                                <span><?php echo $this->lang->line('net_amount'); ?></span>
                                <input type="text" name="net_amount" id="editnet_amount" value="<?php echo $result["net_amount"] ?>" class="form-control sh-summary-input text-end">
                            </div>
                        </div>
                    </div>
                </div>


</form> 

<script type="text/javascript">
    function multiply(id) {
        var packing_qty = parseFloat($('#packing_qty_edit' + id).val()) || 0;
        var stripe_qty = parseFloat($('#stripe_qty_edit' + id).val()) || 0;
        var free_qty = parseFloat($('#free_qty_edit' + id).val()) || 0;
        var paid_qty = packing_qty * stripe_qty;
        var quantity = paid_qty + free_qty;
        $('#quantity_edit' + id).val(quantity);
        var purchase_price = parseFloat($('#purchase_price_edit' + id).val()) || 0;
        var purchase_discount = parseFloat($('#purchase_discount_edit' + id).val()) || 0;
        var item_subtotal = paid_qty * purchase_price;
        var row_discount_amt = (item_subtotal * purchase_discount) / 100;
        var amount = item_subtotal - row_discount_amt;
        if (isNaN(amount) || amount < 0) amount = 0;
        $('#amount_edit' + id).val(amount.toFixed(2));
    }

    $(function () {
        //Initialize Select2 Elements
        $('.select2').select2();
    });
	
    var expiry_date = '<?php echo $result = strtr($this->customlib->getHospitalDateFormat(), ['d' => 'DD', 'm' => 'MM', 'Y' => 'YYYY',]) ?>';
    // .expires_date pickers initialized by parent purchase.php editPurchase() success callback (calls initMonthYearPicker)

    function editMore() {
        var table = document.getElementById("edittableID");
        var table_len = (table.rows.length);
        var id = parseInt(table_len);

        var medicine_options = "<option value=''><?php echo $this->lang->line('select') ?></option>";
        <?php if (!empty($medicines)) { foreach ($medicines as $mkey => $mvalue) { ?>
        medicine_options += "<option value='<?php echo $mvalue["id"]; ?>'><?php echo html_escape(addslashes($mvalue["medicine_name"])); ?></option>";
        <?php } } ?>

        var category_options = "<option value=''><?php echo $this->lang->line('select') ?></option>";
        <?php if (!empty($medicineCategory)) { foreach ($medicineCategory as $dkey => $dvalue) { ?>
        category_options += "<option value='<?php echo $dvalue["id"]; ?>'><?php echo html_escape(addslashes($dvalue["medicine_category"])); ?></option>";
        <?php } } ?>

        var div = "<td><select class='form-control select2 medicine_name' name='medicine_name[]' onchange='getmedicinedetails(this.value," + id + ")' id='medicine_edit_name" + id + "' >" + medicine_options + "</select></td>" +
            "<td><select class='form-control medicine_category' name='medicine_category_id[]' id='medicine_category_id" + id + "'>" + category_options + "</select></td>" +
            "<td><input type='text' id='batch_edit_no" + id + "' name='batch_no[]' class='form-control batch_no'></td>" +
            "<td><input type='text' id='edit_expiry_date" + id + "' name='expiry_date[]' class='form-control expires_date'></td>" +
            "<td><input type='text' id='mrp_edit_more" + id + "' name='mrp[]' class='form-control mrp'></td>" +
            "<td><input type='text' id='purchase_date_edit" + id + "' name='purchase_date[]' class='form-control date purchase_date' autocomplete='off'></td>" +
            "<td><input type='text' id='sale_rate_edit" + id + "' name='sale_rate[]' class='form-control sale_rate'></td>" +
            "<td><input type='number' min='0' step='1' id='packing_qty_edit" + id + "' name='packing_qty[]' class='form-control packing_qty'></td>" +
            "<td><input type='number' min='0' step='1' id='stripe_qty_edit" + id + "' name='stripe_qty[]' class='form-control stripe_qty'></td>" +
            "<td><div class='input-group'><input type='text' name='quantity[]' onchange='multiply(" + id + ")' onfocus='geteditQuantity(" + id + ")' id='quantity_edit" + id + "' class='form-control text-end quantity' readonly></div><input type='hidden' name='available_quantity[]' id='available_edit_quantity" + id + "'><input type=hidden class=form-control value='0' name='bill_detail_id[]'  /><input type='hidden' name='medicine_batch_id[]' id='medicine_batch_id" + id + "'></td>" +
            "<td><input type='text' name='purchase_price[]' onchange='multiply(" + id + ")' id='purchase_price_edit" + id + "' class='form-control text-end purchase_price'></td>" +
            "<td><input type='number' min='0' step='1' id='free_qty_edit" + id + "' name='free_qty[]' class='form-control text-end free_qty'></td>" +
            "<td><div class='input-group'><input type='text' class='form-control right-border-none purchase_tax' name='purchase_tax[]' id='purchase_tax_edit" + id + "' autocomplete='off'><span class='input-group-text'>%</span></div></td>" +
            "<td><div class='input-group'><input type='text' class='form-control right-border-none purchase_discount' name='purchase_discount[]' id='purchase_discount_edit" + id + "' autocomplete='off'><span class='input-group-text'>%</span></div></td>" +
            "<td width='10%'><input type='text' name='amount[]' id='amount_edit" + id + "' class='form-control text-end amount' readonly></td>";

        var row = table.insertRow(table_len).outerHTML = "<tr id='row" + id + "' class='white-space-nowrap'>" + div + "<td><button type='button' onclick='delete_row(" + id + ")' class='btn btn-sm btn-outline-danger'><i class='fa fa-remove'></i></button></td></tr>";

        // Month/year-only picker — defined in parent purchase.php (not handled by global .date delegation).
        if (typeof initMonthYearPicker === 'function') {
            document.querySelectorAll('#edittableID .expires_date').forEach(initMonthYearPicker);
        }
        $('#edit_bill .select2').select2({ dropdownParent: $('#edit_bill') });
    }

    function addEditTotal() {
        var total = 0;
         var tax_amount=0;
        var purchase_price = document.getElementsByName('amount[]');
        var tax = document.getElementsByName('purchase_tax[]');
        for (var i = 0; i < purchase_price.length; i++) {
            var inp = purchase_price[i];
            var tax_inp = tax[i];
            if (inp.value == '') {
                var inpvalue = 0;
            } else {
                var inpvalue = inp.value;
            }
            if (tax_inp.value == '') {
                    var tax_inpvalue = 0;
                } else {
                    var tax_inpvalue = tax_inp.value;
                }

            tax_amount +=parseFloat((inpvalue) * tax_inpvalue / 100);
            total += parseFloat(inpvalue);
        }
        $("#edittax").val(tax_amount.toFixed(2));
        var discount_percent = $("#editdiscount_percent").val();

        if (discount_percent != '') {
            var discount = (total * discount_percent) / 100;
            $("#editdiscount").val(discount.toFixed(2));
        } else {
            var discount = $("#editdiscount").val();           
        }            
            var tax = $("#edittax").val();          

        $("#edittotal").val(total.toFixed(2));
        var net_amount = parseFloat(total) + parseFloat(tax) - parseFloat(discount);
        $("#editnet_amount").val(net_amount.toFixed(2));
        var supplierid = $("#editsupplier").val();
        $("#editsupplierid").val(supplierid);
         var invoiceno = $("#invoicenoup").val();
        $("#editinvoiceno").val(invoiceno);
        var editdate = $("#dateedit_supplier").val();
        $("#editdate_supplier").val(editdate);
        $("#editbillsave").show();
    }

    function delete_row(id) {
        if (confirm("<?php echo $this->lang->line('are_you_sure'); ?>")) {
            var table = document.getElementById("edittableID");
            var rowCount = table.rows.length;
            $("#row" + id).html("");
        }
    }

    $(document).ready(function (e) {
        $("#editbill").on('submit', (function (e) {
            $("#editbillsave").btnLoading();
            var table = document.getElementById("edittableID");
            var rowCount = table.rows.length;
            for (var k = 0; k < rowCount; k++) {
                var quantityk = $('#quantity_edit' + k).val();
                var availquantityk = $('#available_edit_quantity' + k).val();
                if (parseInt(quantityk) > parseInt(availquantityk)) {
                    errorMsg('Order quantity should not be greater than available quantity');
                    return false;
                } else {
                }
            }
            e.preventDefault();
            $('#editsupplierid').val($('#editsupplier').val());
            $('#editinvoiceno').val($('#invoicenoup').val());
            $('#editdate_supplier').val($('#dateedit_supplier').val());
            $.ajax({
                url: '<?php echo base_url(); ?>admin/pharmacy/updateSupplierBill',
                type: "POST",
                data: new FormData(this),
                dataType: 'json',
                contentType: false,
                cache: false,
                processData: false,
                success: function (data) {
                    if (data.status == "fail") {
                        var message = "";
                        $.each(data.error, function (index, value) {
                            message += value;
                        });
                        errorMsg(message);
                    } else {
                        successMsg(data.message);
                        window.location.reload(true);
                    }
                },
                error: function () {}
            });
            $("#editbillsave").btnReset();
        }));
    });   
</script>

<script type="text/javascript">
    $(function () {
        $('#easySelectable').easySelectable();       
    })
</script>

<script type="text/javascript">          
                    (function ($) {
                        //selectable html elements
                        $.fn.easySelectable = function (options) {
                            var el = $(this);
                            var options = $.extend({
                                'item': 'li',
                                'state': true,
                                onSelecting: function (el) {
                                },
                                onSelected: function (el) {
                                },
                                onUnSelected: function (el) {
                                }
                            }, options);
                            el.on('dragstart', function (event) {
                                event.preventDefault();
                            });
                            el.off('mouseover');
                            el.addClass('easySelectable');
                            if (options.state) {
                                el.find(options.item).addClass('es-selectable');
                                el.on('mousedown', options.item, function (e) {
                                    $(this).trigger('start_select');
                                    var offset = $(this).offset();
                                    var hasClass = $(this).hasClass('es-selected');
                                    var prev_el = false;
                                    el.on('mouseover', options.item, function (e) {
                                        if (prev_el == $(this).index())
                                            return true;
                                        prev_el = $(this).index();
                                        var hasClass2 = $(this).hasClass('es-selected');
                                        if (!hasClass2) {
                                            $(this).addClass('es-selected').trigger('selected');
                                            el.trigger('selected');
                                            options.onSelecting($(this));
                                            options.onSelected($(this));
                                        } else {
                                            $(this).removeClass('es-selected').trigger('unselected');
                                            el.trigger('unselected');
                                            options.onSelecting($(this))
                                            options.onUnSelected($(this));
                                        }
                                    });
                                    if (!hasClass) {
                                        $(this).addClass('es-selected').trigger('selected');
                                        el.trigger('selected');
                                        options.onSelecting($(this));
                                        options.onSelected($(this));
                                    } else {
                                        $(this).removeClass('es-selected').trigger('unselected');
                                        el.trigger('unselected');
                                        options.onSelecting($(this));
                                        options.onUnSelected($(this));
                                    }
                                    var relativeX = (e.pageX - offset.left);
                                    var relativeY = (e.pageY - offset.top);
                                });
                                $(document).on('mouseup', function () {
                                    el.off('mouseover');
                                });
                            } else {
                                el.off('mousedown');
                            }
                        };
                    })(jQuery);

            $(document).ready(function () {
                // Basic
                $('.filestyle').dropify();

                // Translated
                $('.dropify-fr').dropify({
                    messages: {
                        default: 'Glissez-déposez un fichier ici ou cliquez',
                        replace: 'Glissez-déposez un fichier ou cliquez pour remplacer',
                        remove: 'Supprimer',
                        error: 'Désolé, le fichier trop volumineux'
                    }
                });

                // Used events
                var drEvent = $('#input-file-events').dropify();

                drEvent.on('dropify.beforeClear', function (event, element) {
                    return confirm("Do you really want to delete \"" + element.file.name + "\" ?");
                });

                drEvent.on('dropify.afterClear', function (event, element) {
                    alert('File deleted');
                });

                drEvent.on('dropify.errors', function (event, element) {
                    console.log('Has Errors');
                });

                var drDestroy = $('#input-file-to-destroy').dropify();
                drDestroy = drDestroy.data('dropify')
                $('#toggleDropify').on('click', function (e) {
                    e.preventDefault();
                    if (drDestroy.isDropified()) {
                        drDestroy.destroy();
                    } else {
                        drDestroy.init();
                    }
                })
            });
</script>