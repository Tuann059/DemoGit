<%@ Page Title="" Language="C#" MasterPageFile="~/View/khach_hang/Head.Master" AutoEventWireup="true" CodeBehind="BaiViet.aspx.cs" Inherits="MonaFruit.View.khach_hang.BaiViet" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Work+Sans:ital,wght@0,100..900;1,100..900&display=swap" rel="stylesheet"/>
    <style>
        .font-article { font-family: 'Work Sans', sans-serif; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="font-article bg-[#f6f8f6] min-h-screen py-8">
        
        <div class="max-w-7xl mx-auto px-4 md:px-8">
            
            <div class="flex flex-wrap items-center gap-2 mb-6 text-sm text-[#618961]">
                <a class="hover:text-primary hover:underline" href="TrangChu.aspx">Trang chủ</a>
                <span class="material-icons-outlined text-[14px]">chevron_right</span>
                <a class="hover:text-primary hover:underline" href="DanhSachBaiViet.aspx">Bài viết</a>
                <span class="material-icons-outlined text-[14px]">chevron_right</span>
                <span class="font-medium text-[#111811] line-clamp-1 max-w-[200px]">
                    <asp:Literal ID="ltrBreadcrumbTitle" runat="server"></asp:Literal>
                </span>
            </div>

            <div class="grid grid-cols-1 lg:grid-cols-12 gap-12">
                
                <article class="lg:col-span-8 flex flex-col gap-6 bg-white p-6 md:p-8 rounded-2xl shadow-sm border border-gray-100">
                    
                    <div class="space-y-4">
                        <h1 class="text-3xl md:text-5xl font-black leading-[1.1] tracking-tight text-[#111811]">
                            <asp:Literal ID="ltrTieuDe" runat="server"></asp:Literal>
                        </h1>

                        <p class="text-lg md:text-xl text-[#618961] leading-relaxed">
                            <asp:Literal ID="ltrMoTaNgan" runat="server"></asp:Literal>
                        </p>
                        
                        <div class="flex items-center gap-4 py-4 border-b border-[#f0f4f0]">
                            <asp:Image ID="imgAvatarTacGia" runat="server" CssClass="w-10 h-10 rounded-full object-cover border border-gray-200" />
                            
                            <div class="flex flex-col text-sm">
                                <span class="font-bold text-[#111811]">
                                    <asp:Literal ID="ltrTacGia" runat="server"></asp:Literal>
                                </span>
                                <span class="text-[#618961]">
                                    <asp:Literal ID="ltrNgayDang" runat="server"></asp:Literal> • 
                                    <span class="italic"><asp:Literal ID="ltrLuotXem" runat="server"></asp:Literal> lượt xem</span>
                                </span>
                            </div>
                            <div class="ml-auto flex gap-2">
                                <button type="button" class="p-2 text-gray-500 hover:text-primary bg-gray-50 rounded-full transition-colors" title="Chia sẻ">
                                    <span class="material-icons-outlined text-[20px]">share</span>
                                </button>
                                <button type="button" class="p-2 text-gray-500 hover:text-primary bg-gray-50 rounded-full transition-colors" title="Lưu">
                                    <span class="material-icons-outlined text-[20px]">bookmark_border</span>
                                </button>
                            </div>
                        </div>
                    </div>

                    <div class="w-full aspect-video rounded-xl overflow-hidden shadow-sm">
                        <asp:Image ID="imgBaiViet" runat="server" CssClass="w-full h-full object-cover transform hover:scale-105 transition-transform duration-700" AlternateText="Ảnh bài viết" />
                    </div>

                    <div class="prose prose-lg max-w-none text-[#111811]/80">
                        <asp:Literal ID="ltrNoiDung" runat="server" Mode="PassThrough"></asp:Literal>
                        
                        <asp:Panel ID="pnlSanPhamLienKet" runat="server" Visible="false" CssClass="my-10 p-6 bg-white rounded-xl border border-[#f0f4f0] shadow-sm flex flex-col sm:flex-row gap-6 items-center group cursor-pointer hover:border-primary/50 transition-all">
                            <div class="w-32 h-32 shrink-0 bg-gray-100 rounded-lg overflow-hidden">
                                <asp:Image ID="imgSPLienKet" runat="server" CssClass="w-full h-full object-cover" />
                            </div>
                            <div class="flex-1 text-center sm:text-left">
                                <span class="text-primary font-bold text-xs uppercase tracking-wider mb-1 block">Sản phẩm được nhắc đến</span>
                                
                                <h3 class="text-xl font-bold mb-2 group-hover:text-primary transition-colors">
                                    <asp:Literal ID="ltrTenSPLienKet" runat="server"></asp:Literal>
                                </h3>
                                
                                <p class="text-sm text-gray-500 mb-3 line-clamp-2">
                                    <asp:Literal ID="ltrMoTaSPLienKet" runat="server"></asp:Literal>
                                </p>
                                
                                <div class="flex items-center justify-center sm:justify-start gap-4">
                                    <span class="text-lg font-bold text-[#111811]">
                                        <asp:Literal ID="ltrGiaSPLienKet" runat="server"></asp:Literal>
                                    </span>
                                    
                                    <asp:LinkButton ID="btnThemVaoGio" runat="server" OnClick="btnThemVaoGio_Click" CssClass="bg-primary hover:bg-green-600 text-white font-bold py-2 px-6 rounded-lg transition-colors text-sm flex items-center gap-2 shadow-lg shadow-primary/30">
                                        <span class="material-icons-outlined text-sm">add_shopping_cart</span> Mua ngay
                                    </asp:LinkButton>
                                </div>
                            </div>
                        </asp:Panel>
                    </div>

                    <div class="flex flex-wrap gap-2 mt-8 pt-6 border-t border-[#f0f4f0]">
                        <span class="px-3 py-1 bg-[#f0f4f0] text-sm font-medium rounded-full text-[#618961]">#MonaFruit</span>
                        <span class="px-3 py-1 bg-[#f0f4f0] text-sm font-medium rounded-full text-[#618961]">#NongSanSach</span>
                        <span class="px-3 py-1 bg-[#f0f4f0] text-sm font-medium rounded-full text-[#618961]">#SucKhoe</span>
                    </div>

                    <section class="mt-12">
                        <h3 class="text-2xl font-bold mb-6 text-[#111811]">Bình luận</h3>
                        <div class="bg-gray-50 p-6 rounded-xl border border-gray-100 mb-8">
                            <textarea class="w-full bg-white border border-gray-200 rounded-lg p-4 text-sm focus:ring-2 focus:ring-primary focus:border-transparent outline-none transition-all mb-4" placeholder="Viết bình luận của bạn..." rows="3"></textarea>
                            <div class="flex justify-end">
                                <button type="button" class="bg-[#111811] text-white font-bold py-2 px-6 rounded-lg hover:opacity-90 transition-opacity">
                                    Gửi bình luận
                                </button>
                            </div>
                        </div>
                    </section>
                </article>

                <aside class="lg:col-span-4 space-y-8">
                    
                    <div class="bg-white p-6 rounded-xl border border-gray-100 shadow-sm">
                        <h3 class="font-bold text-lg mb-4 text-[#111811]">Về tác giả</h3>
                        <div class="flex items-start gap-4">
                            <asp:Image ID="imgAvatarTacGiaSidebar" runat="server" CssClass="w-12 h-12 rounded-full object-cover" />
                            <div>
                                <p class="font-bold text-sm mb-1 text-[#111811]">
                                    <asp:Literal ID="ltrTacGiaSidebar" runat="server"></asp:Literal>
                                </p>
                                <p class="text-xs text-gray-500 leading-relaxed">Chia sẻ kiến thức về nông sản sạch và sức khỏe từ MonaFruit.</p>
                            </div>
                        </div>
                    </div>

                    <div class="bg-white p-6 rounded-xl border border-gray-100 shadow-sm">
                        <h3 class="font-bold text-lg mb-4 text-[#111811]">Bài viết khác</h3>
                        <div class="space-y-4">
                            
                            <asp:Repeater ID="rptBaiVietKhac" runat="server">
                                <ItemTemplate>
                                    <a class="flex gap-3 group" href='<%# "BaiViet.aspx?id=" + Eval("bv_id") %>'>
                                        <div class="w-16 h-16 rounded-lg bg-gray-100 overflow-hidden shrink-0">
                                            <img src='<%# Eval("HinhAnh") %>' class="w-full h-full object-cover group-hover:scale-110 transition-transform" alt='<%# Eval("TieuDe") %>'/>
                                        </div>
                                        <div>
                                            <h4 class="text-sm font-bold leading-tight mb-1 group-hover:text-primary transition-colors text-[#111811] line-clamp-2">
                                                <%# Eval("TieuDe") %>
                                            </h4>
                                            <span class="text-xs text-gray-500"><%# Eval("NgayDang", "{0:dd/MM/yyyy}") %></span>
                                        </div>
                                    </a>
                                </ItemTemplate>
                            </asp:Repeater>

                        </div>
                    </div>
                </aside>
            </div>
        </div>
    </div>
</asp:Content>
