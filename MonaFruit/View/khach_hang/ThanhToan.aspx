<%@ Page Title="Thanh Toán" Language="C#" MasterPageFile="~/View/khach_hang/Head.Master" AutoEventWireup="true" CodeBehind="ThanhToan.aspx.cs" Inherits="MonaFruit.View.khach_hang.ThanhToan" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .checkout-header { font-weight: 700; font-size: 18px; margin-bottom: 20px; text-transform: uppercase; color: #333; }
        .form-label { font-weight: 600; font-size: 13px; color: #4b5563; margin-bottom: 6px; display: block; }
        .form-input { width: 100%; padding: 10px 12px; border: 1px solid #d1d5db; border-radius: 4px; font-size: 14px; outline: none; transition: all 0.2s; }
        .form-input:focus { border-color: #81c408; box-shadow: 0 0 0 1px #81c408; }
        
        /* Cột phải */
        .order-summary { border: 2px solid #81c408; padding: 24px; background: #fff; }
        .summary-row { display: flex; justify-content: space-between; padding: 12px 0; border-bottom: 1px solid #f3f4f6; font-size: 14px; }
        .summary-row.total { border-top: 2px solid #f3f4f6; border-bottom: none; font-weight: bold; font-size: 18px; color: #d32f2f; margin-top: 10px; }
        .payment-option { border: 1px solid #e5e7eb; padding: 15px; margin-bottom: 10px; border-radius: 4px; cursor: pointer; transition: all 0.2s; }
        .payment-option:hover { border-color: #81c408; }
        
        .btn-order { background-color: #81c408; color: white; width: 100%; padding: 14px; font-weight: bold; font-size: 16px; border-radius: 4px; text-transform: uppercase; transition: background 0.2s; }
        .btn-order:hover { background-color: #6ea507; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="bg-gray-50 min-h-screen py-10">
        <div class="max-w-screen-xl mx-auto px-4">
            
            <div class="grid grid-cols-1 lg:grid-cols-12 gap-8">
                
                <div class="lg:col-span-7">
                    <h2 class="checkout-header">Thông tin thanh toán</h2>
                    
                    <div class="space-y-4">
                        <div>
                            <label class="form-label">Họ và tên *</label>
                            <asp:TextBox ID="txtHoTen" runat="server" CssClass="form-input" placeholder="Nguyễn Văn A"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvHoTen" runat="server" ControlToValidate="txtHoTen" ErrorMessage="Vui lòng nhập họ tên" CssClass="text-red-500 text-xs" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>

                        <div>
                            <label class="form-label">Địa chỉ *</label>
                            <asp:TextBox ID="txtDiaChi" runat="server" CssClass="form-input mb-2" placeholder="Số nhà, tên đường..."></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvDiaChi" runat="server" ControlToValidate="txtDiaChi" ErrorMessage="Bắt buộc nhập địa chỉ" CssClass="text-red-500 text-xs" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>

                        <div>
                            <label class="form-label">Tỉnh / Thành phố *</label>
                            <asp:TextBox ID="txtTinhThanh" runat="server" CssClass="form-input"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvTinh" runat="server" ControlToValidate="txtTinhThanh" ErrorMessage="Bắt buộc" CssClass="text-red-500 text-xs" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>

                        <div class="grid grid-cols-2 gap-4">
                            <div>
                                <label class="form-label">Số điện thoại *</label>
                                <asp:TextBox ID="txtSDT" runat="server" CssClass="form-input"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvSDT" runat="server" ControlToValidate="txtSDT" ErrorMessage="Bắt buộc" CssClass="text-red-500 text-xs" Display="Dynamic"></asp:RequiredFieldValidator>
                            </div>
                            <div>
                                <label class="form-label">Địa chỉ email *</label>
                                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-input"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Bắt buộc" CssClass="text-red-500 text-xs" Display="Dynamic"></asp:RequiredFieldValidator>
                            </div>
                        </div>

                        <div class="pt-2">
                            <label class="form-label">Ghi chú đơn hàng (tùy chọn)</label>
                            <asp:TextBox ID="txtGhiChu" runat="server" TextMode="MultiLine" Rows="4" CssClass="form-input" placeholder="Ghi chú về đơn hàng..."></asp:TextBox>
                        </div>
                    </div>
                </div>

                <div class="lg:col-span-5">
                    <div class="order-summary shadow-lg sticky top-24">
                        <h2 class="checkout-header" style="border-bottom: 2px solid #eee; padding-bottom: 10px;">THÔNG TIN ĐƠN HÀNG</h2>
                        
                        <div class="max-h-60 overflow-y-auto pr-2 mb-4 border-b border-gray-100 pb-4">
                            <asp:Repeater ID="rptOrderItems" runat="server">
                                <ItemTemplate>
                                    <div class="flex justify-between items-center py-2 text-sm">
                                        <div class="text-gray-600">
                                            <%# Eval("TenSP") %> <strong class="text-gray-900">× <%# Eval("SoLuong") %></strong>
                                        </div>
                                        <div class="font-bold text-gray-700"><%# Eval("ThanhTien", "{0:N0}₫") %></div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>

                        <div class="py-4 border-b border-gray-100 mb-4">
                            <label class="form-label text-xs uppercase text-gray-500">Mã giảm giá / Voucher</label>
                            <div class="flex gap-2">
                                <asp:TextBox ID="txtVoucherCode" runat="server" CssClass="form-input text-sm" placeholder="Nhập mã voucher..."></asp:TextBox>
                                <asp:Button ID="btnApplyVoucher" runat="server" Text="Áp dụng" OnClick="btnApplyVoucher_Click" CausesValidation="false" 
                                    CssClass="bg-gray-800 text-white px-4 py-2 rounded text-sm font-bold cursor-pointer hover:bg-gray-700 transition" />
                            </div>
                            <asp:Label ID="lblVoucherMessage" runat="server" CssClass="text-xs mt-2 block font-medium"></asp:Label>
                        </div>

                        <div class="summary-row">
                            <span class="text-gray-600 font-medium">Tạm tính</span>
                            <span class="font-bold text-gray-800"><asp:Literal ID="litTamTinh" runat="server"></asp:Literal></span>
                        </div>
                        
                        <div class="summary-row" id="rowGiamGia" runat="server" visible="false">
                            <span class="text-gray-600 font-medium">Giảm giá (<asp:Literal ID="litMaGiam" runat="server"></asp:Literal>)</span>
                            <span class="font-bold text-green-600">-<asp:Literal ID="litSoTienGiam" runat="server"></asp:Literal></span>
                        </div>

                        <div class="summary-row">
                            <span class="text-gray-600 font-medium">Giao hàng</span>
                            <span class="text-gray-500 text-sm">Miễn phí</span>
                        </div>
                        <div class="summary-row total">
                            <span>TỔNG CỘNG</span>
                            <span><asp:Literal ID="litTongTien" runat="server"></asp:Literal></span>
                        </div>

                        <div class="mt-6 space-y-3">
                            <div class="payment-option">
                                <label class="flex items-center gap-3 cursor-pointer">
                                    <asp:RadioButton ID="rbBank" runat="server" GroupName="Payment" Checked="true" />
                                    <span class="font-bold text-gray-700 text-sm">Chuyển khoản ngân hàng</span>
                                </label>
                            </div>
                            <div class="payment-option">
                                <label class="flex items-center gap-3 cursor-pointer">
                                    <asp:RadioButton ID="rbCOD" runat="server" GroupName="Payment" />
                                    <span class="font-bold text-gray-700 text-sm">Trả tiền mặt khi nhận hàng</span>
                                </label>
                            </div>
                            <div class="payment-option">
                                <label class="flex items-center gap-3 cursor-pointer">
                                    <asp:RadioButton ID="rbMomo" runat="server" GroupName="Payment" />
                                    <img src="https://developers.momo.vn/v3/vi/img/logo.svg" class="w-6 h-6 rounded" />
                                    <span class="font-bold text-[#a50064] text-sm">Thanh toán qua Ví MoMo</span>
                                </label>
                            </div>
                        </div>

                        <asp:Panel ID="pnlEmptyCart" runat="server" Visible="false"></asp:Panel>
                        <asp:Panel ID="pnlContent" runat="server" Visible="true"></asp:Panel>

                        <asp:Button ID="btnDatHang" runat="server" Text="ĐẶT HÀNG" OnClick="btnDatHang_Click" CssClass="btn-order cursor-pointer border-none mt-6" CausesValidation="false"/>
                    </div>
                </div>

            </div>
        </div>
    </div>
</asp:Content>