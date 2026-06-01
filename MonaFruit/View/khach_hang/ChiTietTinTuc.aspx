<%@ Page Title="" Language="C#" MasterPageFile="~/View/khach_hang/Head.master" AutoEventWireup="true" CodeBehind="ChiTietTinTuc.aspx.cs" Inherits="MonaFruit.View.khach_hang.ChiTietTinTuc" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Breadcrumb -->
    <div class="bg-gradient-to-r from-green-50 to-green-100 py-6">
        <div class="max-w-screen-xl mx-auto px-4">
            <div class="flex items-center gap-2 text-sm">
                <a href="TrangChu.aspx" class="text-gray-600 hover:text-primary" style="text-decoration: none;">Trang chủ</a>
                <span class="text-gray-400">/</span>
                <a href="TinTuc.aspx" class="text-gray-600 hover:text-primary" style="text-decoration: none;">Tin tức</a>
                <span class="text-gray-400">/</span>
                <span class="text-gray-800 font-medium truncate max-w-md"><asp:Label ID="lblBreadcrumb" runat="server"></asp:Label></span>
            </div>
        </div>
    </div>

    <div class="max-w-screen-xl mx-auto px-4 py-12">
        <div class="flex flex-col lg:flex-row gap-8">
            <!-- Main Content -->
            <article class="flex-1">
                <div class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden">
                    <!-- Header -->
                    <div class="p-8 border-b border-gray-100">
                        <div class="flex items-center gap-3 mb-4">
                            <span class="bg-primary/10 text-primary text-sm font-bold px-4 py-1.5 rounded-full">
                                <asp:Label ID="lblCategory" runat="server"></asp:Label>
                            </span>
                        </div>
                        
                        <h1 class="text-4xl font-bold text-gray-800 mb-6 leading-tight">
                            <asp:Label ID="lblTitle" runat="server"></asp:Label>
                        </h1>

                        <div class="flex flex-wrap items-center gap-6 text-sm text-gray-600">
                            <div class="flex items-center gap-2">
                                <span class="material-icons-outlined text-lg">person</span>
                                <asp:Label ID="lblAuthor" runat="server"></asp:Label>
                            </div>
                            <div class="flex items-center gap-2">
                                <span class="material-icons-outlined text-lg">calendar_today</span>
                                <asp:Label ID="lblDate" runat="server"></asp:Label>
                            </div>
                            <div class="flex items-center gap-2">
                                <span class="material-icons-outlined text-lg">visibility</span>
                                <asp:Label ID="lblViews" runat="server"></asp:Label> lượt xem
                            </div>
                        </div>

                        <!-- Social Share -->
                        <div class="flex items-center gap-4 mt-6 pt-6 border-t border-gray-100">
                            <span class="text-gray-600 font-semibold">Chia sẻ:</span>
                            <div class="flex gap-2">
                                <a href="#" class="w-10 h-10 rounded-lg bg-blue-600 text-white flex items-center justify-center hover:bg-blue-700 transition" style="text-decoration: none;">
                                    <span class="text-sm font-bold">f</span>
                                </a>
                                <a href="#" class="w-10 h-10 rounded-lg bg-blue-400 text-white flex items-center justify-center hover:bg-blue-500 transition" style="text-decoration: none;">
                                    <span class="text-sm font-bold">t</span>
                                </a>
                                <a href="#" class="w-10 h-10 rounded-lg bg-red-600 text-white flex items-center justify-center hover:bg-red-700 transition" style="text-decoration: none;">
                                    <span class="material-icons-outlined text-lg">mail</span>
                                </a>
                            </div>
                        </div>
                    </div>

                    <!-- Featured Image -->
                    <div class="relative h-96 lg:h-[500px]">
                        <asp:Image ID="imgFeatured" runat="server" CssClass="w-full h-full object-cover" />
                    </div>

                    <!-- Content -->
                    <div class="p-8">
                        <!-- Summary -->
                        <div class="bg-green-50 border-l-4 border-primary p-6 rounded-r-lg mb-8">
                            <p class="text-gray-700 text-lg leading-relaxed italic">
                                <asp:Label ID="lblSummary" runat="server"></asp:Label>
                            </p>
                        </div>

                        <!-- Main Content -->
                        <div class="prose prose-lg max-w-none">
                            <asp:Literal ID="litContent" runat="server"></asp:Literal>
                        </div>

                        <!-- Tags -->
                        <div class="mt-10 pt-8 border-t border-gray-100">
                            <div class="flex flex-wrap items-center gap-3">
                                <span class="text-gray-600 font-semibold flex items-center gap-2">
                                    <span class="material-icons-outlined">label</span>
                                    Tags:
                                </span>
                                <asp:Repeater ID="rptTags" runat="server">
                                    <ItemTemplate>
                                        <a href="#" class="px-4 py-2 bg-gray-100 hover:bg-primary hover:text-white rounded-full text-sm transition" style="text-decoration: none;">
                                            <%# Container.DataItem %>
                                        </a>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Related Posts -->
                <div class="mt-12">
                    <h2 class="text-2xl font-bold text-gray-800 mb-6 flex items-center gap-2">
                        <span class="material-icons-outlined text-primary">article</span>
                        Bài viết liên quan
                    </h2>
                    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
                        <asp:Repeater ID="rptRelatedPosts" runat="server">
                            <ItemTemplate>
                                <article class="bg-white rounded-xl shadow-sm border border-gray-100 overflow-hidden hover:shadow-lg transition-all duration-300 group">
                                    <div class="relative h-48 overflow-hidden">
                                        <img src='<%# Eval("HinhAnh") %>' alt='<%# Eval("TieuDe") %>' 
                                             class="w-full h-full object-cover group-hover:scale-110 transition-transform duration-500" />
                                    </div>
                                    <div class="p-5">
                                        <h3 class="font-bold text-gray-800 mb-2 line-clamp-2 group-hover:text-primary transition">
                                            <a href='ChiTietTinTuc.aspx?id=<%# Eval("tt_id") %>' style="text-decoration: none; color: inherit;">
                                                <%# Eval("TieuDe") %>
                                            </a>
                                        </h3>
                                        <div class="text-xs text-gray-500 flex items-center gap-2 mt-2">
                                            <span class="material-icons-outlined text-sm">calendar_today</span>
                                            <%# Convert.ToDateTime(Eval("NgayDang")).ToString("dd/MM/yyyy") %>
                                        </div>
                                    </div>
                                </article>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>
            </article>

            <!-- Sidebar -->
            <aside class="lg:w-80 flex-shrink-0">
                <!-- Author Info -->
                <div class="bg-white rounded-xl shadow-sm border border-gray-100 p-6 mb-6">
                    <div class="text-center">
                        <div class="w-20 h-20 rounded-full bg-primary/10 flex items-center justify-center mx-auto mb-4">
                            <span class="material-icons-outlined text-primary text-4xl">person</span>
                        </div>
                        <h3 class="font-bold text-gray-800 mb-1"><asp:Label ID="lblAuthorName" runat="server"></asp:Label></h3>
                        <p class="text-sm text-gray-600 mb-4">Tác giả</p>
                        <p class="text-sm text-gray-600">Chuyên gia về trái cây và dinh dưỡng</p>
                    </div>
                </div>

                <!-- Popular Posts -->
                <div class="bg-white rounded-xl shadow-sm border border-gray-100 p-6 mb-6">
                    <h3 class="font-bold text-gray-800 mb-4 flex items-center gap-2">
                        <span class="material-icons-outlined text-primary">trending_up</span>
                        Bài viết nổi bật
                    </h3>
                    <asp:Repeater ID="rptPopular" runat="server">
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
                                        <%# Eval("LuotXem") %>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>

                <!-- Newsletter -->
                <div class="bg-gradient-to-br from-primary to-green-600 rounded-xl shadow-sm p-6 text-white sticky top-24">
                    <span class="material-icons-outlined text-5xl mb-4 opacity-80">notifications</span>
                    <h3 class="font-bold text-xl mb-2">Đừng bỏ lỡ!</h3>
                    <p class="text-sm opacity-90 mb-4">Đăng ký để nhận tin tức mới nhất về trái cây và sức khỏe</p>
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

    <style>
        /* Custom prose styling for content */
        .prose h2 {
            font-size: 1.75rem;
            font-weight: 700;
            color: #1f2937;
            margin-top: 2rem;
            margin-bottom: 1rem;
        }
        .prose h3 {
            font-size: 1.5rem;
            font-weight: 600;
            color: #374151;
            margin-top: 1.5rem;
            margin-bottom: 0.75rem;
        }
        .prose p {
            margin-bottom: 1.25rem;
            line-height: 1.8;
            color: #4b5563;
        }
        .prose ul, .prose ol {
            margin-left: 1.5rem;
            margin-bottom: 1.25rem;
        }
        .prose li {
            margin-bottom: 0.5rem;
            color: #4b5563;
        }
        .prose img {
            border-radius: 0.75rem;
            margin: 2rem 0;
        }
        .prose strong {
            color: #1f2937;
            font-weight: 600;
        }
    </style>
</asp:Content>