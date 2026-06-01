<%@ Page Title="Quản lý Đơn hàng" Language="C#" MasterPageFile="~/View/admin/Admin.Master" AutoEventWireup="true" CodeBehind="QuanLyDonHang.aspx.cs" Inherits="MonaFruit.View.admin.QuanLyDonHang" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Work+Sans:wght@400;500;600;700;900&amp;display=swap" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" rel="stylesheet"/>

    <style>
        .material-symbols-outlined { font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="layout-content-container mx-auto flex max-w-7xl flex-col flex-1 p-4 sm:p-8 bg-gray-50 min-h-screen">
    
        <div class="flex flex-wrap items-center justify-between gap-4 mb-8">
            <div>
                <h1 class="text-3xl font-bold text-gray-900 tracking-tight">Quản lý Đơn hàng</h1>
                <p class="text-gray-500 text-sm mt-1">Theo dõi và xử lý đơn hàng của khách.</p>
            </div>
            </div>

        <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 mb-6">
            <h2 class="text-sm font-bold text-gray-700 uppercase mb-4 tracking-wide">Bộ lọc tìm kiếm</h2>
            
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4">
                <div class="lg:col-span-1">
                    <label class="block text-xs font-semibold text-gray-500 mb-1">Từ khóa</label>
                    <div class="relative">
                        <span class="material-symbols-outlined absolute left-3 top-2.5 text-gray-400">search</span>
                        <asp:TextBox ID="txtSearch" runat="server" CssClass="w-full pl-10 pr-4 py-2.5 bg-gray-50 border border-gray-300 rounded-lg focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 outline-none transition text-gray-900 placeholder-gray-400" placeholder="Mã đơn, tên khách..."></asp:TextBox>
                    </div>
                </div>

                <div>
                    <label class="block text-xs font-semibold text-gray-500 mb-1">Trạng thái đơn</label>
                    <asp:DropDownList ID="ddlStatus" runat="server" CssClass="w-full px-4 py-2.5 bg-gray-50 border border-gray-300 rounded-lg focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 outline-none transition text-gray-900 cursor-pointer">
                        <asp:ListItem Value="">-- Tất cả --</asp:ListItem>
                        <asp:ListItem Value="ChoXacNhan">Chờ xác nhận</asp:ListItem>
                        <asp:ListItem Value="DaXacNhan">Đã xác nhận</asp:ListItem>
                        <asp:ListItem Value="DangGiao">Đang giao hàng</asp:ListItem>
                        <asp:ListItem Value="DaGiao">Đã giao thành công</asp:ListItem>
                        <asp:ListItem Value="DaHuy">Đã hủy</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div>
                    <label class="block text-xs font-semibold text-gray-500 mb-1">Ngày đặt hàng</label>
                    <input type="date" runat="server" id="txtDateFilter" class="w-full px-4 py-2.5 bg-gray-50 border border-gray-300 rounded-lg focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 outline-none transition text-gray-900" />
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
                        <asp:Repeater ID="rptDonHang" runat="server">
                            <ItemTemplate>
                                <tr class="hover:bg-gray-50 transition-colors">
                                    <td class="px-6 py-4 text-center">
                                        <input class="h-4 w-4 rounded border-gray-300 text-emerald-600 focus:ring-emerald-500 cursor-pointer" type="checkbox"/>
                                    </td>
                                    <td class="px-6 py-4 font-bold text-gray-900">
                                        #MNF-<%# Eval("Dh_id") %>
                                    </td>
                                    <td class="px-6 py-4">
                                        <div class="font-medium text-gray-900"><%# Eval("HoVaTen") %></div>
                                        <div class="text-xs text-gray-400">Khách vãng lai</div>
                                    </td>
                                    <td class="px-6 py-4 text-gray-500">
                                        <%# Eval("NgayDat", "{0:dd/MM/yyyy}") %>
                                        <div class="text-xs text-gray-400"><%# Eval("NgayDat", "{0:HH:mm}") %></div>
                                    </td>
                                    <td class="px-6 py-4 font-bold text-emerald-600">
                                        <%# string.Format("{0:N0}đ", Eval("TongTien")) %>
                                    </td>
                                    <td class="px-6 py-4 text-center">
                                        <%# GetStatusHtml(Eval("TrangThai").ToString()) %>
                                    </td>
                                    <td class="px-6 py-4">
                                        <span class="text-xs font-medium px-2 py-1 rounded bg-gray-100 text-gray-600 border border-gray-200">
                                            <%# Eval("PhuongThucTT") %>
                                        </span>
                                    </td>
                                    <td class="px-6 py-4 text-right">
                                        <div class="flex items-center justify-end gap-2">
                                            <asp:LinkButton ID="btnView" runat="server" CommandArgument='<%# Eval("Dh_id") %>' 
                                                CssClass="p-2 text-blue-600 hover:bg-blue-50 rounded-lg transition" ToolTip="Xem chi tiết">
                                                <span class="material-symbols-outlined text-[20px]">visibility</span>
                                            </asp:LinkButton>
                                            
                                            <asp:LinkButton ID="btnUpdate" runat="server" CommandArgument='<%# Eval("Dh_id") %>' 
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

        <div class="mt-6 flex items-center justify-between border-t border-gray-200 pt-4">
            <p class="text-sm text-gray-500">
                Hiển thị <span class="font-bold text-gray-900">1-10</span> trên tổng số <span class="font-bold text-gray-900">50</span> đơn hàng
            </p>
            <div class="flex items-center gap-2">
                <button type="button" class="w-9 h-9 flex items-center justify-center rounded-lg border border-gray-300 text-gray-500 hover:bg-gray-50 disabled:opacity-50">
                    <span class="material-symbols-outlined text-lg">chevron_left</span>
                </button>
                <button type="button" class="w-9 h-9 flex items-center justify-center rounded-lg bg-emerald-600 text-white font-bold text-sm shadow-md">1</button>
                <button type="button" class="w-9 h-9 flex items-center justify-center rounded-lg border border-gray-300 text-gray-600 hover:bg-gray-50 text-sm">2</button>
                <button type="button" class="w-9 h-9 flex items-center justify-center rounded-lg border border-gray-300 text-gray-600 hover:bg-gray-50 text-sm">3</button>
                <button type="button" class="w-9 h-9 flex items-center justify-center rounded-lg border border-gray-300 text-gray-500 hover:bg-gray-50">
                    <span class="material-symbols-outlined text-lg">chevron_right</span>
                </button>
            </div>
        </div>

    </div>
</asp:Content>