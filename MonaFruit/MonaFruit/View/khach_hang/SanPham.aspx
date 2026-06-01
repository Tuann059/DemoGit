<%@ Page Title="" Language="C#" MasterPageFile="~/View/khach_hang/Head.Master" AutoEventWireup="true" CodeBehind="SanPham.aspx.cs" Inherits="MonaFruit.View.khach_hang.SanPham" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* CSS chỉnh sửa cho CheckBoxList của ASP.NET để đẹp hơn */
        .filter-checkbox input { margin-right: 8px; accent-color: #81c408; width: 16px; height: 16px; }
        .filter-checkbox label { color: #4b5563; font-size: 14px; cursor: pointer; }
        .filter-checkbox td { padding: 5px 0; display: block; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="bg-gray-50 py-6 border-b border-gray-100">
        <div class="max-w-screen-xl mx-auto px-4">
            <h1 class="text-2xl font-bold text-gray-800">Cửa hàng</h1>
            <p class="text-sm text-gray-500 mt-1">Trang chủ / Sản phẩm</p>
        </div>
    </div>

    <div class="max-w-screen-xl mx-auto px-4 py-10">
        <div class="grid grid-cols-1 lg:grid-cols-4 gap-8">
            
            <div class="space-y-6">
                <asp:UpdatePanel ID="upFilters" runat="server" UpdateMode="Conditional">
                    <ContentTemplate>
                        
                        <div class="bg-white p-4 rounded-lg border border-gray-200 shadow-sm">
                            <h3 class="font-bold text-gray-800 mb-3 border-b pb-2">Danh mục</h3>
                            <div class="max-h-64 overflow-y-auto">
                                <asp:CheckBoxList ID="cblCategories" runat="server" 
                                    CssClass="w-full" 
                                    AutoPostBack="true" 
                                    OnSelectedIndexChanged="ApplyFilters">
                                </asp:CheckBoxList>
                            </div>
                        </div>

                        <div class="bg-white p-4 rounded-lg border border-gray-200 shadow-sm">
                            <h3 class="font-bold text-gray-800 mb-3 border-b pb-2">Khoảng giá</h3>
                            <div class="space-y-3">
                                <asp:TextBox ID="txtMinPrice" runat="server" CssClass="w-full px-3 py-2 border rounded text-sm" placeholder="Giá thấp nhất" TextMode="Number"></asp:TextBox>
                                <asp:TextBox ID="txtMaxPrice" runat="server" CssClass="w-full px-3 py-2 border rounded text-sm" placeholder="Giá cao nhất" TextMode="Number"></asp:TextBox>
                                
                                <div class="flex gap-2 pt-2">
                                    <asp:Button ID="btnFilter" runat="server" Text="Lọc" OnClick="ApplyFilters" CssClass="flex-1 bg-gray-800 text-white py-2 rounded text-sm font-bold hover:bg-primary transition cursor-pointer" />
                                    <asp:LinkButton ID="btnReset" runat="server" OnClick="ResetFilters" CssClass="flex-1 border border-gray-300 text-gray-600 py-2 rounded text-sm font-bold hover:bg-gray-100 transition text-center" style="text-decoration:none;">
                                        Xóa
                                    </asp:LinkButton>
                                </div>
                            </div>
                        </div>

                    </ContentTemplate>
                </asp:UpdatePanel>
            </div>

            <div class="lg:col-span-3">
                <asp:UpdatePanel ID="upProducts" runat="server" UpdateMode="Conditional">
                    <ContentTemplate>
                        
                        <div class="flex flex-col sm:flex-row justify-between items-center mb-6 bg-white p-3 rounded-lg border border-gray-100 shadow-sm">
                            <div class="text-sm text-gray-600 mb-2 sm:mb-0">
                                Tìm thấy <span class="font-bold text-primary"><asp:Label ID="lblResultCount" runat="server" Text="0"></asp:Label></span> sản phẩm
                            </div>
                            <div class="flex items-center gap-2">
                                <span class="text-sm text-gray-500">Sắp xếp:</span>
                                <asp:DropDownList ID="ddlSort" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlSort_SelectedIndexChanged"
                                    CssClass="border border-gray-300 rounded px-2 py-1 text-sm focus:outline-none focus:border-primary">
                                    <asp:ListItem Value="default">Mới nhất</asp:ListItem>
                                    <asp:ListItem Value="price-asc">Giá tăng dần</asp:ListItem>
                                    <asp:ListItem Value="price-desc">Giá giảm dần</asp:ListItem>
                                    <asp:ListItem Value="name-asc">Tên A-Z</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                        </div>

                        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-6">
                            <asp:Repeater ID="rptProducts" runat="server" OnItemCommand="rptProducts_ItemCommand">
                                <ItemTemplate>
                                    <div class="bg-white rounded-xl border border-gray-100 hover:shadow-lg transition overflow-hidden group flex flex-col h-full relative">
                                        
                                        <div class='<%# Convert.ToDecimal(Eval("GiamGia")) > 0 ? "absolute top-2 left-2 bg-red-500 text-white text-xs font-bold px-2 py-1 rounded z-10" : "hidden" %>'>
                                            -<%# (Convert.ToDecimal(Eval("GiamGia")) * 100).ToString("0") %>%
                                        </div>

                                        <div class="relative h-56 overflow-hidden bg-gray-50">
                                            <a href='ChiTietSanPham.aspx?id=<%# Eval("sp_id") %>'>
                                                <img src='<%# Eval("HinhAnh") %>' alt='<%# Eval("TieuDe") %>' class="w-full h-full object-cover group-hover:scale-105 transition duration-500" />
                                            </a>
                                            <div class="absolute bottom-0 left-0 right-0 p-3 translate-y-full group-hover:translate-y-0 transition duration-300 bg-white/90 backdrop-blur-sm">
                                                <asp:LinkButton ID="btnAddToCart" runat="server" CommandName="AddToCart" CommandArgument='<%# Eval("sp_id") %>'
                                                    CssClass="w-full block bg-primary text-white text-center py-2 rounded font-bold hover:bg-green-700 transition" style="text-decoration:none;">
                                                    <span class="material-icons-outlined text-sm align-middle">add_shopping_cart</span> Thêm vào giỏ
                                                </asp:LinkButton>
                                            </div>
                                        </div>

                                        <div class="p-4 flex flex-col flex-grow">
                                            <h3 class="font-bold text-gray-800 text-base mb-1 line-clamp-2 hover:text-primary transition">
                                                <a href='ChiTietSanPham.aspx?id=<%# Eval("sp_id") %>' style="text-decoration:none; color:inherit;"><%# Eval("TieuDe") %></a>
                                            </h3>
                                            
                                            <div class="mt-auto pt-2 border-t border-gray-100 flex items-center justify-between">
                                                <div class="flex flex-col">
                                                    <span class="text-primary font-bold text-lg">
                                                        <%# (Convert.ToDecimal(Eval("Gia")) * (1 - Convert.ToDecimal(Eval("GiamGia")))).ToString("N0") %> đ
                                                    </span>
                                                    <span class='<%# Convert.ToDecimal(Eval("GiamGia")) > 0 ? "text-xs text-gray-400 line-through" : "hidden" %>'>
                                                        <%# Eval("Gia", "{0:N0} đ") %>
                                                    </span>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>

                        <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="text-center py-12">
                            <span class="material-icons-outlined text-5xl text-gray-300">search_off</span>
                            <p class="text-gray-500 mt-2">Không tìm thấy sản phẩm nào.</p>
                        </asp:Panel>

                        <div class="mt-10 flex justify-center items-center gap-2">
                            <asp:LinkButton ID="btnPrevPage" runat="server" OnClick="ChangePage" CommandArgument="prev" 
                                CssClass="w-9 h-9 flex items-center justify-center rounded border hover:bg-gray-100 text-gray-600 transition">
                                <span class="material-icons-outlined text-sm">chevron_left</span>
                            </asp:LinkButton>

                            <asp:Repeater ID="rptPagination" runat="server" OnItemCommand="rptPagination_ItemCommand">
                                <ItemTemplate>
                                    <asp:LinkButton ID="btnPage" runat="server" CommandName="Page" CommandArgument='<%# Eval("PageNumber") %>'
                                        CssClass='<%# (bool)Eval("IsActive") 
                                            ? "w-9 h-9 flex items-center justify-center rounded bg-primary text-white font-bold shadow pointer-events-none" 
                                            : "w-9 h-9 flex items-center justify-center rounded border hover:bg-gray-50 text-gray-600 transition" %>'
                                        style="text-decoration:none;">
                                        <%# Eval("PageNumber") %>
                                    </asp:LinkButton>
                                </ItemTemplate>
                            </asp:Repeater>

                            <asp:LinkButton ID="btnNextPage" runat="server" OnClick="ChangePage" CommandArgument="next" 
                                CssClass="w-9 h-9 flex items-center justify-center rounded border hover:bg-gray-100 text-gray-600 transition">
                                <span class="material-icons-outlined text-sm">chevron_right</span>
                            </asp:LinkButton>
                        </div>

                    </ContentTemplate>
                </asp:UpdatePanel>
            </div>
        </div>
    </div>
</asp:Content>