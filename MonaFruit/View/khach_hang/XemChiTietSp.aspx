<%@ Page Title="" Language="C#" MasterPageFile="~/View/khach_hang/Head.Master" AutoEventWireup="true" CodeBehind="XemChiTietSp.aspx.cs" Inherits="MonaFruit.View.khach_hang.XemChiTietSp" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet"/>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8 md:py-12">
        <!-- Breadcrumb -->
        <div class="mb-6 text-sm text-gray-500">
            <a class="hover:text-primary transition" href="TrangChu.aspx">Trang chủ</a>
            <span class="mx-2">/</span>
            <a class="hover:text-primary transition" href="SanPham.aspx">Sản phẩm</a>
            <span class="mx-2">/</span>
            <span class="text-gray-800 font-medium">
                <asp:Label ID="lblTenSP_Breadcrumb" runat="server"></asp:Label>
            </span>
        </div>

        <div class="grid grid-cols-1 lg:grid-cols-2 gap-8 lg:gap-12">
        
            <!-- Cột trái: Hình ảnh sản phẩm -->
            <div class="flex flex-col-reverse md:flex-row gap-4">
                <div class="flex-1 relative">
                    <asp:Image ID="imgSanPham" runat="server" CssClass="w-full h-auto object-cover rounded-lg shadow-lg" />
                    <button type="button" class="absolute top-4 right-4 bg-white p-2 rounded-full shadow-md text-gray-500 hover:text-red-500 transition">
                        <span class="material-icons">favorite_border</span>
                    </button>
                </div>
            </div>

            <!-- Cột phải: Thông tin sản phẩm -->
            <div class="space-y-6">
                <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6">
                <h1 class="text-3xl font-bold text-gray-800 mb-3">
                    <asp:Label ID="lblTenSP" runat="server" Text="Đang tải..."></asp:Label>
                </h1>

                <!-- Giá hiển thị động -->
                <div class="flex items-baseline gap-3 mb-4">
                    <span id="displayPrice" class="text-3xl font-bold text-primary">
                        <asp:Label ID="lblGia" runat="server"></asp:Label>
                    </span>
                    <asp:Label ID="lblGiaGoc" runat="server" CssClass="text-lg text-gray-400 line-through"></asp:Label>
                </div>

                <!-- Badge quan tâm -->
                <div class="mb-6 bg-green-50 text-green-800 font-medium p-3 rounded-md flex items-center space-x-2 border border-green-100">
                    <span class="material-icons text-primary" style="font-size: 20px;">local_fire_department</span>
                    <span>Sản phẩm đang được quan tâm nhiều!</span>
                </div>

                <!-- Mô tả sản phẩm -->
                <div class="text-gray-600 mb-6 leading-relaxed">
                    <asp:Literal ID="litMoTa" runat="server"></asp:Literal>
                </div>

                <!-- PHẦN CHỌN TRỌNG LƯỢNG -->
                <div class="mb-6">
                    <label class="block text-sm font-semibold text-gray-700 mb-3 uppercase tracking-wide">
                        Chọn trọng lượng:
                    </label>
                    
                    <div class="grid grid-cols-3 gap-3">
                        <!-- Hidden field để lưu trọng lượng đã chọn -->
                        <asp:HiddenField ID="hdSelectedWeight" runat="server" Value="250" />
                        <asp:HiddenField ID="hdSelectedPrice" runat="server" />
                        
                        <!-- Option 250g -->
                        <label class="weight-option cursor-pointer">
                            <input type="radio" name="weight" value="250" data-weight="250" class="hidden weight-radio" checked onchange="updateWeightPrice(this)">
                            <div class="weight-card border-2 border-gray-200 rounded-lg p-4 text-center transition-all hover:border-primary hover:shadow-md">
                                <div class="text-3xl mb-2">⚖️</div>
                                <div class="font-bold text-gray-800">250G</div>
                                <div class="text-sm text-primary font-semibold mt-1">
                                    <asp:Label ID="lblGia250" runat="server"></asp:Label>
                                </div>
                            </div>
                        </label>

                        <!-- Option 500g -->
                        <label class="weight-option cursor-pointer">
                            <input type="radio" name="weight" value="500" data-weight="500" class="hidden weight-radio" onchange="updateWeightPrice(this)">
                            <div class="weight-card border-2 border-gray-200 rounded-lg p-4 text-center transition-all hover:border-primary hover:shadow-md">
                                <div class="text-3xl mb-2">⚖️</div>
                                <div class="font-bold text-gray-800">500G</div>
                                <div class="text-sm text-primary font-semibold mt-1">
                                    <asp:Label ID="lblGia500" runat="server"></asp:Label>
                                </div>
                            </div>
                        </label>

                        <!-- Option 1kg -->
                        <label class="weight-option cursor-pointer">
                            <input type="radio" name="weight" value="1000" data-weight="1000" class="hidden weight-radio" onchange="updateWeightPrice(this)">
                            <div class="weight-card border-2 border-gray-200 rounded-lg p-4 text-center transition-all hover:border-primary hover:shadow-md">
                                <div class="text-3xl mb-2">⚖️</div>
                                <div class="font-bold text-gray-800">1KG</div>
                                <div class="text-sm text-primary font-semibold mt-1">
                                    <asp:Label ID="lblGia1000" runat="server"></asp:Label>
                                </div>
                            </div>
                        </label>
                    </div>
                </div>

                <!-- Số lượng và nút thêm giỏ hàng -->
                <div class="flex items-center space-x-4 mb-6">
                    <div class="flex items-center border-2 border-gray-200 rounded-lg overflow-hidden">
                        <button type="button" onclick="decreaseQty()" class="px-4 py-3 hover:bg-gray-100 transition">
                            <span class="material-icons">remove</span>
                        </button>
                        <asp:TextBox ID="txtSoLuong" runat="server" Text="1" TextMode="Number" min="1" CssClass="w-16 text-center border-none bg-transparent focus:ring-0 font-semibold" />
                        <button type="button" onclick="increaseQty()" class="px-4 py-3 hover:bg-gray-100 transition">
                            <span class="material-icons">add</span>
                        </button>
                    </div>
                
                    <asp:LinkButton ID="btnThemGioHang" runat="server" OnClick="btnThemGioHang_Click" OnClientClick="prepareCartData();" CssClass="flex-1 bg-primary text-white font-bold py-3 px-6 rounded-lg hover:bg-opacity-90 transition-colors text-center flex items-center justify-center shadow-lg">
                        <span class="material-icons mr-2">shopping_cart</span> Thêm vào giỏ
                    </asp:LinkButton>
                </div>

                <!-- Nút mua ngay -->
                <div class="mb-6">
                    <asp:LinkButton ID="btnMuaNgay" runat="server" OnClientClick="prepareCartData();" CssClass="block w-full bg-gray-800 text-white font-bold py-3 px-6 rounded-lg hover:bg-gray-700 transition-colors text-center shadow-lg" OnClick="btnMuaNgay_Click">
                        Mua ngay
                    </asp:LinkButton>
                </div>

                <!-- Nút truy xuất nguồn gốc -->
                <asp:LinkButton ID="btnTruyXuat" runat="server" CssClass="flex items-center justify-center w-full bg-blue-500 text-white font-bold py-3 px-6 rounded-lg hover:bg-blue-600 transition-colors mb-6 shadow-md">
                    <span class="material-icons mr-2">qr_code_scanner</span>
                    Truy Xuất Nguồn Gốc (QR Code)
                </asp:LinkButton>

                <!-- Các tính năng -->
                <div class="border-t border-gray-200 pt-6">
                    <ul class="space-y-3 text-sm text-gray-600">
                        <li class="flex items-center">
                            <span class="material-icons text-primary mr-3">check_circle_outline</span>
                            <span>Đảm bảo 100% hữu cơ</span>
                        </li>
                        <li class="flex items-center">
                            <span class="material-icons text-primary mr-3">local_shipping</span>
                            <span>Giao hàng nhanh 24h</span>
                        </li>
                        <li class="flex items-center">
                            <span class="material-icons text-primary mr-3">verified_user</span>
                            <span>Đổi trả miễn phí</span>
                        </li>
                    </ul>
                </div>
            </div>
        </div>
    </div>

    <!-- PHẦN LỊCH SỬ ĐÃ XEM -->
    <asp:Panel ID="pnlViewHistory" runat="server" Visible="false" CssClass="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
        <div class="border-t border-gray-200 pt-8">
            <h2 class="text-2xl font-bold text-gray-800 mb-6 flex items-center">
                <span class="material-icons text-primary mr-2">history</span>
                Sản phẩm bạn đã xem
            </h2>
            
            <div class="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-5 gap-4">
                <asp:Repeater ID="rptViewHistory" runat="server">
                    <ItemTemplate>
                        <a href="XemChiTietSp.aspx?id=<%# Eval("sp_id") %>" class="group block bg-white rounded-lg shadow-sm hover:shadow-md transition-all border border-gray-200 overflow-hidden">
                            <div class="aspect-square overflow-hidden bg-gray-100">
                                <img src='<%# Eval("HinhAnh") %>' alt='<%# Eval("TieuDe") %>' class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300" />
                            </div>
                            <div class="p-3">
                                <h3 class="text-sm font-semibold text-gray-800 line-clamp-2 mb-2 group-hover:text-primary transition">
                                    <%# Eval("TieuDe") %>
                                </h3>
                                <p class="text-primary font-bold text-base">
                                    <%# string.Format("{0:N0}đ", Convert.ToDecimal(Eval("Gia")) * 0.25m) %>
                                </p>
                            </div>
                        </a>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </asp:Panel>

    <script>
        // Dữ liệu giá theo trọng lượng từ server
        const priceData = {
            250: <%= Gia250 %>,
            500: <%= Gia500 %>,
            1000: <%= Gia1000 %>
        };

        // Cập nhật giá khi chọn trọng lượng
        function updateWeightPrice(radio) {
            const weight = radio.dataset.weight;
            const price = priceData[weight];

            // Cập nhật hiển thị giá
            const priceLabel = document.querySelector('#displayPrice span');
            if (priceLabel) {
                priceLabel.textContent = formatPrice(price);
            }

            // Cập nhật style cho card được chọn
            document.querySelectorAll('.weight-card').forEach(card => {
                card.classList.remove('border-primary', 'bg-green-50');
                card.classList.add('border-gray-200');
            });
            
            radio.parentElement.querySelector('.weight-card').classList.remove('border-gray-200');
            radio.parentElement.querySelector('.weight-card').classList.add('border-primary', 'bg-green-50');

            // Lưu vào hidden field
            document.getElementById('<%= hdSelectedWeight.ClientID %>').value = weight;
            document.getElementById('<%= hdSelectedPrice.ClientID %>').value = price;
        }

        // Format số tiền
        function formatPrice(price) {
            return new Intl.NumberFormat('vi-VN').format(price) + ' đ';
        }

        // Tăng số lượng
        function increaseQty() {
            const input = document.getElementById('<%= txtSoLuong.ClientID %>');
            input.value = parseInt(input.value) + 1;
        }

        // Giảm số lượng
        function decreaseQty() {
            const input = document.getElementById('<%= txtSoLuong.ClientID %>');
            if (parseInt(input.value) > 1) {
                input.value = parseInt(input.value) - 1;
            }
        }

        // Chuẩn bị dữ liệu trước khi submit
        function prepareCartData() {
            const selectedRadio = document.querySelector('.weight-radio:checked');
            if (selectedRadio) {
                const weight = selectedRadio.dataset.weight;
                const price = priceData[weight];
                
                document.getElementById('<%= hdSelectedWeight.ClientID %>').value = weight;
                document.getElementById('<%= hdSelectedPrice.ClientID %>').value = price;
            }
            return true;
        }

        // Set giá ban đầu khi trang load
        window.addEventListener('DOMContentLoaded', function () {
            const firstRadio = document.querySelector('.weight-radio:checked');
            if (firstRadio) {
                updateWeightPrice(firstRadio);
            }
        });
    </script>

    <style>
        .line-clamp-2 {
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }
    </style>
</asp:Content>