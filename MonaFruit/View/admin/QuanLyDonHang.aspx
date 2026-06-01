<%@ Page Title="Quản lý Đơn hàng" Language="C#" MasterPageFile="~/View/admin/Admin.Master" AutoEventWireup="true" CodeBehind="QuanLyDonHang.aspx.cs" Inherits="MonaFruit.View.admin.QuanLyDonHang" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Work+Sans:wght@400;500;600;700;900&amp;display=swap" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" rel="stylesheet"/>
    <style>
        .material-symbols-outlined { font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24; }
        .modal-overlay { background-color: rgba(0, 0, 0, 0.5); }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="layout-content-container mx-auto flex max-w-7xl flex-col flex-1 p-4 sm:p-8 bg-gray-50 min-h-screen relative">
    
        <div class="flex flex-wrap items-center justify-between gap-4 mb-8">
            <div>
                <h1 class="text-3xl font-bold text-gray-900 tracking-tight">Quản lý Đơn hàng</h1>
                <p class="text-gray-500 text-sm mt-1">Theo dõi và xử lý đơn hàng của khách.</p>
            </div>
        </div>

        <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 mb-6">
             <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4">
                
                <div class="lg:col-span-1">
                    <label class="block text-xs font-semibold text-gray-500 mb-1">Từ khóa</label>
                    <div class="relative">
                        <span class="material-symbols-outlined absolute left-3 top-2.5 text-gray-400">search</span>
                        <asp:TextBox ID="txtSearch" runat="server" CssClass="w-full pl-10 pr-4 py-2.5 bg-gray-50 border border-gray-300 rounded-lg focus:ring-2 focus:ring-emerald-500 outline-none transition text-sm" placeholder="Mã đơn, tên khách..."></asp:TextBox>
                    </div>
                </div>

                <div>
                    <label class="block text-xs font-semibold text-gray-500 mb-1">Trạng thái</label>
                    <asp:DropDownList ID="ddlStatus" runat="server" CssClass="w-full px-4 py-2.5 bg-gray-50 border border-gray-300 rounded-lg focus:ring-2 focus:ring-emerald-500 outline-none transition text-sm">
                        <asp:ListItem Value="">-- Tất cả --</asp:ListItem>
                        <asp:ListItem Value="ChoXacNhan">Chờ xác nhận</asp:ListItem>
                        <asp:ListItem Value="DaXacNhan">Đã xác nhận</asp:ListItem>
                        <asp:ListItem Value="DangGiao">Đang giao</asp:ListItem>
                        <asp:ListItem Value="DaGiao">Đã giao</asp:ListItem>
                        <asp:ListItem Value="DaHuy">Đã hủy</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="flex items-end">
                    <asp:Button ID="btnFilter" runat="server" Text="Lọc dữ liệu" OnClick="btnFilter_Click" 
                        CssClass="w-full py-2.5 bg-emerald-600 hover:bg-emerald-700 text-white font-bold rounded-lg shadow-md transition cursor-pointer" />
                </div>
            </div>
        </div>

        <div class="bg-white rounded-xl shadow-sm border border-gray-200 overflow-hidden">
            <div class="overflow-x-auto">
                <table class="w-full text-left text-sm text-gray-600">
                    <thead class="bg-gray-100 border-b border-gray-200">
                        <tr>
                            <th class="w-12 px-6 py-4 text-center">
                                <input class="h-4 w-4 rounded border-gray-300 text-emerald-600 focus:ring-emerald-500 cursor-pointer" type="checkbox"/>
                            </th>
                            <th class="px-6 py-4 font-bold text-gray-700 uppercase tracking-wider">Mã Đơn</th>
                            <th class="px-6 py-4 font-bold text-gray-700 uppercase tracking-wider">Khách hàng</th>
                            <th class="px-6 py-4 font-bold text-gray-700 uppercase tracking-wider">Ngày đặt</th>
                            <th class="px-6 py-4 font-bold text-gray-700 uppercase tracking-wider">Tổng tiền</th>
                            <th class="px-6 py-4 font-bold text-gray-700 uppercase tracking-wider text-center">Trạng thái</th>
                            <th class="px-6 py-4 font-bold text-gray-700 uppercase tracking-wider">Thanh toán</th>
                            <th class="px-6 py-4 font-bold text-gray-700 uppercase tracking-wider text-right">Hành động</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-gray-200">
                        <asp:Repeater ID="rptDonHang" runat="server" OnItemCommand="rptDonHang_ItemCommand">
                            <ItemTemplate>
                                <tr class="hover:bg-gray-50 transition-colors">
                                    <td class="px-6 py-4 text-center"><input class="h-4 w-4 rounded border-gray-300" type="checkbox"/></td>
                                    <td class="px-6 py-4 font-bold text-gray-900">#MNF-<%# Eval("Dh_id") %></td>
                                    <td class="px-6 py-4">
                                        <div class="font-medium text-gray-900"><%# Eval("HoVaTen") %></div>
                                        <div class="text-xs text-gray-400">Khách vãng lai</div>
                                    </td>
                                    <td class="px-6 py-4 text-gray-500">
                                        <%# Eval("NgayDat", "{0:dd/MM/yyyy}") %>
                                        <div class="text-xs text-gray-400"><%# Eval("NgayDat", "{0:HH:mm}") %></div>
                                    </td>
                                    <td class="px-6 py-4 font-bold text-emerald-600"><%# string.Format("{0:N0}đ", Eval("TongTien")) %></td>
                                    <td class="px-6 py-4 text-center"><%# GetStatusHtml(Eval("TrangThai").ToString()) %></td>
                                    <td class="px-6 py-4">
                                        <span class="text-xs font-medium px-2 py-1 rounded bg-gray-100 text-gray-600 border border-gray-200"><%# Eval("PhuongThucTT") %></span>
                                    </td>
                                    
                                    <td class="px-6 py-4 text-right">
                                        <div class="flex items-center justify-end gap-2">
                                            <asp:LinkButton ID="btnView" runat="server" CommandArgument='<%# Eval("Dh_id") %>' 
                                                CssClass="p-2 text-blue-600 hover:bg-blue-50 rounded-lg transition" ToolTip="Xem chi tiết">
                                                <span class="material-symbols-outlined text-[20px]">visibility</span>
                                            </asp:LinkButton>
                                            
                                            <asp:LinkButton ID="btnUpdate" runat="server" 
                                                CommandName="UpdateStatus" 
                                                CommandArgument='<%# Eval("Dh_id") %>' 
                                                CssClass="p-2 text-orange-500 hover:bg-orange-50 rounded-lg transition" ToolTip="Cập nhật trạng thái">
                                                <span class="material-symbols-outlined text-[20px]">edit_note</span>
                                            </asp:LinkButton>
                                            
                                            <asp:LinkButton ID="btnCancel" runat="server" CommandArgument='<%# Eval("Dh_id") %>' 
                                                OnClientClick="return confirm('Bạn có chắc muốn hủy đơn hàng này?');"
                                                CssClass="p-2 text-red-600 hover:bg-red-50 rounded-lg transition" ToolTip="Hủy đơn hàng">
                                                <span class="material-symbols-outlined text-[20px]">block</span>
                                            </asp:LinkButton>
                                        </div>
                                    </td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>
            </div>
            <asp:Panel ID="pnlNoData" runat="server" Visible="false" CssClass="p-10 text-center flex flex-col items-center justify-center">
                <span class="material-symbols-outlined text-6xl text-gray-300 mb-3">shopping_cart_off</span>
                <p class="text-gray-500">Không tìm thấy đơn hàng nào phù hợp.</p>
            </asp:Panel>
        </div>

        <asp:Panel ID="pnlUpdateModal" runat="server" Visible="false" CssClass="fixed inset-0 z-50 flex items-center justify-center modal-overlay">
            <div class="bg-white rounded-xl shadow-2xl w-full max-w-md mx-4 overflow-hidden transform transition-all">
                <div class="px-6 py-4 border-b border-gray-100 flex justify-between items-center bg-gray-50">
                    <h3 class="text-lg font-bold text-gray-800">Cập nhật trạng thái đơn</h3>
                    <asp:LinkButton ID="btnCloseModal" runat="server" OnClick="btnCloseModal_Click" CssClass="text-gray-400 hover:text-gray-600">
                        <span class="material-symbols-outlined">close</span>
                    </asp:LinkButton>
                </div>
                
                <div class="p-6 space-y-4">
                    <asp:HiddenField ID="hfCurrentOrderId" runat="server" />
                    
                    <div class="flex items-center gap-2 mb-2">
                        <span class="text-sm font-semibold text-gray-500">Mã đơn hàng:</span>
                        <span class="font-bold text-emerald-600 text-lg">#MNF-<asp:Literal ID="litModalOrderId" runat="server"></asp:Literal></span>
                    </div>

                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">Chọn trạng thái mới</label>
                        <asp:DropDownList ID="ddlUpdateStatus" runat="server" CssClass="w-full px-4 py-2 bg-white border border-gray-300 rounded-lg focus:ring-2 focus:ring-emerald-500 outline-none">
                            <asp:ListItem Value="ChoXacNhan">Chờ xác nhận</asp:ListItem>
                            <asp:ListItem Value="DaXacNhan">Đã xác nhận</asp:ListItem>
                            <asp:ListItem Value="DangGiao">Đang giao</asp:ListItem>
                            <asp:ListItem Value="DaGiao">Đã giao</asp:ListItem>
                            <asp:ListItem Value="DaHuy">Đã hủy</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>

                <div class="px-6 py-4 bg-gray-50 flex justify-end gap-3">
                    <asp:Button ID="btnCancelUpdate" runat="server" Text="Hủy bỏ" OnClick="btnCloseModal_Click" 
                        CssClass="px-4 py-2 bg-white border border-gray-300 text-gray-700 font-medium rounded-lg hover:bg-gray-50 cursor-pointer" />
                    <asp:Button ID="btnSaveStatus" runat="server" Text="Lưu thay đổi" OnClick="btnSaveStatus_Click" 
                        CssClass="px-4 py-2 bg-emerald-600 text-white font-bold rounded-lg hover:bg-emerald-700 shadow-sm cursor-pointer" />
                </div>
            </div>
        </asp:Panel>

    </div>
</asp:Content>