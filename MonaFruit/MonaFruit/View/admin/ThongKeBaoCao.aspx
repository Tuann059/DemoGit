<%@ Page Title="Thống kê & Báo cáo" Language="C#" MasterPageFile="~/View/admin/Admin.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="MonaFruit.View.admin.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="p-6">
        
        <div class="flex flex-col md:flex-row justify-between items-start md:items-center mb-8 gap-4">
            <div>
                <h1 class="text-3xl font-black text-gray-800">Thống kê & Báo cáo</h1>
                <p class="text-gray-500 mt-1">Tổng quan về hiệu suất kinh doanh của cửa hàng.</p>
            </div>
            
            <div class="flex bg-white rounded-lg p-1 shadow-sm border border-gray-200">
                <button class="px-4 py-1.5 text-sm font-medium rounded-md bg-green-100 text-green-700">7 ngày qua</button>
                <button class="px-4 py-1.5 text-sm font-medium text-gray-600 hover:bg-gray-50 rounded-md">30 ngày qua</button>
                <button class="px-4 py-1.5 text-sm font-medium text-gray-600 hover:bg-gray-50 rounded-md">Năm nay</button>
                <button class="px-4 py-1.5 text-sm font-medium text-gray-600 hover:bg-gray-50 rounded-md flex items-center gap-1">
                    Tùy chỉnh <span class="material-symbols-outlined text-[16px]">calendar_month</span>
                </button>
            </div>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-8">
            
            <div class="bg-white p-6 rounded-2xl shadow-sm border border-gray-100">
                <p class="text-sm font-medium text-gray-500 mb-1">Tổng doanh thu</p>
                <h3 class="text-3xl font-black text-gray-800 mb-2">
                    <asp:Literal ID="litDoanhThu" runat="server">0</asp:Literal>đ
                </h3>
                <span class="inline-flex items-center px-2 py-0.5 rounded text-xs font-medium bg-green-100 text-green-800">
                    +12.5% <span class="material-symbols-outlined text-[14px] ml-1">trending_up</span>
                </span>
            </div>

            <div class="bg-white p-6 rounded-2xl shadow-sm border border-gray-100">
                <p class="text-sm font-medium text-gray-500 mb-1">Tổng đơn hàng</p>
                <h3 class="text-3xl font-black text-gray-800 mb-2">
                    <asp:Literal ID="litDonHang" runat="server">0</asp:Literal>
                </h3>
                <span class="inline-flex items-center px-2 py-0.5 rounded text-xs font-medium bg-green-100 text-green-800">
                    +8.2% <span class="material-symbols-outlined text-[14px] ml-1">trending_up</span>
                </span>
            </div>

            <div class="bg-white p-6 rounded-2xl shadow-sm border border-gray-100">
                <p class="text-sm font-medium text-gray-500 mb-1">Khách hàng mới</p>
                <h3 class="text-3xl font-black text-gray-800 mb-2">
                    <asp:Literal ID="litKhachHang" runat="server">0</asp:Literal>
                </h3>
                <span class="inline-flex items-center px-2 py-0.5 rounded text-xs font-medium bg-green-100 text-green-800">
                    +5.1% <span class="material-symbols-outlined text-[14px] ml-1">trending_up</span>
                </span>
            </div>

            <div class="bg-white p-6 rounded-2xl shadow-sm border border-gray-100">
                <p class="text-sm font-medium text-gray-500 mb-1">Giá trị đơn TB</p>
                <h3 class="text-3xl font-black text-gray-800 mb-2">
                    <asp:Literal ID="litGiaTriTB" runat="server">0</asp:Literal>đ
                </h3>
                <span class="inline-flex items-center px-2 py-0.5 rounded text-xs font-medium bg-red-100 text-red-800">
                    -1.8% <span class="material-symbols-outlined text-[14px] ml-1">trending_down</span>
                </span>
            </div>
        </div>

        <div class="grid grid-cols-1 lg:grid-cols-3 gap-6 mb-8">
            
            <div class="lg:col-span-2 bg-white p-6 rounded-2xl shadow-sm border border-gray-100">
                <h3 class="font-bold text-gray-800 mb-6">Tổng quan doanh số</h3>
                <div class="relative h-80">
                    <canvas id="revenueChart"></canvas>
                </div>
            </div>

            <div class="bg-white p-6 rounded-2xl shadow-sm border border-gray-100">
                <h3 class="font-bold text-gray-800 mb-6">Sản phẩm bán chạy nhất</h3>
                <div class="space-y-4">
                    <asp:Repeater ID="rptTopSanPham" runat="server">
                        <ItemTemplate>
                            <div class="flex items-center justify-between p-3 hover:bg-gray-50 rounded-lg transition">
                                <div class="flex items-center gap-3">
                                    <div class="w-10 h-10 rounded bg-gray-100 flex items-center justify-center font-bold text-gray-500 text-sm">
                                        #<%# Container.ItemIndex + 1 %>
                                    </div>
                                    <div>
                                        <p class="text-sm font-bold text-gray-800 line-clamp-1"><%# Eval("TieuDe") %></p>
                                        <p class="text-xs text-gray-500"><%# Eval("SoLuong") %> đã bán</p>
                                    </div>
                                </div>
                                <span class="text-sm font-bold text-green-600"><%# Eval("DoanhThu", "{0:N0}") %>đ</span>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </div>

        <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">
            <div class="bg-white p-6 rounded-2xl shadow-sm border border-gray-100">
                <div class="flex justify-between items-center mb-6">
                    <h3 class="font-bold text-gray-800">Đơn hàng mới nhất</h3>
                    <a href="Orders.aspx" class="text-sm text-green-600 font-medium hover:underline">Xem tất cả</a>
                </div>
                <div class="overflow-x-auto">
                    <table class="w-full text-sm text-left">
                        <thead class="text-xs text-gray-500 uppercase bg-gray-50">
                            <tr>
                                <th class="px-4 py-3">Mã đơn</th>
                                <th class="px-4 py-3">Khách hàng</th>
                                <th class="px-4 py-3">Tổng tiền</th>
                                <th class="px-4 py-3">Trạng thái</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="rptDonHangMoi" runat="server">
                                <ItemTemplate>
                                    <tr class="border-b border-gray-50 hover:bg-gray-50">
                                        <td class="px-4 py-3 font-medium">#<%# Eval("Dh_id") %></td>
                                        <td class="px-4 py-3"><%# Eval("HoVaTen") %></td>
                                        <td class="px-4 py-3 font-bold"><%# Eval("TongTien", "{0:N0}") %>đ</td>
                                        <td class="px-4 py-3">
                                            <span class="px-2 py-1 text-xs rounded-full bg-green-100 text-green-700">
                                                <%# Eval("TrangThai") %>
                                            </span>
                                        </td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                    </table>
                </div>
            </div>

            <div class="bg-white p-6 rounded-2xl shadow-sm border border-gray-100">
                <h3 class="font-bold text-gray-800 mb-6">Sử dụng mã giảm giá</h3>
                <table class="w-full text-sm text-left">
                    <thead class="text-xs text-gray-500 uppercase border-b border-gray-100">
                        <tr>
                            <th class="py-3">Mã</th>
                            <th class="py-3 text-center">Lượt dùng</th>
                            <th class="py-3 text-right">Tổng giảm</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptVoucher" runat="server">
                            <ItemTemplate>
                                <tr class="border-b border-gray-50 hover:bg-gray-50 transition">
                                    <td class="py-3 font-bold text-gray-800">
                                        <%# Eval("MaGiamGia") %>
                                    </td>
                                    <td class="py-3 text-center">
                                        <%# Eval("LuotDung") %>
                                    </td>
                                    <td class="py-3 text-right font-medium text-green-600">
                                        <%# Eval("TongGiam", "{0:N0}") %>đ
                                    </td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>
            </div>

    </div>

    <script>
        document.addEventListener("DOMContentLoaded", function() {
            const ctx = document.getElementById('revenueChart').getContext('2d');
            
            // Gradient màu xanh đẹp mắt
            let gradient = ctx.createLinearGradient(0, 0, 0, 400);
            gradient.addColorStop(0, 'rgba(76, 175, 80, 0.5)'); // Xanh lá đậm
            gradient.addColorStop(1, 'rgba(76, 175, 80, 0.0)'); // Trong suốt

            new Chart(ctx, {
                type: 'line',
                data: {
                    labels: ['T2', 'T3', 'T4', 'T5', 'T6', 'T7', 'CN'],
                    datasets: [{
                        label: 'Doanh thu (VNĐ)',
                        data: [1200000, 1900000, 3000000, 2500000, 2800000, 4200000, 3800000],
                        borderColor: '#4CAF50',
                        backgroundColor: gradient,
                        borderWidth: 3,
                        pointBackgroundColor: '#ffffff',
                        pointBorderColor: '#4CAF50',
                        pointBorderWidth: 2,
                        pointRadius: 4,
                        fill: true,
                        tension: 0.4 // Làm mượt đường cong
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: { display: false }
                    },
                    scales: {
                        y: {
                            beginAtZero: true,
                            grid: { borderDash: [2, 4], color: '#f0f0f0' }
                        },
                        x: {
                            grid: { display: false }
                        }
                    }
                }
            });
        });
    </script>

</asp:Content>