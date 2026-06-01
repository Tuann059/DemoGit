<%@ Page Title="Quản lý Danh mục" Language="C#" MasterPageFile="~/View/admin/Admin.Master" AutoEventWireup="true" CodeBehind="QuanLyDanhMucSP.aspx.cs" Inherits="MonaFruit.View.admin.QuanLyDanhMucSP" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Work+Sans:wght@400;500;600;700;900&amp;display=swap" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" rel="stylesheet"/>
    <style>
        .material-symbols-outlined { font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24; }
    </style>
    
    <script>
        function openModal() {
            const modal = document.getElementById('categoryModal');
            modal.classList.remove('hidden');
            // Thêm animation nhẹ
            setTimeout(() => {
                modal.firstElementChild.nextElementSibling.classList.remove('scale-95', 'opacity-0');
                modal.firstElementChild.nextElementSibling.classList.add('scale-100', 'opacity-100');
            }, 10);
        }

        function closeModal() {
            const modal = document.getElementById('categoryModal');
            // Animation đóng
            modal.firstElementChild.nextElementSibling.classList.remove('scale-100', 'opacity-100');
            modal.firstElementChild.nextElementSibling.classList.add('scale-95', 'opacity-0');
            setTimeout(() => {
                modal.classList.add('hidden');
            }, 200);
        }
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="layout-content-container mx-auto flex max-w-7xl flex-col flex-1 p-4 sm:p-8 bg-gray-50 min-h-screen">
        
        <div class="flex flex-wrap items-center justify-between gap-4 mb-8">
            <div>
                <h1 class="text-3xl font-bold text-gray-900 tracking-tight">Quản lý Danh mục</h1>
                <p class="text-gray-500 text-sm mt-1">Phân loại sản phẩm của cửa hàng.</p>
            </div>
            
            <asp:LinkButton ID="btnAddNew" runat="server" OnClick="btnAddNew_Click" 
                CssClass="flex items-center justify-center gap-2 px-5 py-2.5 bg-emerald-600 hover:bg-emerald-700 text-white font-bold rounded-lg shadow-lg shadow-emerald-500/30 transition transform hover:-translate-y-0.5 cursor-pointer">
                <span class="material-symbols-outlined text-[20px]">add</span>
                Thêm danh mục
            </asp:LinkButton>
        </div>

        <div class="flex flex-col md:flex-row gap-4 mb-6">
            <div class="relative flex-1">
                <span class="material-symbols-outlined absolute left-3 top-2.5 text-gray-400">search</span>
                <asp:TextBox ID="txtSearch" runat="server" 
                    CssClass="w-full pl-10 pr-4 py-2.5 bg-white border border-gray-300 rounded-lg focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 transition outline-none text-gray-900" 
                    placeholder="Tìm kiếm danh mục..."></asp:TextBox>
                <asp:Button ID="btnSearch" runat="server" OnClick="btnSearch_Click" style="display:none;" />
            </div>

            <div class="flex items-center gap-2 overflow-x-auto">
                <asp:LinkButton ID="btnSortName" runat="server" OnClick="btnSortName_Click" 
                    CssClass="px-4 py-2 rounded-lg bg-white border border-gray-300 text-gray-700 font-medium text-sm hover:bg-gray-50 hover:text-emerald-600 flex items-center gap-1 whitespace-nowrap transition">
                    Tên A-Z <span class="material-symbols-outlined text-[18px]">sort_by_alpha</span>
                </asp:LinkButton>
                <asp:LinkButton ID="btnSortCount" runat="server" OnClick="btnSortCount_Click" 
                    CssClass="px-4 py-2 rounded-lg bg-white border border-gray-300 text-gray-700 font-medium text-sm hover:bg-gray-50 hover:text-emerald-600 flex items-center gap-1 whitespace-nowrap transition">
                    Số lượng SP <span class="material-symbols-outlined text-[18px]">leaderboard</span>
                </asp:LinkButton>
            </div>
        </div>

        <div class="bg-white rounded-xl shadow-sm border border-gray-200 overflow-hidden">
            <div class="overflow-x-auto">
                <table class="w-full text-left text-sm text-gray-600">
                    <thead class="bg-gray-100 border-b border-gray-200">
                        <tr>
                            <th class="px-6 py-4 font-bold text-gray-700 uppercase tracking-wider">Tên danh mục</th>
                            <th class="px-6 py-4 font-bold text-gray-700 uppercase tracking-wider">Mô tả</th>
                            <th class="px-6 py-4 font-bold text-gray-700 uppercase tracking-wider text-center w-40">Số lượng SP</th>
                            <th class="px-6 py-4 font-bold text-gray-700 uppercase tracking-wider text-right w-32">Hành động</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-gray-200">
                        <asp:Repeater ID="rptDanhMuc" runat="server" OnItemCommand="rptDanhMuc_ItemCommand">
                            <ItemTemplate>
                                <tr class="hover:bg-gray-50 transition group">
                                    <td class="px-6 py-4">
                                        <p class="font-bold text-gray-900 text-base"><%# Eval("TieuDe") %></p>
                                    </td>
                                    <td class="px-6 py-4">
                                        <p class="text-gray-500 line-clamp-1"><%# Eval("MoTa") %></p>
                                    </td>
                                    <td class="px-6 py-4 text-center">
                                        <span class="inline-flex items-center justify-center px-2.5 py-0.5 rounded-full bg-emerald-100 text-emerald-800 text-xs font-bold border border-emerald-200">
                                            <%# Eval("SoLuong") %> sản phẩm
                                        </span>
                                    </td>
                                    <td class="px-6 py-4 text-right">
                                        <div class="flex items-center justify-end gap-2">
                                            <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditCat" CommandArgument='<%# Eval("dm_id") %>' 
                                                CssClass="p-2 text-blue-600 hover:bg-blue-50 rounded-lg transition" ToolTip="Sửa">
                                                <span class="material-symbols-outlined text-[20px]">edit_square</span>
                                            </asp:LinkButton>
                                            <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteCat" CommandArgument='<%# Eval("dm_id") %>' 
                                                OnClientClick="return confirm('Cảnh báo: Xóa danh mục sẽ ảnh hưởng đến các sản phẩm bên trong.\nBạn có chắc chắn muốn xóa?');" 
                                                CssClass="p-2 text-red-600 hover:bg-red-50 rounded-lg transition" ToolTip="Xóa">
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
                <span class="material-symbols-outlined text-6xl text-gray-300 mb-3">category</span>
                <p class="text-gray-500">Chưa có danh mục nào.</p>
            </asp:Panel>
        </div>

    </div>

    <div id="categoryModal" class="fixed inset-0 z-50 hidden" role="dialog" aria-modal="true">
        <div class="absolute inset-0 bg-gray-900/50 backdrop-blur-sm transition-opacity" onclick="closeModal()"></div>
        
        <div class="absolute top-1/2 left-1/2 transform -translate-x-1/2 -translate-y-1/2 w-full max-w-md bg-white rounded-2xl shadow-2xl p-6 transition-all duration-200 scale-95 opacity-0">
            
            <div class="flex justify-between items-center mb-6 border-b border-gray-100 pb-4">
                <h2 class="text-xl font-bold text-gray-900 flex items-center gap-2">
                    <span class="material-symbols-outlined text-emerald-600">category</span>
                    <asp:Literal ID="litModalTitle" runat="server">Thêm danh mục</asp:Literal>
                </h2>
                <button type="button" onclick="closeModal()" class="text-gray-400 hover:text-gray-600 hover:bg-gray-100 rounded-full p-1 transition">
                    <span class="material-symbols-outlined">close</span>
                </button>
            </div>

            <div class="space-y-5">
                <asp:HiddenField ID="hfCatId" runat="server" />
                
                <div>
                    <label class="block text-sm font-semibold text-gray-700 mb-1.5">Tên danh mục <span class="text-red-500">*</span></label>
                    <asp:TextBox ID="txtTenDM" runat="server" CssClass="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 outline-none transition text-gray-900 placeholder-gray-400" placeholder="VD: Trái cây nhập khẩu"></asp:TextBox>
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtTenDM" ErrorMessage="Vui lòng nhập tên danh mục" CssClass="text-red-500 text-xs mt-1 block" ValidationGroup="CatGroup" Display="Dynamic" />
                </div>
                
                <div>
                    <label class="block text-sm font-semibold text-gray-700 mb-1.5">Mô tả</label>
                    <asp:TextBox ID="txtMoTaDM" runat="server" TextMode="MultiLine" Rows="3" CssClass="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 outline-none transition text-gray-900 placeholder-gray-400" placeholder="Mô tả ngắn về danh mục này..."></asp:TextBox>
                </div>
            </div>

            <div class="mt-8 flex justify-end gap-3 pt-4 border-t border-gray-100">
                <button type="button" onclick="closeModal()" class="px-5 py-2.5 rounded-lg text-gray-700 bg-white border border-gray-300 hover:bg-gray-50 font-medium cursor-pointer transition">
                    Hủy bỏ
                </button>
                <asp:Button ID="btnSave" runat="server" Text="Lưu lại" OnClick="btnSave_Click" ValidationGroup="CatGroup" 
                    CssClass="px-5 py-2.5 rounded-lg text-white bg-emerald-600 hover:bg-emerald-700 font-bold shadow-md cursor-pointer border-none transition" />
            </div>
        </div>
    </div>

</asp:Content>