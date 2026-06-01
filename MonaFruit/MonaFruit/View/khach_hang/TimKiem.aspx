<%@ Page Title="" Language="C#" MasterPageFile="~/View/khach_hang/Head.Master" AutoEventWireup="true" CodeBehind="TimKiem.aspx.cs" Inherits="MonaFruit.View.khach_vang_lai.TimKiem" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mx-auto px-4 py-8">
    
        <div class="mb-8 border-b border-gray-200 pb-4 search-result-header">
            <h1 class="text-3xl font-bold text-heading-light dark:text-heading-dark mb-2">
                Kết quả tìm kiếm cho: 
                <asp:Label ID="lblTuKhoa" runat="server" CssClass="text-primary italic"></asp:Label>
            </h1>
            <p class="text-text-light dark:text-text-dark">
                Tìm thấy 
                <asp:Label ID="lblSoLuong" runat="server" Text="0" Font-Bold="true"></asp:Label> 
                sản phẩm phù hợp.
            </p>
        </div>

        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6">
            <asp:Repeater ID="rptKetQuaTimKiem" runat="server">
                <ItemTemplate>
                    <div class="bg-surface-light dark:bg-surface-dark rounded-lg p-4 shadow-sm hover:shadow-lg transition-shadow border border-gray-100 dark:border-gray-700 flex flex-col h-full">
                        <div class="relative aspect-square mb-4 overflow-hidden rounded-md group">
                            <img src='<%# Eval("HinhAnh") %>' alt='<%# Eval("TenSP") %>' class="object-cover w-full h-full group-hover:scale-110 transition-transform duration-300" />
                        </div>
                        <div class="flex-1 flex flex-col">
                            <h3 class="font-bold text-lg text-heading-light dark:text-heading-dark mb-1 line-clamp-2">
                                <%# Eval("TenSP") %>
                            </h3>
                            <p class="text-sm text-gray-500 mb-3">
                                <span class="material-icons-outlined text-xs align-middle">storefront</span>
                                <%# Eval("TenNongTrai") %>
                            </p>
                            <div class="mt-auto flex justify-between items-center">
                                <span class="text-primary font-bold text-xl">
                                    <%# Eval("Gia", "{0:N0} đ") %>
                                </span>
                                <a href='<%# "ChiTietSanPham.aspx?id=" + Eval("sp_id") %>' class="bg-primary text-white text-sm px-4 py-2 rounded-full hover:opacity-90 font-semibold transition-colors">
                                    Mua ngay
                                </a>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <asp:Panel ID="pnlKhongTimThay" runat="server" Visible="false" CssClass="flex flex-col items-center justify-center py-16 text-center">
            <span class="material-icons-outlined text-6xl text-gray-300 mb-4">search_off</span>
            <h3 class="text-xl font-bold text-heading-light dark:text-heading-dark mb-2">Không tìm thấy sản phẩm nào</h3>
            <a href="TrangChu.aspx" class="bg-primary text-white font-bold py-2 px-6 rounded-full hover:opacity-90 mt-4">Về trang chủ</a>
        </asp:Panel>

    </div>
</asp:Content>
