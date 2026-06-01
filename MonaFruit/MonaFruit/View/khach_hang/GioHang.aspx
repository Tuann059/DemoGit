<%@ Page Title="Giỏ hàng của bạn" Language="C#" MasterPageFile="~/View/khach_hang/Head.Master" AutoEventWireup="true" CodeBehind="GioHang.aspx.cs" Inherits="MonaFruit.View.khach_hang.GioHang" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="bg-gray-50 py-10 min-h-screen">
        <div class="max-w-screen-xl mx-auto px-4">
            
            <h1 class="text-3xl font-bold text-gray-800 mb-8 flex items-center gap-3">
                <span class="material-icons-outlined text-4xl text-primary">shopping_cart</span>
                Giỏ hàng của bạn
            </h1>

            <%-- PANEL HIỂN THỊ KHI CÓ SẢN PHẨM --%>
            <asp:Panel ID="pnlTongTien" runat="server">
                <div class="flex flex-col lg:flex-row gap-8">
                    
                    <div class="flex-grow">
                        <div class="bg-white rounded-xl shadow-sm border border-gray-200 overflow-hidden">
                            <div class="overflow-x-auto">
                                <table class="w-full text-left">
                                    <thead class="bg-gray-100 text-gray-600 text-sm uppercase">
                                        <tr>
                                            <th class="px-6 py-4">Sản phẩm</th>
                                            <th class="px-6 py-4 text-center">Đơn giá</th>
                                            <th class="px-6 py-4 text-center">Số lượng</th>
                                            <th class="px-6 py-4 text-center">Thành tiền</th>
                                            <th class="px-6 py-4 text-center">Xóa</th>
                                        </tr>
                                    </thead>
                                    <tbody class="divide-y divide-gray-100">
                                        <asp:Repeater ID="rptGioHang" runat="server" OnItemCommand="rptGioHang_ItemCommand">
                                            <ItemTemplate>
                                                <tr class="hover:bg-gray-50 transition">
                                                    <td class="px-6 py-4">
                                                        <div class="flex items-center gap-4">
                                                            <div class="w-20 h-20 flex-shrink-0 border rounded-lg overflow-hidden bg-gray-50">
                                                                <img src='<%# Eval("HinhAnh") %>' alt='<%# Eval("TenSP") %>' class="w-full h-full object-cover" />
                                                            </div>
                                                            <div>
                                                                <h3 class="font-bold text-gray-800 text-base"><%# Eval("TenSP") %></h3>
                                                                <p class="text-gray-500 text-xs mt-1">Mã SP: #<%# Eval("sp_id") %></p>
                                                            </div>
                                                        </div>
                                                    </td>
                                                    <td class="px-6 py-4 text-center font-medium text-gray-600">
                                                        <%# Eval("Gia", "{0:N0} đ") %>
                                                    </td>
                                                    <td class="px-6 py-4 text-center">
                                                        <div class="inline-flex items-center border border-gray-300 rounded-lg overflow-hidden">
                                                            <asp:LinkButton ID="btnGiam" runat="server" CommandName="Giam" CommandArgument='<%# Eval("sp_id") %>'
                                                                CssClass="w-8 h-8 flex items-center justify-center bg-gray-50 hover:bg-gray-200 text-gray-600 transition" style="text-decoration:none;">
                                                                -
                                                            </asp:LinkButton>
                                                            
                                                            <span class="w-10 h-8 flex items-center justify-center font-semibold text-sm bg-white">
                                                                <%# Eval("SoLuong") %>
                                                            </span>

                                                            <asp:LinkButton ID="btnTang" runat="server" CommandName="Tang" CommandArgument='<%# Eval("sp_id") %>'
                                                                CssClass="w-8 h-8 flex items-center justify-center bg-gray-50 hover:bg-gray-200 text-gray-600 transition" style="text-decoration:none;">
                                                                +
                                                            </asp:LinkButton>
                                                        </div>
                                                    </td>
                                                    <td class="px-6 py-4 text-center font-bold text-primary text-lg">
                                                        <%# Eval("ThanhTien", "{0:N0} đ") %>
                                                    </td>
                                                    <td class="px-6 py-4 text-center">
                                                        <asp:LinkButton ID="btnXoa" runat="server" CommandName="Xoa" CommandArgument='<%# Eval("sp_id") %>'
                                                            OnClientClick="return confirm('Bạn có chắc muốn xóa sản phẩm này?');"
                                                            CssClass="text-gray-400 hover:text-red-500 transition p-2 rounded-full hover:bg-red-50">
                                                            <span class="material-icons-outlined">delete</span>
                                                        </asp:LinkButton>
                                                    </td>
                                                </tr>
                                            </ItemTemplate>
                                        </asp:Repeater>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                        
                        <div class="mt-6">
                            <a href="SanPham.aspx" class="inline-flex items-center gap-2 text-gray-600 hover:text-primary transition font-medium" style="text-decoration:none;">
                                <span class="material-icons-outlined text-lg">arrow_back</span> Tiếp tục mua sắm
                            </a>
                        </div>
                    </div>

                    <div class="lg:w-96 flex-shrink-0">
                        <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 sticky top-24">
                            <h3 class="text-lg font-bold text-gray-800 mb-4 border-b pb-4">Cộng giỏ hàng</h3>
                            
                            <div class="flex justify-between items-center mb-3 text-gray-600">
                                <span>Tổng số lượng:</span>
                                <span class="font-medium"><asp:Label ID="lblTongSoLuong" runat="server" Text="0"></asp:Label> sản phẩm</span>
                            </div>
                            
                            <div class="flex justify-between items-center mb-6 text-gray-800">
                                <span class="text-lg font-bold">Tổng cộng:</span>
                                <span class="text-2xl font-bold text-primary"><asp:Label ID="lblTongTien" runat="server" Text="0 đ"></asp:Label></span>
                            </div>

                            <a href="ThanhToan.aspx" class="block w-full bg-primary hover:bg-green-700 text-white font-bold text-center py-3 rounded-lg shadow-lg transition transform hover:-translate-y-0.5" style="text-decoration:none;">
                                TIẾN HÀNH THANH TOÁN
                            </a>
                            
                            <div class="mt-4 text-xs text-gray-500 text-center">
                                <p>Miễn phí vận chuyển cho đơn hàng trên 500k</p>
                            </div>
                        </div>
                    </div>
                </div>
            </asp:Panel>

            <%-- PANEL GIỎ HÀNG TRỐNG --%>
            <asp:Panel ID="pnlGioHangRong" runat="server" Visible="false">
                <div class="text-center py-20 bg-white rounded-xl border border-dashed border-gray-300">
                    <div class="w-24 h-24 bg-gray-100 rounded-full flex items-center justify-center mx-auto mb-6">
                        <span class="material-icons-outlined text-5xl text-gray-400">shopping_cart</span>
                    </div>
                    <h2 class="text-2xl font-bold text-gray-800 mb-2">Giỏ hàng của bạn đang trống</h2>
                    <p class="text-gray-500 mb-8">Hãy dạo một vòng cửa hàng và chọn cho mình những loại trái cây tươi ngon nhé!</p>
                    <a href="SanPham.aspx" class="bg-primary hover:bg-green-700 text-white font-bold py-3 px-8 rounded-full shadow-lg transition inline-flex items-center gap-2" style="text-decoration:none;">
                        Mua sắm ngay <span class="material-icons-outlined text-sm">arrow_forward</span>
                    </a>
                </div>
            </asp:Panel>

        </div>
    </div>

</asp:Content>