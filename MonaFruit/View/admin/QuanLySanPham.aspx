<%@ Page Title="Quản lý Sản phẩm" Language="C#" MasterPageFile="~/View/admin/Admin.Master" AutoEventWireup="true" CodeBehind="QuanLySanPham.aspx.cs" Inherits="MonaFruit.View.admin.QuanLySanPham" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Work+Sans:wght@400;500;600;700;800;900&display=swap" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" rel="stylesheet"/>
    <style>
        .material-symbols-outlined { font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24 }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="layout-content-container mx-auto flex max-w-7xl flex-col flex-1 p-4 sm:p-8 bg-gray-50 min-h-screen">
        
        <header class="flex flex-wrap items-center justify-between gap-4 mb-8">
            <div>
                <h1 class="text-3xl font-bold text-gray-900 tracking-tight">Quản lý Sản phẩm</h1>
                <p class="text-gray-500 text-sm mt-1">Danh sách tất cả sản phẩm trong cửa hàng.</p>
            </div>
        </header>

        <asp:Literal ID="litThongBao" runat="server"></asp:Literal>

        <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-4 mb-6">
            <div class="flex flex-col md:flex-row justify-between items-center gap-4">
                
                <div class="w-full md:max-w-md relative">
                    <span class="material-symbols-outlined absolute left-3 top-2.5 text-gray-400">search</span>
                    <asp:TextBox ID="txtSearch" runat="server" AutoPostBack="true" OnTextChanged="txtSearch_TextChanged"
                        CssClass="w-full pl-10 pr-4 py-2.5 bg-gray-50 border border-gray-300 rounded-lg focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 outline-none transition text-gray-900" 
                        placeholder="Tìm kiếm tên sản phẩm..."></asp:TextBox>
                </div>
                
                <asp:LinkButton ID="btnMoModalThem" runat="server" OnClick="btnMoModalThem_Click"
                    CssClass="flex items-center justify-center gap-2 px-5 py-2.5 bg-emerald-600 hover:bg-emerald-700 text-white font-bold rounded-lg shadow-lg shadow-emerald-500/30 transition transform hover:-translate-y-0.5 cursor-pointer no-underline w-full md:w-auto">
                    <span class="material-symbols-outlined text-[20px]">add</span>
                    Thêm sản phẩm mới
                </asp:LinkButton>
            </div>
        </div>

        <div class="bg-white rounded-xl overflow-hidden shadow-sm border border-gray-200">
            <div class="overflow-x-auto">
                <table class="w-full text-sm text-left text-gray-600">
                    <thead class="text-xs text-gray-700 uppercase bg-gray-100 border-b border-gray-200">
                        <tr>
                            <th class="px-6 py-4">Sản phẩm</th>
                            <th class="px-6 py-4">Danh mục</th>
                            <th class="px-6 py-4">Giá bán</th>
                            <th class="px-6 py-4">Tồn kho</th>
                            <th class="px-6 py-4 text-right">Hành động</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-gray-200">
                        <asp:Repeater ID="rptProducts" runat="server" OnItemCommand="rptProducts_ItemCommand">
                            <ItemTemplate>
                                <tr class="bg-white hover:bg-gray-50 transition-colors">
                                    <td class="px-6 py-4">
                                        <div class="flex items-center gap-3">
                                            <img class="w-12 h-12 rounded-lg object-cover border border-gray-200" 
                                                 alt='<%# Eval("TieuDe") %>' 
                                                 src='<%# string.IsNullOrEmpty(Eval("HinhAnh").ToString()) ? "/images/no-image.png" : Eval("HinhAnh") %>'
                                                 onerror="this.src='https://placehold.co/50x50?text=No+Img'" />
                                            <div class="font-bold text-gray-900"><%# Eval("TieuDe") %></div>
                                        </div>
                                    </td>
                                    <td class="px-6 py-4 text-gray-500"><%# Eval("TenDanhMuc") %></td>
                                    <td class="px-6 py-4 font-bold text-emerald-600"><%# Eval("Gia", "{0:N0}₫") %></td>
                                    <td class="px-6 py-4">
                                        <span class='<%# Convert.ToInt32(Eval("SoLuong")) == 0 ? "text-red-500 font-bold bg-red-50 px-2 py-1 rounded" : "text-gray-900" %>'>
                                            <%# Convert.ToInt32(Eval("SoLuong")) == 0 ? "Hết hàng" : Eval("SoLuong") %>
                                        </span>
                                    </td>
                                    <td class="px-6 py-4 text-right">
                                        <div class="flex items-center justify-end gap-2">
                                            <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" CommandArgument='<%# Eval("sp_id") %>'
                                                CssClass="p-2 text-blue-600 hover:bg-blue-50 rounded-lg transition" ToolTip="Chỉnh sửa">
                                                <span class="material-symbols-outlined text-[20px]">edit_square</span>
                                            </asp:LinkButton>

                                            <asp:LinkButton ID="btnDelete" runat="server" CommandName="Delete" CommandArgument='<%# Eval("sp_id") %>'
                                                OnClientClick="return confirm('Cảnh báo: Bạn có chắc chắn muốn xóa sản phẩm này?');"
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

            <asp:Panel ID="pnlPhanTrang" runat="server" CssClass="flex flex-col md:flex-row items-center justify-between p-4 border-t border-gray-200 bg-gray-50 gap-4">
                <span class="text-sm font-normal text-gray-500">
                    Hiển thị <span class="font-bold text-gray-900"><asp:Literal ID="litStart" runat="server"></asp:Literal>-<asp:Literal ID="litEnd" runat="server"></asp:Literal></span> 
                    trong số <span class="font-bold text-gray-900"><asp:Literal ID="litTotal" runat="server"></asp:Literal></span>
                </span>
                <div class="inline-flex shadow-sm rounded-md isolate bg-white">
                    <asp:LinkButton ID="btnPrev" runat="server" OnClick="btnPrev_Click" CssClass="flex items-center justify-center px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-l-lg hover:bg-gray-50">Trước</asp:LinkButton>
                    <asp:Repeater ID="rptPager" runat="server" OnItemCommand="rptPager_ItemCommand">
                        <ItemTemplate>
                            <asp:LinkButton ID="lnkPage" runat="server" CommandName="Page" CommandArgument='<%# Container.DataItem %>'
                                CssClass='<%# Convert.ToInt32(Container.DataItem) == CurrentPage ? 
                                    "flex items-center justify-center px-4 py-2 text-sm font-bold text-white bg-emerald-600 border border-emerald-600" : 
                                    "flex items-center justify-center px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 hover:bg-gray-50" %>'>
                                <%# Container.DataItem %>
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:Repeater>
                    <asp:LinkButton ID="btnNext" runat="server" OnClick="btnNext_Click" CssClass="flex items-center justify-center px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-r-lg hover:bg-gray-50">Sau</asp:LinkButton>
                </div>
            </asp:Panel>
        </div>

        <asp:Panel ID="pnlModal" runat="server" Visible="false">
            <div class="fixed inset-0 z-50 flex items-center justify-center bg-gray-900/50 backdrop-blur-sm p-4 overflow-y-auto">
                <div class="bg-white rounded-2xl shadow-2xl w-full max-w-2xl max-h-[90vh] overflow-y-auto border border-gray-200">
                    
                    <div class="flex justify-between items-center p-6 border-b border-gray-100">
                        <h3 class="text-xl font-bold text-gray-900 flex items-center gap-2">
                            <span class="material-symbols-outlined text-emerald-600">inventory_2</span>
                            <asp:Literal ID="litModalTitle" runat="server">Thêm sản phẩm mới</asp:Literal>
                        </h3>
                        <asp:LinkButton ID="btnCloseModal" runat="server" OnClick="btnCloseModal_Click" CssClass="text-gray-400 hover:text-gray-600 hover:bg-gray-100 rounded-full p-1 transition">
                            <span class="material-symbols-outlined">close</span>
                        </asp:LinkButton>
                    </div>

                    <div class="p-6 space-y-5">
                        <asp:HiddenField ID="hdfId" runat="server" Value="0" /> 
                        
                        <div>
                            <label class="block mb-2 text-sm font-bold text-gray-700">Tên sản phẩm <span class="text-red-500">*</span></label>
                            <asp:TextBox ID="txtTenSP" runat="server" CssClass="w-full p-2.5 bg-white border border-gray-300 rounded-lg focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 outline-none transition"></asp:TextBox>
                        </div>

                        <div class="grid grid-cols-2 gap-5">
                            <div>
                                <label class="block mb-2 text-sm font-bold text-gray-700">Danh mục</label>
                                <asp:DropDownList ID="ddlDanhMuc" runat="server" CssClass="w-full p-2.5 bg-white border border-gray-300 rounded-lg focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 outline-none transition cursor-pointer"></asp:DropDownList>
                            </div>
                            <div>
                                <label class="block mb-2 text-sm font-bold text-gray-700">Giá bán</label>
                                <asp:TextBox ID="txtGia" runat="server" TextMode="Number" CssClass="w-full p-2.5 bg-white border border-gray-300 rounded-lg focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 outline-none transition"></asp:TextBox>
                            </div>
                        </div>

                        <div class="grid grid-cols-2 gap-5">
                            <div>
                                <label class="block mb-2 text-sm font-bold text-gray-700">Số lượng tồn kho</label>
                                <asp:TextBox ID="txtSoLuong" runat="server" TextMode="Number" CssClass="w-full p-2.5 bg-white border border-gray-300 rounded-lg focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 outline-none transition"></asp:TextBox>
                            </div>
                            <div>
                                <label class="block mb-2 text-sm font-bold text-gray-700">Hình ảnh</label>
                                <asp:FileUpload ID="fileHinhAnh" runat="server" CssClass="block w-full text-sm text-gray-500 border border-gray-300 rounded-lg cursor-pointer bg-gray-50 focus:outline-none" />
                                <asp:Image ID="imgPreview" runat="server" Visible="false" CssClass="mt-2 h-20 w-20 object-cover rounded-lg border border-gray-200 shadow-sm" />
                                <asp:HiddenField ID="hdfHinhAnhCu" runat="server" />
                            </div>
                        </div>

                        <div>
                            <label class="block mb-2 text-sm font-bold text-gray-700">Mô tả</label>
                            <asp:TextBox ID="txtMoTa" runat="server" TextMode="MultiLine" Rows="3" CssClass="w-full p-2.5 bg-white border border-gray-300 rounded-lg focus:ring-2 focus:ring-emerald-500 focus:border-emerald-500 outline-none transition"></asp:TextBox>
                        </div>
                    </div>

                    <div class="flex items-center justify-end gap-3 p-6 border-t border-gray-100 bg-gray-50 rounded-b-2xl">
                        <asp:Button ID="btnHuy" runat="server" Text="Hủy bỏ" OnClick="btnCloseModal_Click" 
                            CssClass="px-5 py-2.5 text-sm font-bold text-gray-700 bg-white border border-gray-300 rounded-lg hover:bg-gray-100 cursor-pointer shadow-sm transition" />
                        <asp:Button ID="btnLuu" runat="server" Text="Lưu sản phẩm" OnClick="btnLuu_Click" 
                            CssClass="px-5 py-2.5 text-sm font-bold text-white bg-emerald-600 rounded-lg hover:bg-emerald-700 cursor-pointer shadow-md transition" />
                    </div>
                </div>
            </div>
        </asp:Panel>

        <div id="toast-notification" class="fixed top-5 right-5 z-[100] flex items-center w-full max-w-xs p-4 text-gray-500 bg-white rounded-lg shadow-xl border border-gray-100 transition-all duration-300 ease-in-out opacity-0 translate-x-full pointer-events-none">
            <div id="toast-icon" class="inline-flex items-center justify-center flex-shrink-0 w-8 h-8 rounded-lg">
                <span class="material-symbols-outlined text-xl">check_circle</span>
            </div>
            <div class="ml-3 text-sm font-medium text-gray-800" id="toast-message">Thông báo thành công.</div>
            <button type="button" onclick="hideToast()" class="ml-auto -mx-1.5 -my-1.5 bg-white text-gray-400 hover:text-gray-900 rounded-lg p-1.5 hover:bg-gray-100 inline-flex h-8 w-8">
                <span class="material-symbols-outlined text-lg">close</span>
            </button>
        </div>

        <script>
            function showToast(message, isError = false) {
                const toast = document.getElementById('toast-notification');
                const msgEl = document.getElementById('toast-message');
                const iconEl = document.getElementById('toast-icon');

                msgEl.innerText = message;

                if (isError) {
                    iconEl.className = "inline-flex items-center justify-center flex-shrink-0 w-8 h-8 text-red-500 bg-red-100 rounded-lg";
                    iconEl.innerHTML = '<span class="material-symbols-outlined text-xl">error</span>';
                } else {
                    iconEl.className = "inline-flex items-center justify-center flex-shrink-0 w-8 h-8 text-green-500 bg-green-100 rounded-lg";
                    iconEl.innerHTML = '<span class="material-symbols-outlined text-xl">check_circle</span>';
                }

                toast.classList.remove('opacity-0', 'translate-x-full', 'pointer-events-none');

                setTimeout(() => {
                    hideToast();
                }, 3000);
            }

            function hideToast() {
                const toast = document.getElementById('toast-notification');
                toast.classList.add('opacity-0', 'translate-x-full', 'pointer-events-none');
            }
        </script>

    </div>
</asp:Content>