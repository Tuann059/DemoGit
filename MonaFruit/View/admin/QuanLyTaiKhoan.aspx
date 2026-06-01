<%@ Page Title="Quản lý Tài khoản" Language="C#" MasterPageFile="~/View/admin/Admin.Master" AutoEventWireup="true" CodeBehind="QuanLyTaiKhoan.aspx.cs" Inherits="MonaFruit.View.admin.QuanLyTaiKhoan" %>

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
                <h1 class="text-3xl font-bold text-gray-900 tracking-tight">Quản lý Tài khoản</h1>
                <p class="text-gray-500 text-sm mt-1">Quản lý thông tin khách hàng và phân quyền hệ thống.</p>
            </div>
        </div>

        <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 mb-6">
             <div class="grid grid-cols-1 md:grid-cols-3 lg:grid-cols-4 gap-4">
                
                <div class="lg:col-span-2">
                    <label class="block text-xs font-semibold text-gray-500 mb-1">Tìm kiếm</label>
                    <div class="relative">
                        <span class="material-symbols-outlined absolute left-3 top-2.5 text-gray-400">search</span>
                        <asp:TextBox ID="txtSearch" runat="server" CssClass="w-full pl-10 pr-4 py-2.5 bg-gray-50 border border-gray-300 rounded-lg focus:ring-2 focus:ring-emerald-500 outline-none transition text-sm" placeholder="Nhập tên, email hoặc số điện thoại..."></asp:TextBox>
                    </div>
                </div>

                <div>
                    <label class="block text-xs font-semibold text-gray-500 mb-1">Vai trò (vt_id)</label>
                    <asp:DropDownList ID="ddlRole" runat="server" CssClass="w-full px-4 py-2.5 bg-gray-50 border border-gray-300 rounded-lg focus:ring-2 focus:ring-emerald-500 outline-none transition text-sm cursor-pointer">
                        <asp:ListItem Value="">-- Tất cả --</asp:ListItem>
                        <asp:ListItem Value="2">Quản trị viên (Admin)</asp:ListItem>
                        <asp:ListItem Value="1">Khách hàng</asp:ListItem>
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
                            <th class="w-12 px-6 py-4 text-center">ID</th>
                            <th class="px-6 py-4 font-bold text-gray-700 uppercase tracking-wider">Họ và Tên</th>
                            <th class="px-6 py-4 font-bold text-gray-700 uppercase tracking-wider">Liên hệ</th>
                            <th class="px-6 py-4 font-bold text-gray-700 uppercase tracking-wider">Địa chỉ</th>
                            <th class="px-6 py-4 font-bold text-gray-700 uppercase tracking-wider text-center">Vai trò</th>
                            <th class="px-6 py-4 font-bold text-gray-700 uppercase tracking-wider text-right">Hành động</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-gray-200">
                        <asp:Repeater ID="rptTaiKhoan" runat="server" OnItemCommand="rptTaiKhoan_ItemCommand">
                            <ItemTemplate>
                                <tr class="hover:bg-gray-50 transition-colors">
                                    <td class="px-6 py-4 text-center font-bold text-gray-500"><%# Eval("user_id") %></td>
                                    
                                    <td class="px-6 py-4">
                                        <div class="flex items-center gap-3">
                                            <img src='<%# string.IsNullOrEmpty(Eval("AnhDaiDien").ToString()) ? "https://api.dicebear.com/7.x/avataaars/svg?seed=" + Eval("HoVaTen") : Eval("AnhDaiDien") %>' 
                                                 class="w-10 h-10 rounded-full border border-gray-200 object-cover bg-gray-50" />
                                            <div>
                                                <div class="font-bold text-gray-900"><%# Eval("HoVaTen") %></div>
                                                <div class="text-xs text-gray-400">Đăng ký: <%# Eval("NgayTao", "{0:dd/MM/yyyy}") %></div>
                                            </div>
                                        </div>
                                    </td>

                                    <td class="px-6 py-4">
                                        <div class="flex flex-col">
                                            <span class="text-gray-900 font-medium"><%# Eval("Email") %></span>
                                            <span class="text-xs text-gray-500"><%# Eval("SoDienThoai") %></span>
                                        </div>
                                    </td>

                                    <td class="px-6 py-4 text-gray-500 max-w-xs truncate" title='<%# Eval("DiaChi") %>'>
                                        <%# Eval("DiaChi") %>
                                    </td>

                                    <td class="px-6 py-4 text-center">
                                        <%# GetRoleHtml(Eval("vt_id")) %>
                                    </td>
                                    
                                    <td class="px-6 py-4 text-right">
                                        <div class="flex items-center justify-end gap-2">
                                            <asp:LinkButton ID="btnEdit" runat="server" 
                                                CommandName="EditUser" 
                                                CommandArgument='<%# Eval("user_id") %>' 
                                                CssClass="p-2 text-blue-600 hover:bg-blue-50 rounded-lg transition" ToolTip="Chỉnh sửa">
                                                <span class="material-symbols-outlined text-[20px]">edit_square</span>
                                            </asp:LinkButton>
                                            
                                            <asp:LinkButton ID="btnDelete" runat="server" 
                                                CommandName="DeleteUser"
                                                CommandArgument='<%# Eval("user_id") %>' 
                                                OnClientClick="return confirm('CẢNH BÁO: Bạn có chắc muốn xóa tài khoản này? Hành động này không thể hoàn tác.');"
                                                CssClass="p-2 text-red-600 hover:bg-red-50 rounded-lg transition" ToolTip="Xóa vĩnh viễn">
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
            
            <asp:Panel ID="pnlNoData" runat="server" Visible="false" CssClass="p-10 text-center flex flex-col items-center justify-center">
                <span class="material-symbols-outlined text-6xl text-gray-300 mb-3">person_search</span>
                <p class="text-gray-500">Không tìm thấy tài khoản nào phù hợp.</p>
            </asp:Panel>
        </div>

        <asp:Panel ID="pnlUpdateModal" runat="server" Visible="false" CssClass="fixed inset-0 z-50 flex items-center justify-center modal-overlay">
            <div class="bg-white rounded-xl shadow-2xl w-full max-w-lg mx-4 overflow-hidden transform transition-all">
                <div class="px-6 py-4 border-b border-gray-100 flex justify-between items-center bg-gray-50">
                    <h3 class="text-lg font-bold text-gray-800">Cập nhật thông tin</h3>
                    <asp:LinkButton ID="btnCloseModal" runat="server" OnClick="btnCloseModal_Click" CssClass="text-gray-400 hover:text-gray-600">
                        <span class="material-symbols-outlined">close</span>
                    </asp:LinkButton>
                </div>
                
                <div class="p-6 space-y-4">
                    <asp:HiddenField ID="hfCurrentUserId" runat="server" />
                    
                    <div class="flex justify-center mb-4">
                        <asp:Image ID="imgModalAvatar" runat="server" CssClass="w-20 h-20 rounded-full border-2 border-emerald-500 object-cover" />
                    </div>

                    <div class="grid grid-cols-2 gap-4">
                        <div class="col-span-2">
                            <label class="block text-xs font-bold text-gray-700 uppercase mb-1">Họ và tên</label>
                            <asp:TextBox ID="txtModalName" runat="server" CssClass="w-full px-4 py-2 bg-white border border-gray-300 rounded-lg focus:ring-2 focus:ring-emerald-500 outline-none"></asp:TextBox>
                        </div>

                        <div>
                            <label class="block text-xs font-bold text-gray-700 uppercase mb-1">Email</label>
                            <asp:TextBox ID="txtModalEmail" runat="server" Enabled="false" CssClass="w-full px-4 py-2 bg-gray-100 border border-gray-300 rounded-lg text-gray-500 cursor-not-allowed"></asp:TextBox>
                        </div>

                        <div>
                            <label class="block text-xs font-bold text-gray-700 uppercase mb-1">Số điện thoại</label>
                            <asp:TextBox ID="txtModalPhone" runat="server" CssClass="w-full px-4 py-2 bg-white border border-gray-300 rounded-lg focus:ring-2 focus:ring-emerald-500 outline-none"></asp:TextBox>
                        </div>

                        <div class="col-span-2">
                            <label class="block text-xs font-bold text-gray-700 uppercase mb-1">Địa chỉ</label>
                            <asp:TextBox ID="txtModalAddress" runat="server" TextMode="MultiLine" Rows="2" CssClass="w-full px-4 py-2 bg-white border border-gray-300 rounded-lg focus:ring-2 focus:ring-emerald-500 outline-none"></asp:TextBox>
                        </div>

                        <div class="col-span-2">
                            <label class="block text-xs font-bold text-gray-700 uppercase mb-1">Vai trò (Phân quyền)</label>
                            <asp:DropDownList ID="ddlModalRole" runat="server" CssClass="w-full px-4 py-2 bg-white border border-gray-300 rounded-lg focus:ring-2 focus:ring-emerald-500 outline-none cursor-pointer">
                                <asp:ListItem Value="1">Khách hàng</asp:ListItem>
                                <asp:ListItem Value="2">Quản trị viên (Admin)</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>
                </div>

                <div class="px-6 py-4 bg-gray-50 flex justify-end gap-3">
                    <asp:Button ID="btnCancelUpdate" runat="server" Text="Hủy bỏ" OnClick="btnCloseModal_Click" 
                        CssClass="px-4 py-2 bg-white border border-gray-300 text-gray-700 font-medium rounded-lg hover:bg-gray-50 cursor-pointer transition" />
                    <asp:Button ID="btnSaveUser" runat="server" Text="Lưu thay đổi" OnClick="btnSaveUser_Click" 
                        CssClass="px-4 py-2 bg-emerald-600 text-white font-bold rounded-lg hover:bg-emerald-700 shadow-sm cursor-pointer transition" />
                </div>
            </div>
        </asp:Panel>

    </div>
</asp:Content>