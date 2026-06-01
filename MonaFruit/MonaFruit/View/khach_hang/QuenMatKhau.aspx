<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="QuenMatKhau.aspx.cs" Inherits="MonaFruit.View.khach_hang.QuenMatKhau" %>

<!DOCTYPE html>
<html lang="vi">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Quên mật khẩu - MonaFruit</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Work+Sans:wght@400;500;700;900&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Work Sans', sans-serif; background-color: #f9fafb; }
        .input-box { transition: all 0.3s; }
        .input-box:focus { border-color: #22c55e; box-shadow: 0 0 0 2px rgba(34, 197, 94, 0.2); }
    </style>
</head>
<body class="flex items-center justify-center min-h-screen p-4">
    <form id="form1" runat="server">
        <div class="bg-white p-8 rounded-3xl shadow-xl w-full max-w-md border border-gray-100">
            
            <asp:Label ID="lblMessage" runat="server" Visible="false" CssClass="block mb-4 p-3 rounded-lg text-sm text-center font-medium"></asp:Label>

            <asp:MultiView ID="mvQuenMatKhau" runat="server" ActiveViewIndex="0">
                
                <asp:View ID="vNhapEmail" runat="server">
                    <div class="text-center mb-8">
                        <h1 class="text-3xl font-black text-gray-900 mb-3">Quên mật khẩu</h1>
                        <p class="text-gray-500 text-sm leading-relaxed">
                            Vui lòng nhập email của bạn để nhận mã xác thực.<br>Chúng tôi sẽ gửi hướng dẫn đặt lại mật khẩu.
                        </p>
                    </div>

                    <div class="space-y-5">
                        <div>
                            <label class="block text-sm font-bold text-gray-700 mb-1.5">Email</label>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="input-box w-full px-4 py-3 rounded-xl border border-gray-200 outline-none text-gray-700 font-medium bg-gray-50" placeholder="nhapemail@example.com"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Vui lòng nhập email" CssClass="text-red-500 text-xs mt-1 block" Display="Dynamic"></asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email không hợp lệ" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" CssClass="text-red-500 text-xs mt-1 block" Display="Dynamic"></asp:RegularExpressionValidator>
                        </div>

                        <asp:Button ID="btnGuiOTP" runat="server" Text="Gửi mã OTP" OnClick="btnGuiOTP_Click" CssClass="w-full py-3.5 rounded-xl bg-[#22c55e] text-white font-bold text-lg shadow-lg hover:bg-green-600 transition transform hover:-translate-y-0.5 cursor-pointer border-none" />
                        
                        <div class="text-center pt-2">
                            <a href="DangNhap.aspx" class="text-sm text-gray-500 hover:text-green-600 font-medium underline decoration-gray-300 hover:decoration-green-600 transition">Quay lại trang đăng nhập</a>
                        </div>
                    </div>
                </asp:View>

                <asp:View ID="vDatLaiMatKhau" runat="server">
                    <div class="text-center mb-6">
                        <h1 class="text-2xl font-black text-gray-900 mb-2">Đặt lại mật khẩu</h1>
                        <p class="text-gray-500 text-xs">
                            Mã xác thực đã gửi đến <strong class="text-gray-800"><asp:Literal ID="litEmailSent" runat="server"></asp:Literal></strong>
                        </p>
                    </div>

                    <div class="space-y-4">
                        <div>
                            <label class="block text-sm font-bold text-gray-700 mb-1.5">Mã OTP</label>
                            <asp:TextBox ID="txtOTP" runat="server" MaxLength="6" CssClass="input-box w-full px-4 py-3 rounded-xl border border-gray-200 outline-none text-center text-2xl font-bold tracking-widest bg-gray-50" placeholder="000000"></asp:TextBox>
                            <div class="flex justify-between items-center mt-2">
                                <span class="text-xs text-gray-400">Mã hết hạn trong 5 phút</span>
                                <asp:LinkButton ID="btnGuiLai" runat="server" OnClick="btnGuiOTP_Click" CausesValidation="false" CssClass="text-xs text-green-600 font-bold hover:underline">Gửi lại mã</asp:LinkButton>
                            </div>
                        </div>

                        <div>
                            <label class="block text-sm font-bold text-gray-700 mb-1.5">Mật khẩu mới</label>
                            <asp:TextBox ID="txtMatKhauMoi" runat="server" TextMode="Password" CssClass="input-box w-full px-4 py-3 rounded-xl border border-gray-200 outline-none bg-gray-50" placeholder="••••••••"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvPass" runat="server" ControlToValidate="txtMatKhauMoi" ErrorMessage="Nhập mật khẩu mới" CssClass="text-red-500 text-xs mt-1 block" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>

                        <div>
                            <label class="block text-sm font-bold text-gray-700 mb-1.5">Xác nhận mật khẩu</label>
                            <asp:TextBox ID="txtXacNhanMK" runat="server" TextMode="Password" CssClass="input-box w-full px-4 py-3 rounded-xl border border-gray-200 outline-none bg-gray-50" placeholder="••••••••"></asp:TextBox>
                            <asp:CompareValidator ID="cvPass" runat="server" ControlToValidate="txtXacNhanMK" ControlToCompare="txtMatKhauMoi" ErrorMessage="Mật khẩu không khớp" CssClass="text-red-500 text-xs mt-1 block" Display="Dynamic"></asp:CompareValidator>
                        </div>

                        <asp:Button ID="btnDoiMatKhau" runat="server" Text="Đặt lại mật khẩu" OnClick="btnDoiMatKhau_Click" CssClass="w-full py-3.5 rounded-xl bg-[#22c55e] text-white font-bold text-lg shadow-lg hover:bg-green-600 transition transform hover:-translate-y-0.5 cursor-pointer border-none mt-2" />
                    </div>
                </asp:View>

            </asp:MultiView>
        </div>
    </form>
</body>
</html>