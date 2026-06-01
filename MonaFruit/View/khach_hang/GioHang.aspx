<%@ Page Title="" Language="C#" MasterPageFile="~/View/khach_hang/Head.Master" AutoEventWireup="true" CodeBehind="GioHang.aspx.cs" Inherits="MonaFruit.View.khach_hang.GioHang" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons+Outlined" rel="stylesheet"/>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="max-w-4xl mx-auto px-4 py-8">
    
        <div class="bg-white shadow-xl rounded-lg overflow-hidden">
            <div class="flex items-center justify-between p-6 border-b border-gray-200 bg-gray-50">
                <h2 class="text-2xl font-bold text-gray-800 flex items-center gap-2">
                    <span class="material-icons-outlined">shopping_cart</span> 
                    Giỏ hàng của bạn
                </h2>
                <span class="text-gray-500">
                    <asp:Label ID="lblTongSoLuong" runat="server" Text="0"></asp:Label> sản phẩm
                </span>
            </div>

            <div class="p-6 space-y-6">
            
                <asp:Panel ID="pnlGioHangRong" runat="server" Visible="false" CssClass="text-center py-12">
                    <span class="material-icons-outlined text-6xl text-gray-300 mb-4">remove_shopping_cart</span>
                    <p class="text-xl text-gray-500 mb-4">Giỏ hàng của bạn đang trống!</p>
                    <a href="TrangChu.aspx" class="inline-block bg-primary text-white px-6 py-2 rounded-lg hover:opacity-90 transition">Tiếp tục mua sắm</a>
                </asp:Panel>

                <asp:Repeater ID="rptGioHang" runat="server" OnItemCommand="rptGioHang_ItemCommand">
                    <ItemTemplate>
                        <div class="flex items-center space-x-4 border-b border-gray-100 pb-4 last:border-0 last:pb-0">
                            <div class="w-24 h-24 flex-shrink-0 border border-gray-200 rounded-lg overflow-hidden">
                                <img src='<%# Eval("HinhAnh") %>' alt='<%# Eval("TenSP") %>' class="w-full h-full object-cover" />
                            </div>
                        
                            <div class="flex-grow">
                                <h3 class="font-semibold text-lg text-gray-800">
                                    <a href='<%# "XemChiTietSp.aspx?id=" + Eval("sp_id") %>' class="hover:text-primary transition">
                                        <%# Eval("TenSP") %>
                                    </a>
                                </h3>
                                
                                <!-- THÊM MỚI: Hiển thị trọng lượng -->
                                <div class="flex items-center gap-2 mt-1">
                                    <span class="inline-flex items-center gap-1 bg-green-50 text-primary text-xs font-semibold px-2 py-1 rounded">
                                        <span class="material-icons-outlined" style="font-size: 14px;">scale</span>
                                        <%# Eval("TrongLuongText") %>
                                    </span>
                                    <span class="text-sm text-gray-500">Đơn giá: <%# Eval("Gia", "{0:N0}đ") %></span>
                                </div>
                            
                                <div class="flex items-center justify-between mt-3">
                                    <div class="flex items-center border-2 border-gray-200 rounded-lg overflow-hidden">
                                        <asp:LinkButton ID="btnGiam" runat="server" 
                                            CommandName="Giam" 
                                            CommandArgument='<%# Eval("sp_id") + "," + Eval("TrongLuong") %>' 
                                            CssClass="px-3 py-2 text-gray-600 hover:bg-gray-100 transition">
                                            <span class="material-icons-outlined" style="font-size: 18px;">remove</span>
                                        </asp:LinkButton>
                                        
                                        <span class="px-4 py-2 text-sm font-semibold text-gray-800 border-x-2 border-gray-200 min-w-[50px] text-center">
                                            <%# Eval("SoLuong") %>
                                        </span>
                                        
                                        <asp:LinkButton ID="btnTang" runat="server" 
                                            CommandName="Tang" 
                                            CommandArgument='<%# Eval("sp_id") + "," + Eval("TrongLuong") %>' 
                                            CssClass="px-3 py-2 text-gray-600 hover:bg-gray-100 transition">
                                            <span class="material-icons-outlined" style="font-size: 18px;">add</span>
                                        </asp:LinkButton>
                                    </div>
                                
                                    <span class="font-bold text-primary text-xl">
                                        <%# Eval("ThanhTien", "{0:N0}đ") %>
                                    </span>
                                </div>
                            </div>

                            <asp:LinkButton ID="btnXoa" runat="server" 
                                CommandName="Xoa" 
                                CommandArgument='<%# Eval("sp_id") + "," + Eval("TrongLuong") %>' 
                                OnClientClick="return confirm('Bạn có chắc muốn xóa sản phẩm này?');" 
                                CssClass="text-gray-400 hover:text-red-500 transition p-2">
                                <span class="material-icons-outlined text-2xl">delete_outline</span>
                            </asp:LinkButton>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>

            </div>

            <asp:Panel ID="pnlTongTien" runat="server" CssClass="p-6 border-t border-gray-200 bg-gray-50">
                <div class="flex justify-between items-center mb-4">
                    <span class="text-lg font-medium text-gray-800">Tổng cộng:</span>
                    <span class="text-3xl font-bold text-primary">
                        <asp:Label ID="lblTongTien" runat="server" Text="0 đ"></asp:Label>
                    </span>
                </div>
                <p class="text-sm text-gray-500 text-center mb-4">Phí vận chuyển sẽ được tính khi thanh toán</p>
            
                <div class="flex gap-4">
                    <a href="TrangChu.aspx" class="w-1/2 block text-center border-2 border-primary text-primary py-3 px-6 rounded-lg font-semibold hover:bg-green-50 transition">
                        Tiếp tục mua
                    </a>
                    <a href="ThanhToan.aspx" class="w-1/2 block text-center bg-primary text-white py-3 px-6 rounded-lg font-semibold hover:bg-opacity-90 transition shadow-lg">
                        Tiến hành thanh toán
                    </a>
                </div>
            </asp:Panel>

        </div>
    </div>
</asp:Content>