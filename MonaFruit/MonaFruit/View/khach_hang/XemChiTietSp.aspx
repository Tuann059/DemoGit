<%@ Page Title="" Language="C#" MasterPageFile="~/View/khach_hang/Head.Master" AutoEventWireup="true" CodeBehind="XemChiTietSp.aspx.cs" Inherits="MonaFruit.View.khach_hang.XemChiTietSp" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet"/>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8 md:py-12">
        <div class="mb-6 text-sm text-gray-500">
            <a class="hover:text-primary transition" href="../TrangChu.aspx">Trang chủ</a>
            <span class="mx-2">/</span>
            <a class="hover:text-primary transition" href="#">Sản phẩm</a>
            <span class="mx-2">/</span>
            <span class="text-gray-800 font-medium">
                <asp:Label ID="lblTenSP_Breadcrumb" runat="server"></asp:Label>
            </span>
        </div>

        <div class="grid grid-cols-1 lg:grid-cols-2 gap-8 lg:gap-12">
        
            <div class="flex flex-col-reverse md:flex-row gap-4">
                <div class="flex-1 relative">
                    <asp:Image ID="imgSanPham" runat="server" CssClass="w-full h-auto object-cover rounded-lg shadow-sm" />
                    <button class="absolute top-4 right-4 bg-white p-2 rounded-full shadow-md text-gray-500 hover:text-red-500 transition">
                        <span class="material-icons">favorite_border</span>
                    </button>
                </div>
            </div>

            <div>
                <h1 class="text-3xl font-bold text-gray-800 mb-2">
                    <asp:Label ID="lblTenSP" runat="server" Text="Đang tải..."></asp:Label>
                </h1>

                <p class="text-2xl font-semibold text-primary mb-4">
                    <asp:Label ID="lblGia" runat="server"></asp:Label>
                </p>

                <div class="mb-6 bg-green-50 text-green-800 font-medium p-3 rounded-md flex items-center space-x-2 border border-green-100">
                    <span class="material-icons text-primary" style="font-size: 20px;">local_fire_department</span>
                    <span>Sản phẩm đang được quan tâm nhiều!</span>
                </div>

                <div class="text-gray-600 mb-6 leading-relaxed">
                    <asp:Literal ID="litMoTa" runat="server"></asp:Literal>
                </div>

                <div class="flex items-center space-x-4 mb-6">
                    <div class="flex items-center border border-gray-300 rounded-md">
                        <asp:TextBox ID="txtSoLuong" runat="server" Text="1" TextMode="Number" min="1" CssClass="w-16 text-center border-none bg-transparent focus:ring-0" />
                    </div>
                
                    <asp:LinkButton ID="btnThemGioHang" runat="server" OnClick="btnThemGioHang_Click" CssClass="flex-1 bg-primary text-white font-bold py-3 px-6 rounded-md hover:bg-opacity-90 transition-colors text-center flex items-center justify-center">
                        <span class="material-icons mr-2">shopping_cart</span> Thêm vào giỏ
                    </asp:LinkButton>
                </div>

                <div class="mb-6">
                    <asp:LinkButton ID="btnMuaNgay" runat="server" CssClass="block w-full bg-gray-800 text-white font-bold py-3 px-6 rounded-md hover:bg-gray-700 transition-colors text-center" OnClick="btnMuaNgay_Click">
                        Mua ngay
                    </asp:LinkButton>
                </div>

                <asp:LinkButton ID="btnTruyXuat" runat="server" CssClass="flex items-center justify-center w-full bg-blue-500 text-white font-bold py-3 px-6 rounded-md hover:bg-blue-600 transition-colors mb-6 shadow-md">
                    <span class="material-icons mr-2">qr_code_scanner</span>
                    Truy Xuất Nguồn Gốc (QR Code)
                </asp:LinkButton>

                <div class="border-t border-gray-200 pt-6">
                    <ul class="space-y-3 text-sm text-gray-600">
                        <li class="flex items-center"><span class="material-icons text-primary mr-3">check_circle_outline</span><span>Đảm bảo 100% hữu cơ</span></li>
                        <li class="flex items-center"><span class="material-icons text-primary mr-3">local_shipping</span><span>Giao hàng nhanh 24h</span></li>
                        <li class="flex items-center"><span class="material-icons text-primary mr-3">verified_user</span><span>Đổi trả miễn phí</span></li>
                    </ul>
                </div>

            </div>
        </div>
    </div>
</asp:Content>
