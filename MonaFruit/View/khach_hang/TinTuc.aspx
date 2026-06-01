<%@ Page Title="Tin Tức" Language="C#" MasterPageFile="~/View/khach_hang/Head.Master" AutoEventWireup="true" CodeBehind="TinTuc.aspx.cs" Inherits="MonaFruit.View.khach_vang_lai.TinTuc" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="bg-gradient-to-r from-green-50 to-green-100 py-8">
        <div class="max-w-screen-xl mx-auto px-4">
            <div class="flex items-center gap-2 text-sm">
                <a href="TrangChu.aspx" class="text-gray-600 hover:text-primary" style="text-decoration: none;">Trang chủ</a>
                <span class="text-gray-400">/</span>
                <span class="text-gray-800 font-medium">Tin tức</span>
            </div>
            <h1 class="text-3xl font-bold text-gray-800 mt-4">Tin Tức & Sự Kiện</h1>
            <p class="text-gray-600 mt-2">Cập nhật thông tin mới nhất về trái cây và sức khỏe</p>
        </div>
    </div>

    <div class="max-w-screen-xl mx-auto px-4 py-12">
        <div class="flex flex-col lg:flex-row gap-8">
            <div class="flex-1">
                <asp:Panel ID="pnlFeaturedPost" runat="server" CssClass="mb-12">
                    <div class="bg-white rounded-2xl shadow-lg overflow-hidden border border-gray-100">
                        <div class="relative h-96">
                            <asp:Image ID="imgFeatured" runat="server" CssClass="w-full h-full object-cover" />
                            <div class="absolute top-4 left-4">
                                <span class="bg-primary text-white text-xs font-bold px-3 py-1.5 rounded-full">NỔI BẬT</span>
                            </div>
                        </div>
                        <div class="p-8">
                            <div class="flex items-center gap-4 text-sm text-gray-500 mb-4">
                                <div class="flex items-center gap-2">
                                    <span class="material-icons-outlined text-lg">calendar_today</span>
                                    <asp:Label ID="lblFeaturedDate" runat="server"></asp:Label>
                                </div>
                                <div class="flex items-center gap-2">
                                    <span class="material-icons-outlined text-lg">person</span>
                                    <asp:Label ID="lblFeaturedAuthor" runat="server"></asp:Label>
                                </div>
                                <div class="flex items-center gap-2">
                                    <span class="material-icons-outlined text-lg">visibility</span>
                                    <asp:Label ID="lblFeaturedViews" runat="server"></asp:Label>
                                </div>
                            </div>
                            <h2 class="text-3xl font-bold text-gray-800 mb-4 hover:text-primary transition">
                                <asp:HyperLink ID="hlFeaturedTitle" runat="server" style="text-decoration: none; color: inherit;"></asp:HyperLink>
                            </h2>
                            <p class="text-gray-600 leading-relaxed mb-6 line-clamp-3">
                                <asp:Label ID="lblFeaturedExcerpt" runat="server"></asp:Label>
                            </p>
                            <asp:HyperLink ID="hlFeaturedReadMore" runat="server" CssClass="inline-flex items-center gap-2 text-primary font-semibold hover:gap-3 transition-all" style="text-decoration: none;">
                                Đọc tiếp
                                <span class="material-icons-outlined">arrow_forward</span>
                            </asp:HyperLink>
                        </div>
                    </div>
                </asp:Panel>

                <div class="flex items-center gap-4 mb-8 border-b border-gray-200 overflow-x-auto">
                    <asp:LinkButton ID="btnAllNews" runat="server" OnClick="FilterNews" CommandArgument="all"
                        CssClass="px-6 py-3 font-semibold text-gray-600 hover:text-primary border-b-2 border-transparent hover:border-primary transition whitespace-nowrap">
                        Tất cả
                    </asp:LinkButton>
                    <asp:LinkButton ID="btnHealthNews" runat="server" OnClick="FilterNews" CommandArgument="health"
                        CssClass="px-6 py-3 font-semibold text-gray-600 hover:text-primary border-b-2 border-transparent hover:border-primary transition whitespace-nowrap">
                        Sức khỏe
                    </asp:LinkButton>
                    <asp:LinkButton ID="btnRecipeNews" runat="server" OnClick="FilterNews" CommandArgument="recipe"
                        CssClass="px-6 py-3 font-semibold text-gray-600 hover:text-primary border-b-2 border-transparent hover:border-primary transition whitespace-nowrap">
                        Công thức
                    </asp:LinkButton>
                    <asp:LinkButton ID="btnTipsNews" runat="server" OnClick="FilterNews" CommandArgument="tips"
                        CssClass="px-6 py-3 font-semibold text-gray-600 hover:text-primary border-b-2 border-transparent hover:border-primary transition whitespace-nowrap">
                        Mẹo hay
                    </asp:LinkButton>
                    <asp:LinkButton ID="btnPromoNews" runat="server" OnClick="FilterNews" CommandArgument="promo"
                        CssClass="px-6 py-3 font-semibold text-gray-600 hover:text-primary border-b-2 border-transparent hover:border-primary transition whitespace-nowrap">
                        Khuyến mãi
                    </asp:LinkButton>
                </div>

                <asp:UpdatePanel ID="upNews" runat="server" UpdateMode="Conditional">
                    <ContentTemplate>
                        <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-8">
                            <asp:Repeater ID="rptNews" runat="server">
                                <ItemTemplate>
                                    <article class="bg-white rounded-xl shadow-sm border border-gray-100 overflow-hidden hover:shadow-lg transition-all duration-300 group flex flex-col h-full">
                                        <div class="relative h-48 overflow-hidden flex-shrink-0">
                                            <img src='<%# Eval("HinhAnh") %>' alt='<%# Eval("TieuDe") %>' 
                                                 class="w-full h-full object-cover group-hover:scale-110 transition-transform duration-500" />
                                            <div class="absolute top-3 left-3">
                                                <span class="bg-white/90 backdrop-blur-sm text-primary text-xs font-bold px-3 py-1 rounded-full">
                                                    <%# GetCategoryName(Eval("DanhMuc").ToString()) %>
                                                </span>
                                            </div>
                                        </div>
                                        <div class="p-5 flex flex-col flex-grow">
                                            <div class="flex items-center gap-4 text-xs text-gray-500 mb-3">
                                                <div class="flex items-center gap-1">
                                                    <span class="material-icons-outlined text-sm">calendar_today</span>
                                                    <%# Convert.ToDateTime(Eval("NgayDang")).ToString("dd/MM/yyyy") %>
                                                </div>
                                                <div class="flex items-center gap-1">
                                                    <span class="material-icons-outlined text-sm">visibility</span>
                                                    <%# Eval("LuotXem") %> lượt xem
                                                </div>
                                            </div>
                                            <h3 class="font-bold text-gray-800 mb-2 line-clamp-2 group-hover:text-primary transition">
                                                <a href='ChiTietTinTuc.aspx?id=<%# Eval("tt_id") %>' style="text-decoration: none; color: inherit;">
                                                    <%# Eval("TieuDe") %>
                                                </a>
                                            </h3>
                                            <p class="text-gray-600 text-sm line-clamp-3 mb-4 flex-grow">
                                                <%# Eval("TomTat") %>
                                            </p>
                                            <a href='ChiTietTinTuc.aspx?id=<%# Eval("tt_id") %>' 
                                               class="inline-flex items-center gap-2 text-primary font-semibold text-sm hover:gap-3 transition-all mt-auto" 
                                               style="text-decoration: none;">
                                                Xem thêm
                                                <span class="material-icons-outlined text-lg">arrow_forward</span>
                                            </a>
                                        </div>
                                    </article>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>

                        <asp:Panel ID="pnlPagination" runat="server" CssClass="flex justify-center items-center gap-2 mt-8">
                            <asp:LinkButton ID="btnPrevPage" runat="server" OnClick="ChangePage" CommandArgument="prev"
                                CssClass="w-10 h-10 rounded-lg border border-gray-200 flex items-center justify-center hover:bg-primary hover:text-white hover:border-primary transition text-gray-600" style="text-decoration:none;">
                                <span class="material-icons-outlined">chevron_left</span>
                            </asp:LinkButton>
                            
                            <%-- Dùng Repeater thay vì Literal để xử lý sự kiện tốt hơn --%>
                            <asp:Repeater ID="rptPagination" runat="server" OnItemCommand="rptPagination_ItemCommand">
                                <ItemTemplate>
                                    <asp:LinkButton ID="btnPage" runat="server" CommandName="Page" CommandArgument='<%# Container.DataItem %>'
                                        Text='<%# Container.DataItem %>'
                                        CssClass='<%# Convert.ToInt32(Container.DataItem) == CurrentPage ? 
                                            "w-10 h-10 rounded-lg bg-primary text-white flex items-center justify-center font-bold shadow-md" : 
                                            "w-10 h-10 rounded-lg border border-gray-200 flex items-center justify-center hover:bg-primary hover:text-white hover:border-primary transition text-gray-600" %>'
                                        style="text-decoration:none;">
                                    </asp:LinkButton>
                                </ItemTemplate>
                            </asp:Repeater>
                            
                            <asp:LinkButton ID="btnNextPage" runat="server" OnClick="ChangePage" CommandArgument="next"
                                CssClass="w-10 h-10 rounded-lg border border-gray-200 flex items-center justify-center hover:bg-primary hover:text-white hover:border-primary transition text-gray-600" style="text-decoration:none;">
                                <span class="material-icons-outlined">chevron_right</span>
                            </asp:LinkButton>
                        </asp:Panel>

                        <asp:Panel ID="pnlNoResults" runat="server" Visible="false" CssClass="text-center py-20">
                            <span class="material-icons-outlined text-gray-300" style="font-size: 80px;">article</span>
                            <h3 class="text-xl font-bold text-gray-700 mt-4">Chưa có tin tức nào</h3>
                            <p class="text-gray-500 mt-2">Vui lòng quay lại sau</p>
                        </asp:Panel>
                    </ContentTemplate>
                    <Triggers>
                        <asp:AsyncPostBackTrigger ControlID="btnAllNews" EventName="Click" />
                        <asp:AsyncPostBackTrigger ControlID="btnHealthNews" EventName="Click" />
                        <asp:AsyncPostBackTrigger ControlID="btnRecipeNews" EventName="Click" />
                        <asp:AsyncPostBackTrigger ControlID="btnTipsNews" EventName="Click" />
                        <asp:AsyncPostBackTrigger ControlID="btnPromoNews" EventName="Click" />
                    </Triggers>
                </asp:UpdatePanel>
            </div>

            <aside class="lg:w-80 flex-shrink-0">
                <div class="bg-white rounded-xl shadow-sm border border-gray-100 p-6 mb-6">
                    <h3 class="font-bold text-gray-800 mb-4 flex items-center gap-2">
                        <span class="material-icons-outlined text-primary">search</span>
                        Tìm kiếm
                    </h3>
                    <div class="relative">
                        <asp:TextBox ID="txtSearchNews" runat="server" placeholder="Tìm tin tức..." 
                            CssClass="w-full pl-10 pr-4 py-2.5 border border-gray-200 rounded-lg focus:outline-none focus:border-primary"></asp:TextBox>
                        <span class="material-icons-outlined absolute left-3 top-1/2 -translate-y-1/2 text-gray-400">search</span>
                    </div>
                </div>

                <div class="bg-white rounded-xl shadow-sm border border-gray-100 p-6 mb-6">
                    <h3 class="font-bold text-gray-800 mb-4 flex items-center gap-2">
                        <span class="material-icons-outlined text-primary">trending_up</span>
                        Bài viết nổi bật
                    </h3>
                    <asp:Repeater ID="rptPopularPosts" runat="server">
                        <ItemTemplate>
                            <div class="flex gap-3 mb-4 pb-4 border-b border-gray-100 last:border-0">
                                <img src='<%# Eval("HinhAnh") %>' class="w-20 h-20 object-cover rounded-lg flex-shrink-0" />
                                <div class="flex-1 min-w-0">
                                    <h4 class="font-semibold text-sm text-gray-800 line-clamp-2 hover:text-primary transition mb-1">
                                        <a href='ChiTietTinTuc.aspx?id=<%# Eval("tt_id") %>' style="text-decoration: none; color: inherit;">
                                            <%# Eval("TieuDe") %>
                                        </a>
                                    </h4>
                                    <div class="flex items-center gap-2 text-xs text-gray-500">
                                        <span class="material-icons-outlined text-xs">visibility</span>
                                        <%# Eval("LuotXem") %> lượt xem
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>

                <div class="bg-gradient-to-br from-primary to-green-600 rounded-xl shadow-sm p-6 text-white">
                    <span class="material-icons-outlined text-5xl mb-4 opacity-80">mail</span>
                    <h3 class="font-bold text-xl mb-2">Đăng ký nhận tin</h3>
                    <p class="text-sm opacity-90 mb-4">Nhận tin tức & khuyến mãi mới nhất qua email</p>
                    <div class="flex flex-col gap-2">
                        <input type="email" placeholder="Email của bạn..." 
                               class="w-full px-4 py-2.5 rounded-lg text-gray-800 focus:outline-none focus:ring-2 focus:ring-white" />
                        <button class="w-full bg-white text-primary font-bold py-2.5 rounded-lg hover:bg-gray-100 transition">
                            Đăng ký ngay
                        </button>
                    </div>
                </div>
            </aside>
        </div>
    </div>
</asp:Content>