<%@ Page Title="Quản lý Bài Viết" Language="C#" MasterPageFile="~/View/admin/Admin.Master" AutoEventWireup="true" CodeBehind="QuanLyBaiViet.aspx.cs" Inherits="MonaFruit.View.admin.QuanLyBaiViet" ValidateRequest="false" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Work+Sans:wght@400;500;600;700;900&amp;display=swap" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" rel="stylesheet"/>
    
    <script src="https://cdn.ckeditor.com/4.25.1/standard/ckeditor.js"></script>

    <style>
        .material-symbols-outlined { font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24; }
        .cke_chrome { border-color: #e5e7eb !important; border-radius: 0.5rem !important; overflow: hidden; }
        
        /* Ẩn ảnh bị lỗi và hiện ảnh backup */
        img.article-thumb { min-width: 64px; min-height: 64px; background-color: #f3f4f6; }
        img.article-thumb[src=""], img.article-thumb:not([src]) { opacity: 0; }
    </style>

    <script type="text/javascript">
        function showPreview(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();
                reader.onload = function (e) {
                    var img = document.getElementById('<%= imgPreview.ClientID %>');
                    img.src = e.target.result;
                    img.classList.remove('hidden');
                };
                reader.readAsDataURL(input.files[0]);
            }
        }
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="layout-content-container mx-auto flex max-w-7xl flex-col flex-1 p-4 sm:p-8 bg-gray-50 min-h-screen">
        
        <header class="flex flex-wrap justify-between items-center gap-4 mb-8">
            <div>
                <h1 class="text-gray-900 text-3xl font-bold leading-tight tracking-tight">Quản lý Bài viết</h1>
                <p class="text-gray-500 text-sm mt-1">Quản lý tin tức, blog và sự kiện.</p>
            </div>
            
            <asp:Button ID="btnAddNew" runat="server" Text="+ Thêm bài viết mới" OnClick="btnAddNew_Click" 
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
                            placeholder="Tìm kiếm tiêu đề bài viết..."></asp:TextBox>
                    </div>
                </div>
            </div>

            <asp:Panel ID="pnlList" runat="server" CssClass="bg-white rounded-xl shadow-sm border border-gray-200 overflow-hidden">
                <div class="overflow-x-auto">
                    <table class="w-full text-sm text-left text-gray-600">
                        <thead class="text-xs text-gray-700 uppercase bg-gray-100">
                            <tr>
                                <th class="px-6 py-4 w-24">Hình ảnh</th>
                                <th class="px-6 py-4">Thông tin bài viết</th>
                                <th class="px-6 py-4 w-32 text-center">Lượt xem</th>
                                <th class="px-6 py-4 w-32 text-center">Ngày đăng</th>
                                <th class="px-6 py-4 w-24 text-right">Tác vụ</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-gray-200">
                            <asp:Repeater ID="rptArticles" runat="server" OnItemCommand="rptArticles_ItemCommand">
                                <ItemTemplate>
                                    <tr class="bg-white hover:bg-gray-50 transition-colors">
                                        <td class="px-6 py-4">
                                            <img src='<%# string.IsNullOrEmpty(Convert.ToString(Eval("HinhAnh"))) ? "/images/no-image.png" : Eval("HinhAnh") %>' 
                                                 onerror="this.src='https://placehold.co/64x64?text=No+Image'"
                                                 alt="img" class="article-thumb w-16 h-16 object-cover rounded-lg shadow-sm border border-gray-200" />
                                        </td>
                                        <td class="px-6 py-4">
                                            <div class="font-bold text-gray-900 text-base mb-1 line-clamp-1"><%# Eval("TieuDe") %></div>
                                            <div class="text-xs text-gray-500 line-clamp-2"><%# Eval("MoTaNgan") %></div>
                                        </td>
                                        <td class="px-6 py-4 text-center">
                                            <span class="bg-blue-100 text-blue-800 text-xs font-medium px-2.5 py-0.5 rounded border border-blue-200">
                                                <%# Eval("LuotXem") %>
                                            </span>
                                        </td>
                                        <td class="px-6 py-4 text-center text-gray-500">
                                            <%# Eval("NgayDang", "{0:dd/MM/yyyy}") %>
                                        </td>
                                        <td class="px-6 py-4 text-right">
                                            <div class="flex justify-end gap-2">
                                                <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditItem" CommandArgument='<%# Eval("bv_id") %>' 
                                                    CausesValidation="false" CssClass="p-2 rounded-lg text-blue-600 hover:bg-blue-50 transition-colors" ToolTip="Chỉnh sửa">
                                                    <span class="material-symbols-outlined text-[20px]">edit_square</span>
                                                </asp:LinkButton>
                                                <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteItem" CommandArgument='<%# Eval("bv_id") %>' 
                                                    OnClientClick="return confirm('Cảnh báo: Bạn có chắc chắn muốn xóa bài viết này không?');" 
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

                <asp:Label ID="lblNoData" runat="server" Visible="false" CssClass="flex flex-col items-center justify-center p-12 text-center">
                    <span class="material-symbols-outlined text-6xl text-gray-300 mb-3">article</span>
                    <span class="text-gray-500 text-lg">Không tìm thấy bài viết nào.</span>
                </asp:Label>

                <asp:Panel ID="pnlPaging" runat="server" CssClass="flex flex-col md:flex-row justify-between items-center p-4 border-t border-gray-200 bg-gray-50">
                    <div class="text-sm text-gray-500 mb-4 md:mb-0">
                        Hiển thị <b><asp:Literal ID="litStart" runat="server"></asp:Literal></b> - 
                        <b><asp:Literal ID="litEnd" runat="server"></asp:Literal></b> trong 
                        <b><asp:Literal ID="litTotal" runat="server"></asp:Literal></b> kết quả
                    </div>
                    <div class="inline-flex shadow-sm rounded-md isolate bg-white">
                        <asp:LinkButton ID="btnPrev" runat="server" OnClick="btnPrev_Click" 
                            CssClass="relative inline-flex items-center px-4 py-2 text-sm font-medium text-gray-900 bg-white border border-gray-300 rounded-l-lg hover:bg-gray-50">
                            <span class="material-symbols-outlined text-sm mr-1">chevron_left</span> Trước
                        </asp:LinkButton>
                        <asp:Repeater ID="rptPager" runat="server" OnItemCommand="rptPager_ItemCommand">
                            <ItemTemplate>
                                <asp:LinkButton ID="btnPage" runat="server" CommandName="Page" CommandArgument='<%# Container.DataItem %>'
                                    Text='<%# Container.DataItem %>'
                                    CssClass='<%# Convert.ToInt32(Container.DataItem) == CurrentPage ? 
                                        "relative z-10 inline-flex items-center px-4 py-2 text-sm font-semibold text-white bg-emerald-600 border border-emerald-600" : 
                                        "relative inline-flex items-center px-4 py-2 text-sm font-semibold text-gray-900 bg-white border border-gray-300 hover:bg-gray-50" %>'>
                                </asp:LinkButton>
                            </ItemTemplate>
                        </asp:Repeater>
                        <asp:LinkButton ID="btnNext" runat="server" OnClick="btnNext_Click" 
                            CssClass="relative inline-flex items-center px-4 py-2 text-sm font-medium text-gray-900 bg-white border border-gray-300 rounded-r-lg hover:bg-gray-50">
                            Sau <span class="material-symbols-outlined text-sm ml-1">chevron_right</span>
                        </asp:LinkButton>
                    </div>
                </asp:Panel>
            </asp:Panel>
        </div>

        <div id="viewForm" runat="server" visible="false">
            <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
                
                <div class="lg:col-span-2 space-y-6">
                    <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6">
                        <h2 class="text-xl font-bold mb-6 text-gray-800 flex items-center gap-2 pb-4 border-b">
                            <span class="material-symbols-outlined text-emerald-600">edit_note</span>
                            <asp:Literal ID="litFormTitle" runat="server"></asp:Literal>
                        </h2>

                        <div class="space-y-4">
                            <div>
                                <label class="block mb-2 text-sm font-medium text-gray-900">Tiêu đề bài viết <span class="text-red-500">*</span></label>
                                <asp:TextBox ID="txtTitle" runat="server" CssClass="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-emerald-500 focus:border-emerald-500 block w-full p-2.5" placeholder="Nhập tiêu đề..."></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvTitle" runat="server" ControlToValidate="txtTitle" ErrorMessage="Vui lòng nhập tiêu đề" CssClass="text-xs text-red-500 mt-1" Display="Dynamic"></asp:RequiredFieldValidator>
                            </div>

                            <div>
                                <label class="block mb-2 text-sm font-medium text-gray-900">Mô tả ngắn</label>
                                <asp:TextBox ID="txtSummary" runat="server" TextMode="MultiLine" Rows="3" CssClass="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg focus:ring-emerald-500 focus:border-emerald-500 block w-full p-2.5"></asp:TextBox>
                            </div>

                            <div>
                                <label class="block mb-2 text-sm font-medium text-gray-900">Nội dung chi tiết</label>
                                <asp:TextBox ID="txtContent" runat="server" TextMode="MultiLine" CssClass="block w-full"></asp:TextBox>
                                <script>CKEDITOR.replace('<%= txtContent.ClientID %>');</script>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="lg:col-span-1 space-y-6">
                    <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6">
                        <h3 class="font-bold text-gray-800 mb-4 text-sm uppercase tracking-wide">Hình đại diện</h3>
                        <div class="flex flex-col items-center justify-center w-full">
                            <label for='<%= fileImage.ClientID %>' class="flex flex-col items-center justify-center w-full h-48 border-2 border-gray-300 border-dashed rounded-lg cursor-pointer bg-gray-50 hover:bg-gray-100 transition-colors relative overflow-hidden">
                                <asp:Image ID="imgPreview" runat="server" CssClass="absolute inset-0 w-full h-full object-cover hidden" />
                                <div class="flex flex-col items-center justify-center pt-5 pb-6 z-10 bg-white/50 w-full h-full hover:bg-white/30 transition-all">
                                    <span class="material-symbols-outlined text-gray-400 text-3xl mb-2">cloud_upload</span>
                                    <p class="mb-2 text-sm text-gray-500">Tải ảnh lên</p>
                                </div>
                                <asp:FileUpload ID="fileImage" runat="server" CssClass="hidden" onchange="showPreview(this)" />
                            </label>
                            <asp:HiddenField ID="hdfCurrentImage" runat="server" />
                        </div>
                    </div>

                    <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6">
                        <h3 class="font-bold text-gray-800 mb-4 text-sm uppercase tracking-wide">Tác vụ</h3>
                        <div class="flex flex-col gap-3">
                            <asp:Button ID="btnSave" runat="server" Text="Lưu bài viết" OnClick="btnSave_Click" 
                                CssClass="w-full text-white bg-emerald-600 hover:bg-emerald-700 font-bold rounded-lg text-sm px-5 py-3 cursor-pointer shadow transition-colors" />
                            <asp:Button ID="btnCancel" runat="server" Text="Quay lại danh sách" OnClick="btnCancel_Click" 
                                CssClass="w-full text-gray-900 bg-white border border-gray-300 hover:bg-gray-100 font-medium rounded-lg text-sm px-5 py-3 cursor-pointer transition-colors" />
                        </div>
                    </div>
                </div>
            </div>
        </div>

    </div>
</asp:Content>