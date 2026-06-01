<%@ Page Title="" Language="C#" MasterPageFile="~/View/khach_hang/Head.Master" AutoEventWireup="true" CodeBehind="SanPham.aspx.cs" Inherits="MonaFruit.View.khach_hang.SanPham" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Custom Checkbox Styling */
        .custom-checkbox {
            display: flex;
            align-items: center;
            padding: 10px 12px;
            border-radius: 8px;
            transition: all 0.2s;
            cursor: pointer;
        }
        
        .custom-checkbox:hover {
            background-color: #f0f9e8;
        }
        
        .custom-checkbox input[type="checkbox"] {
            width: 18px;
            height: 18px;
            margin-right: 10px;
            cursor: pointer;
            accent-color: #81c408;
        }
        
        .custom-checkbox label {
            cursor: pointer;
            color: #4b5563;
            font-size: 14px;
            margin: 0;
            flex: 1;
        }
        
        .category-count {
            color: #9ca3af;
            font-size: 12px;
            margin-left: auto;
            padding-left: 8px;
        }
        
        /* Filter Section Styling */
        .filter-section {
            background: white;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.05);
            border: 1px solid #e5e7eb;
            margin-bottom: 20px;
        }
        
        .filter-title {
            font-weight: 700;
            font-size: 16px;
            color: #1f2937;
            margin-bottom: 16px;
            padding-bottom: 12px;
            border-bottom: 2px solid #81c408;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        /* Price Input Styling */
        .price-input-group {
            position: relative;
        }
        
        .price-input-group input {
            padding-left: 32px;
        }
        
        .price-input-group::before {
            content: "đ";
            position: absolute;
            left: 12px;
            top: 50%;
            transform: translateY(-50%);
            color: #9ca3af;
            font-weight: 600;
            font-size: 14px;
            z-index: 10;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <!-- Page Header -->
    <div class="bg-gradient-to-r from-green-50 to-green-100 py-8 border-b border-green-200">
        <div class="max-w-screen-xl mx-auto px-4">
            <h1 class="text-3xl font-bold text-gray-800 mb-2 flex items-center gap-2">
                <span class="material-icons-outlined text-primary">storefront</span>
                Cửa hàng
            </h1>
            <p class="text-sm text-gray-600">
                <a href="TrangChu.aspx" class="hover:text-primary transition">Trang chủ</a>
                <span class="mx-2">/</span>
                <span class="text-gray-800 font-medium">Sản phẩm</span>
            </p>
        </div>
    </div>

    <div class="max-w-screen-xl mx-auto px-4 py-8">
        <div class="grid grid-cols-1 lg:grid-cols-4 gap-6">
            
            <!-- Sidebar Filters -->
            <div class="lg:col-span-1">
                <asp:UpdatePanel ID="upFilters" runat="server" UpdateMode="Conditional">
                    <ContentTemplate>
                        
                        <!-- Categories Filter -->
                        <div class="filter-section">
                            <h3 class="filter-title">
                                <span class="material-icons-outlined text-primary" style="font-size: 20px;">category</span>
                                Danh mục
                            </h3>
                            <div class="max-h-80 overflow-y-auto pr-2 space-y-1">
                                <asp:CheckBoxList ID="cblCategories" runat="server" 
                                    CssClass="w-full" 
                                    AutoPostBack="true" 
                                    OnSelectedIndexChanged="ApplyFilters">
                                </asp:CheckBoxList>
                            </div>
                        </div>

                        <!-- Price Range Filter -->
                        <div class="filter-section">
                            <h3 class="filter-title">
                                <span class="material-icons-outlined text-primary" style="font-size: 20px;">payments</span>
                                Khoảng giá
                            </h3>
                            <div class="space-y-4">
                                <div class="price-input-group">
                                    <asp:TextBox ID="txtMinPrice" runat="server" 
                                        CssClass="w-full px-4 py-3 border-2 border-gray-200 rounded-lg text-sm focus:outline-none focus:border-primary transition" 
                                        placeholder="Giá thấp nhất" 
                                        TextMode="Number">
                                    </asp:TextBox>
                                </div>
                                
                                <div class="flex items-center justify-center text-gray-400">
                                    <span class="material-icons-outlined" style="font-size: 20px;">remove</span>
                                </div>
                                
                                <div class="price-input-group">
                                    <asp:TextBox ID="txtMaxPrice" runat="server" 
                                        CssClass="w-full px-4 py-3 border-2 border-gray-200 rounded-lg text-sm focus:outline-none focus:border-primary transition" 
                                        placeholder="Giá cao nhất" 
                                        TextMode="Number">
                                    </asp:TextBox>
                                </div>
                                
                                <div class="flex gap-2 pt-2">
                                    <asp:Button ID="btnFilter" runat="server" Text="Áp dụng" 
                                        OnClick="ApplyFilters" 
                                        CssClass="flex-1 bg-primary text-white py-3 rounded-lg text-sm font-bold hover:bg-green-700 transition cursor-pointer shadow-md flex items-center justify-center gap-1" />
                                    
                                    <asp:LinkButton ID="btnReset" runat="server" 
                                        OnClick="ResetFilters" 
                                        CssClass="flex-1 border-2 border-gray-300 text-gray-700 py-3 rounded-lg text-sm font-bold hover:bg-gray-50 transition text-center flex items-center justify-center gap-1" 
                                        style="text-decoration:none;">
                                        <span class="material-icons-outlined" style="font-size: 18px;">refresh</span>
                                        Đặt lại
                                    </asp:LinkButton>
                                </div>
                            </div>
                        </div>

                        <!-- Quick Price Filters -->
                        <div class="filter-section">
                            <h3 class="filter-title">
                                <span class="material-icons-outlined text-primary" style="font-size: 20px;">flash_on</span>
                                Lọc nhanh
                            </h3>
                            <div class="space-y-2">
                                <button type="button" onclick="setPrice(0, 100000)" class="w-full text-left px-4 py-2 rounded-lg border-2 border-gray-200 hover:border-primary hover:bg-green-50 transition text-sm">
                                    Dưới 100,000đ
                                </button>
                                <button type="button" onclick="setPrice(100000, 300000)" class="w-full text-left px-4 py-2 rounded-lg border-2 border-gray-200 hover:border-primary hover:bg-green-50 transition text-sm">
                                    100,000đ - 300,000đ
                                </button>
                                <button type="button" onclick="setPrice(300000, 500000)" class="w-full text-left px-4 py-2 rounded-lg border-2 border-gray-200 hover:border-primary hover:bg-green-50 transition text-sm">
                                    300,000đ - 500,000đ
                                </button>
                                <button type="button" onclick="setPrice(500000, 999999999)" class="w-full text-left px-4 py-2 rounded-lg border-2 border-gray-200 hover:border-primary hover:bg-green-50 transition text-sm">
                                    Trên 500,000đ
                                </button>
                            </div>
                        </div>

                    </ContentTemplate>
                </asp:UpdatePanel>
            </div>

            <!-- Products Grid -->
            <div class="lg:col-span-3">
                <asp:UpdatePanel ID="upProducts" runat="server" UpdateMode="Conditional">
                    <ContentTemplate>
                        
                        <!-- Products Header -->
                        <div class="flex flex-col sm:flex-row justify-between items-center mb-6 bg-white p-4 rounded-lg border border-gray-200 shadow-sm">
                            <div class="text-sm text-gray-600 mb-3 sm:mb-0 flex items-center gap-2">
                                <span class="material-icons-outlined text-primary" style="font-size: 20px;">inventory_2</span>
                                <span>Tìm thấy <span class="font-bold text-primary text-lg"><asp:Label ID="lblResultCount" runat="server" Text="0"></asp:Label></span> sản phẩm</span>
                            </div>
                            <div class="flex items-center gap-2">
                                <span class="text-sm text-gray-600 font-medium">Sắp xếp:</span>
                                <asp:DropDownList ID="ddlSort" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlSort_SelectedIndexChanged"
                                    CssClass="border-2 border-gray-200 rounded-lg px-3 py-2 text-sm focus:outline-none focus:border-primary transition">
                                    <asp:ListItem Value="default">Mới nhất</asp:ListItem>
                                    <asp:ListItem Value="price-asc">Giá tăng dần</asp:ListItem>
                                    <asp:ListItem Value="price-desc">Giá giảm dần</asp:ListItem>
                                    <asp:ListItem Value="name-asc">Tên A-Z</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                        </div>

                        <!-- Products Grid -->
                        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-6">
                            <asp:Repeater ID="rptProducts" runat="server" OnItemCommand="rptProducts_ItemCommand">
                                <ItemTemplate>
                                    <div class="bg-white rounded-xl border border-gray-200 hover:shadow-xl hover:border-primary transition-all duration-300 overflow-hidden group flex flex-col h-full relative">
                                        
                                        <!-- Discount Badge -->
                                        <div class='<%# Convert.ToDecimal(Eval("GiamGia")) > 0 ? "absolute top-3 left-3 bg-red-500 text-white text-xs font-bold px-3 py-1.5 rounded-full z-10 shadow-lg" : "hidden" %>'>
                                            <span class="material-icons-outlined text-xs align-middle mr-1">local_offer</span>
                                            -<%# (Convert.ToDecimal(Eval("GiamGia")) * 100).ToString("0") %>%
                                        </div>

                                        <!-- Product Image -->
                                        <div class="relative h-64 overflow-hidden bg-gray-50">
                                            <a href='XemChiTietSp.aspx?id=<%# Eval("sp_id") %>'>
                                                <img src='<%# Eval("HinhAnh") %>' alt='<%# Eval("TieuDe") %>' class="w-full h-full object-cover group-hover:scale-110 transition duration-500" />
                                            </a>
                                            
                                            <!-- Quick Add Button (appears on hover) -->
                                            <div class="absolute bottom-0 left-0 right-0 p-4 translate-y-full group-hover:translate-y-0 transition duration-300 bg-gradient-to-t from-black/50 to-transparent">
                                                <asp:LinkButton ID="btnAddToCart" runat="server" CommandName="AddToCart" CommandArgument='<%# Eval("sp_id") %>'
                                                    CssClass="w-full block bg-primary text-white text-center py-3 rounded-lg font-bold hover:bg-green-700 transition shadow-lg" style="text-decoration:none;">
                                                    <span class="material-icons-outlined text-sm align-middle mr-1">add_shopping_cart</span> 
                                                    Thêm vào giỏ (1kg)
                                                </asp:LinkButton>
                                            </div>
                                        </div>

                                        <!-- Product Info -->
                                        <div class="p-4 flex flex-col flex-grow">
                                            <h3 class="font-bold text-gray-800 text-base mb-2 line-clamp-2 hover:text-primary transition min-h-[48px]">
                                                <a href='XemChiTietSp.aspx?id=<%# Eval("sp_id") %>' style="text-decoration:none; color:inherit;">
                                                    <%# Eval("TieuDe") %>
                                                </a>
                                            </h3>
                                            
                                            <div class="mt-auto pt-3 border-t border-gray-100">
                                                <div class="flex items-center justify-between">
                                                    <div class="flex flex-col">
                                                        <span class="text-primary font-bold text-xl">
                                                            <%# (Convert.ToDecimal(Eval("Gia")) * (1 - Convert.ToDecimal(Eval("GiamGia")))).ToString("N0") %> đ
                                                        </span>
                                                        <span class='<%# Convert.ToDecimal(Eval("GiamGia")) > 0 ? "text-xs text-gray-400 line-through mt-1" : "hidden" %>'>
                                                            <%# Eval("Gia", "{0:N0} đ") %>
                                                        </span>
                                                    </div>
                                                    <span class="text-xs text-gray-500 bg-green-50 px-2 py-1 rounded font-semibold">1kg</span>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>

                        <!-- Empty State -->
                        <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="text-center py-20">
                            <span class="material-icons-outlined text-7xl text-gray-300 mb-4">search_off</span>
                            <p class="text-xl text-gray-500 mb-2">Không tìm thấy sản phẩm nào</p>
                            <p class="text-sm text-gray-400 mb-6">Thử điều chỉnh bộ lọc hoặc tìm kiếm với từ khóa khác</p>
                            <asp:LinkButton ID="btnResetEmpty" runat="server" OnClick="ResetFilters" 
                                CssClass="inline-block bg-primary text-white px-6 py-3 rounded-lg font-semibold hover:bg-green-700 transition">
                                Đặt lại bộ lọc
                            </asp:LinkButton>
                        </asp:Panel>

                        <!-- Pagination -->
                        <div class="mt-10 flex justify-center items-center gap-2">
                            <asp:LinkButton ID="btnPrevPage" runat="server" OnClick="ChangePage" CommandArgument="prev" 
                                CssClass="w-10 h-10 flex items-center justify-center rounded-lg border-2 border-gray-200 hover:bg-gray-100 text-gray-600 transition">
                                <span class="material-icons-outlined text-sm">chevron_left</span>
                            </asp:LinkButton>

                            <asp:Repeater ID="rptPagination" runat="server" OnItemCommand="rptPagination_ItemCommand">
                                <ItemTemplate>
                                    <asp:LinkButton ID="btnPage" runat="server" CommandName="Page" CommandArgument='<%# Eval("PageNumber") %>'
                                        CssClass='<%# (bool)Eval("IsActive") 
                                            ? "w-10 h-10 flex items-center justify-center rounded-lg bg-primary text-white font-bold shadow-lg pointer-events-none" 
                                            : "w-10 h-10 flex items-center justify-center rounded-lg border-2 border-gray-200 hover:bg-gray-50 text-gray-600 transition" %>'
                                        style="text-decoration:none;">
                                        <%# Eval("PageNumber") %>
                                    </asp:LinkButton>
                                </ItemTemplate>
                            </asp:Repeater>

                            <asp:LinkButton ID="btnNextPage" runat="server" OnClick="ChangePage" CommandArgument="next" 
                                CssClass="w-10 h-10 flex items-center justify-center rounded-lg border-2 border-gray-200 hover:bg-gray-100 text-gray-600 transition">
                                <span class="material-icons-outlined text-sm">chevron_right</span>
                            </asp:LinkButton>
                        </div>

                    </ContentTemplate>
                </asp:UpdatePanel>
            </div>
        </div>
    </div>

    <script>
        // Quick Price Filter Function
        function setPrice(min, max) {
            document.getElementById('<%= txtMinPrice.ClientID %>').value = min;
            document.getElementById('<%= txtMaxPrice.ClientID %>').value = max;
            <%= Page.ClientScript.GetPostBackEventReference(btnFilter, null) %>;
        }
    </script>
</asp:Content>