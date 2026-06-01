<%@ Page Title="Quản Lý Mã Giảm Giá" Language="C#" MasterPageFile="~/View/admin/Admin.Master" AutoEventWireup="true" CodeBehind="QuanLyMaGiamGia.aspx.cs" Inherits="MonaFruit.View.admin.QuanLyMaGiamGia" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Work+Sans:wght@400;500;600;700;900&amp;display=swap" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" rel="stylesheet"/>
    <style>
        .material-symbols-outlined { font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="layout-content-container mx-auto flex max-w-7xl flex-col flex-1 p-4 sm:p-8 bg-gray-50 min-h-screen">
        
        <header class="flex flex-wrap justify-between items-center gap-4 mb-8">
            <div>
                <h1 class="text-gray-900 text-3xl font-bold leading-tight tracking-tight">Quản lý Voucher</h1>
                <p class="text-gray-500 text-sm mt-1">Quản lý mã giảm giá và các chương trình khuyến mãi.</p>
            </div>
            
            <asp:Button ID="btnCreateNew" runat="server" Text="+ Tạo mã mới" OnClick="btnCreateNew_Click" 
                 CssClass="cursor-pointer rounded-lg bg-emerald-600 px-5 py-2.5 text-white font-bold hover:bg-emerald-700 shadow-lg shadow-emerald-500/30 focus:outline-none transition-all transform hover:-translate-y-0.5" />
        </header>

        <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="mb-6 p-4 rounded-lg border bg-white shadow-sm">
            <asp:Label ID="lblMessage" runat="server" CssClass="font-medium"></asp:Label>
        </asp:Panel>

        <div id="viewList" runat="server">
            
            <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-4 mb-6">
                <div class="flex flex-col sm:flex-row gap-4 justify-between items-center">
                    <div class="relative w-full sm:max-w-md">
                        <div class="absolute inset-y-0 left-0 flex items-center pl-3 pointer-events-none">
                            <span class="material-symbols-outlined text-gray-400">search</span>
                        </div>
                        <asp:TextBox ID="txtSearch" runat="server" AutoPostBack="true" OnTextChanged="txtSearch_TextChanged"
                            CssClass="block w-full p-2.5 pl-10 text-sm text-gray-900 border border-gray-300 rounded-lg bg-gray-50 focus:ring-emerald-500 focus:border-emerald-500" 
                            placeholder="Tìm kiếm mã voucher..."></asp:TextBox>
                    </div>
                </div>
            </div>

            <asp:Panel ID="pnlList" runat="server" CssClass="bg-white rounded-xl shadow-sm border border-gray-200 overflow-hidden">
                <div class="overflow-x-auto">
                    <table class="w-full text-sm text-left text-gray-600">
                        <thead class="text-xs text-gray-700 uppercase bg-gray-100">
                            <tr>
                                <th class="px-6 py-4">Mã Voucher</th>
                                <th class="px-6 py-4">Giá trị giảm</th>
                                <th class="px-6 py-4 text-center">Bắt đầu</th>
                                <th class="px-6 py-4 text-center">Kết thúc</th>
                                <th class="px-6 py-4 text-center">Trạng thái</th>
                                <th class="px-6 py-4 w-24 text-right">Tác vụ</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-gray-200">
                            <asp:Repeater ID="rptVouchers" runat="server" OnItemCommand="rptVouchers_ItemCommand">
                                <ItemTemplate>
                                    <tr class="bg-white hover:bg-gray-50 transition-colors">
                                        <td class="px-6 py-4 font-bold text-gray-900">
                                            <%# Eval("MaGiamGia") %>
                                        </td>
                                        <td class="px-6 py-4 font-bold text-emerald-600">
                                            <%# Eval("GiaTriGiam", "{0:N0}") %>
                                        </td>
                                        <td class="px-6 py-4 text-center text-gray-500">
                                            <%# Eval("NgayBatDau", "{0:dd/MM/yyyy}") %>
                                        </td>
                                        <td class="px-6 py-4 text-center text-gray-500">
                                            <%# Eval("NgayKetThuc", "{0:dd/MM/yyyy}") %>
                                        </td>
                                        <td class="px-6 py-4 text-center">
                                            <%# CalculateStatus(Eval("NgayBatDau"), Eval("NgayKetThuc")) %>
                                        </td>
                                        <td class="px-6 py-4 text-right">
                                            <div class="flex justify-end gap-2">
                                                <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditItem" CommandArgument='<%# Eval("v_id") %>' 
                                                    CausesValidation="false" CssClass="p-2 rounded-lg text-blue-600 hover:bg-blue-50 transition-colors" ToolTip="Chỉnh sửa">
                                                    <span class="material-symbols-outlined text-[20px]">edit_square</span>
                                                </asp:LinkButton>
                                                <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteVoucher" CommandArgument='<%# Eval("v_id") %>' 
                                                    OnClientClick="return confirm('Cảnh báo: Hành động này không thể hoàn tác!\nBạn có chắc chắn muốn xóa mã này?');" 
                                                    CausesValidation="false" CssClass="p-2 rounded-lg text-red-600 hover:bg-red-50 transition-colors" ToolTip="Xóa">
                                                    <span class="material-symbols-outlined text-[20px]">delete</span>
                                                </asp:LinkButton>
                                            </div>
                                        </td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                    </table>
                </div>

                <asp:Panel ID="pnlNoData" runat="server" Visible="false" CssClass="flex flex-col items-center justify-center p-12 text-center">
                    <span class="material-symbols-outlined text-6xl text-gray-300 mb-3">confirmation_number</span>
                    <span class="text-gray-500 text-lg">Không tìm thấy mã giảm giá nào.</span>
                </asp:Panel>
            </asp:Panel>
        </div>

        <div id="viewForm" runat="server" visible="false">
            <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
                
                <div class="lg:col-span-2 space-y-6">
                    <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6">
                        <h2 class="text-xl font-bold mb-6 text-gray-800 flex items-center gap-2 pb-4 border-b">
                            <span class="material-symbols-outlined text-emerald-600">confirmation_number</span>
                            <asp:Literal ID="litFormTitle" runat="server"></asp:Literal>
                        </h2>

                        <div class="space-y-4">
                            <div>
                                <label class="block mb-2 text-sm font-medium text-gray-900">Mã Voucher <span class="text-red-500">*</span></label>
                                <asp:TextBox ID="txtMaGiamGia" runat="server" CssClass="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-emerald-500 focus:border-emerald-500 block w-full p-2.5" placeholder="VD: SALE50"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvMaGiamGia" runat="server" ControlToValidate="txtMaGiamGia" ErrorMessage="Vui lòng nhập mã" CssClass="text-xs text-red-500 mt-1" Display="Dynamic"></asp:RequiredFieldValidator>
                            </div>

                            <div>
                                <label class="block mb-2 text-sm font-medium text-gray-900">Giá trị giảm (VNĐ) <span class="text-red-500">*</span></label>
                                <asp:TextBox ID="txtGiaTriGiam" runat="server" TextMode="Number" CssClass="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-emerald-500 focus:border-emerald-500 block w-full p-2.5" placeholder="VD: 50000"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvGiaTriGiam" runat="server" ControlToValidate="txtGiaTriGiam" ErrorMessage="Vui lòng nhập giá trị giảm" CssClass="text-xs text-red-500 mt-1" Display="Dynamic"></asp:RequiredFieldValidator>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="lg:col-span-1 space-y-6">
                    
                    <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6">
                        <h3 class="font-bold text-gray-800 mb-4 text-sm uppercase tracking-wide">Thời gian hiệu lực</h3>
                        
                        <div class="space-y-4">
                            <div>
                                <label class="block mb-2 text-sm font-medium text-gray-900">Ngày bắt đầu</label>
                                <asp:TextBox ID="txtNgayBatDau" runat="server" TextMode="Date" CssClass="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-emerald-500 focus:border-emerald-500 block w-full p-2.5"></asp:TextBox>
                            </div>

                            <div>
                                <label class="block mb-2 text-sm font-medium text-gray-900">Ngày kết thúc</label>
                                <asp:TextBox ID="txtNgayKetThuc" runat="server" TextMode="Date" CssClass="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-emerald-500 focus:border-emerald-500 block w-full p-2.5"></asp:TextBox>
                            </div>
                        </div>
                    </div>

                    <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6">
                        <h3 class="font-bold text-gray-800 mb-4 text-sm uppercase tracking-wide">Hành động</h3>
                        <div class="flex flex-col gap-3">
                            <asp:Button ID="btnSave" runat="server" Text="Lưu voucher" OnClick="btnSave_Click" 
                                CssClass="w-full text-white bg-emerald-600 hover:bg-emerald-700 focus:ring-4 focus:ring-emerald-300 font-bold rounded-lg text-sm px-5 py-3 cursor-pointer shadow transition-colors" />
                            
                            <asp:Button ID="btnCancel" runat="server" Text="Quay lại danh sách" OnClick="btnCancel_Click" 
                                CssClass="w-full text-gray-900 bg-white border border-gray-300 hover:bg-gray-100 focus:ring-4 focus:ring-gray-200 font-medium rounded-lg text-sm px-5 py-3 cursor-pointer transition-colors" />
                        </div>
                    </div>

                </div>
            </div>
        </div>

    </div>
</asp:Content>