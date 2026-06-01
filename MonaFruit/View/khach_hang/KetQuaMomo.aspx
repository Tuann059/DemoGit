<%@ Page Title="Kết Quả Thanh Toán" Language="C#" MasterPageFile="~/View/khach_hang/Head.Master" AutoEventWireup="true" CodeBehind="KetQuaMomo.aspx.cs" Inherits="MonaFruit.View.khach_hang.KetQuaMomo" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .result-container {
            max-width: 600px;
            margin: 50px auto;
            text-align: center;
            padding: 40px;
            background: #fff;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        }
        .icon-status { font-size: 80px; margin-bottom: 20px; }
        .text-success { color: #81c408; }
        .text-error { color: #dc3545; }
        .btn-home {
            display: inline-block;
            margin-top: 30px;
            padding: 12px 30px;
            background-color: #81c408;
            color: white;
            border-radius: 50px;
            text-decoration: none;
            font-weight: bold;
            transition: 0.3s;
        }
        .btn-home:hover { background-color: #6ea507; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="bg-gray-50 min-h-screen py-10">
        <div class="result-container">
            
            <asp:Panel ID="pnlSuccess" runat="server" Visible="false">
                <span class="material-symbols-outlined icon-status text-success">check_circle</span>
                <h2 class="text-2xl font-bold text-gray-800 mb-2">Thanh toán thành công!</h2>
                <p class="text-gray-600">Cảm ơn bạn đã mua hàng. Đơn hàng của bạn đang được xử lý.</p>
            </asp:Panel>

            <asp:Panel ID="pnlError" runat="server" Visible="false">
                <span class="material-symbols-outlined icon-status text-error">cancel</span>
                <h2 class="text-2xl font-bold text-gray-800 mb-2">Thanh toán thất bại!</h2>
                <p class="text-gray-600 mb-4"><asp:Label ID="lblLoi" runat="server"></asp:Label></p>
                <p class="text-sm text-gray-500">Vui lòng thử lại hoặc chọn phương thức thanh toán khác.</p>
            </asp:Panel>

            <div class="mt-8 text-left bg-gray-50 p-4 rounded-lg border border-gray-200 text-sm space-y-2">
                <div class="flex justify-between">
                    <span class="text-gray-500">Mã đơn hàng:</span>
                    <span class="font-bold text-gray-800"><asp:Label ID="lblOrderId" runat="server"></asp:Label></span>
                </div>
                <div class="flex justify-between">
                    <span class="text-gray-500">Số tiền:</span>
                    <span class="font-bold text-gray-800"><asp:Label ID="lblAmount" runat="server"></asp:Label></span>
                </div>
                <div class="flex justify-between">
                    <span class="text-gray-500">Nội dung:</span>
                    <span class="font-bold text-gray-800"><asp:Label ID="lblOrderInfo" runat="server"></asp:Label></span>
                </div>
            </div>

            <a href="TrangChu.aspx" class="btn-home">Về Trang Chủ</a>
        </div>
    </div>
</asp:Content>
