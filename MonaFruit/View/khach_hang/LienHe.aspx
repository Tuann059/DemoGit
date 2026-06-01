<%@ Page Title="Liên hệ" Language="C#" MasterPageFile="~/View/khach_hang/Head.Master" AutoEventWireup="true" CodeBehind="LienHe.aspx.cs" Inherits="MonaFruit.View.khach_hang.LienHe" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="bg-gray-50 py-8 border-b border-gray-100">
        <div class="max-w-screen-xl mx-auto px-4">
            <div class="flex items-center gap-2 text-sm">
                <a href="TrangChu.aspx" class="text-gray-500 hover:text-primary transition" style="text-decoration: none;">Trang chủ</a>
                <span class="text-gray-400">/</span>
                <span class="text-gray-800 font-medium">Liên hệ</span>
            </div>
            <h1 class="text-3xl font-bold text-gray-800 mt-4">Liên hệ với chúng tôi</h1>
        </div>
    </div>

    <div class="max-w-screen-xl mx-auto px-4 py-12">
        <div class="grid grid-cols-1 lg:grid-cols-2 gap-12">
            
            <div class="space-y-8">
                <div>
                    <h2 class="text-xl font-bold text-gray-800 mb-4 border-l-4 border-primary pl-3">Thông tin liên hệ</h2>
                    <p class="text-gray-600 mb-6 leading-relaxed">
                        MonaFruit luôn sẵn sàng lắng nghe ý kiến đóng góp của bạn để cải thiện chất lượng dịch vụ. 
                        Hãy liên hệ với chúng tôi qua các kênh dưới đây.
                    </p>

                    <div class="space-y-4">
                        <div class="flex items-start gap-4">
                            <div class="w-10 h-10 rounded-full bg-green-50 flex items-center justify-center text-primary flex-shrink-0">
                                <span class="material-icons-outlined">location_on</span>
                            </div>
                            <div>
                                <h3 class="font-bold text-gray-800">Địa chỉ cửa hàng</h3>
                                <p class="text-gray-600">123 Nguyễn Văn Linh, Q. Hải Châu, TP. Đà Nẵng</p>
                            </div>
                        </div>

                        <div class="flex items-start gap-4">
                            <div class="w-10 h-10 rounded-full bg-green-50 flex items-center justify-center text-primary flex-shrink-0">
                                <span class="material-icons-outlined">phone_in_talk</span>
                            </div>
                            <div>
                                <h3 class="font-bold text-gray-800">Hotline hỗ trợ</h3>
                                <p class="text-gray-600 font-bold text-lg text-primary">1900 1234</p>
                                <p class="text-gray-500 text-sm">Thứ 2 - CN: 8:00 - 21:00</p>
                            </div>
                        </div>

                        <div class="flex items-start gap-4">
                            <div class="w-10 h-10 rounded-full bg-green-50 flex items-center justify-center text-primary flex-shrink-0">
                                <span class="material-icons-outlined">mail</span>
                            </div>
                            <div>
                                <h3 class="font-bold text-gray-800">Email</h3>
                                <p class="text-gray-600">support@monafruit.com</p>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="rounded-xl overflow-hidden shadow-sm border border-gray-200 h-64 lg:h-80">
                    <iframe 
                        src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3833.840742562624!2d108.2197607758763!3d16.06847423932062!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x314218342217032d%3A0x6335122485362953!2zMTIzIE5ndXnhu4VuIFbEg24gTGluaCwgTmFtIETGsMahbmcsIEjhuqNpIENow6J1LCDEkMOgIE7hurVuZyA1NTAwMDAsIFZpZXRuYW0!5e0!3m2!1sen!2s!4v1709221122334!5m2!1sen!2s" 
                        width="100%" height="100%" style="border:0;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade">
                    </iframe>
                </div>
            </div>

            <div class="bg-white p-8 rounded-2xl shadow-lg border border-gray-100">
                <h2 class="text-2xl font-bold text-gray-800 mb-6">Gửi thắc mắc cho chúng tôi</h2>
                
                <asp:UpdatePanel ID="upContact" runat="server">
                    <ContentTemplate>
                        <div class="space-y-5">
                            <div class="grid grid-cols-1 md:grid-cols-2 gap-5">
                                <div>
                                    <label class="block text-sm font-medium text-gray-700 mb-1">Họ và tên <span class="text-red-500">*</span></label>
                                    <asp:TextBox ID="txtHoTen" runat="server" CssClass="w-full px-4 py-2.5 rounded-lg border border-gray-300 focus:ring-2 focus:ring-primary focus:border-primary outline-none transition" placeholder="Nhập họ tên của bạn"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvHoTen" runat="server" ControlToValidate="txtHoTen" ErrorMessage="Vui lòng nhập họ tên" CssClass="text-red-500 text-xs mt-1" Display="Dynamic" ValidationGroup="Contact"></asp:RequiredFieldValidator>
                                </div>
                                <div>
                                    <label class="block text-sm font-medium text-gray-700 mb-1">Số điện thoại <span class="text-red-500">*</span></label>
                                    <asp:TextBox ID="txtSDT" runat="server" CssClass="w-full px-4 py-2.5 rounded-lg border border-gray-300 focus:ring-2 focus:ring-primary focus:border-primary outline-none transition" placeholder="Nhập số điện thoại"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvSDT" runat="server" ControlToValidate="txtSDT" ErrorMessage="Vui lòng nhập SĐT" CssClass="text-red-500 text-xs mt-1" Display="Dynamic" ValidationGroup="Contact"></asp:RequiredFieldValidator>
                                </div>
                            </div>

                            <div>
                                <label class="block text-sm font-medium text-gray-700 mb-1">Email</label>
                                <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" CssClass="w-full px-4 py-2.5 rounded-lg border border-gray-300 focus:ring-2 focus:ring-primary focus:border-primary outline-none transition" placeholder="Nhập địa chỉ email"></asp:TextBox>
                            </div>

                            <div>
                                <label class="block text-sm font-medium text-gray-700 mb-1">Nội dung <span class="text-red-500">*</span></label>
                                <asp:TextBox ID="txtNoiDung" runat="server" TextMode="MultiLine" Rows="5" CssClass="w-full px-4 py-2.5 rounded-lg border border-gray-300 focus:ring-2 focus:ring-primary focus:border-primary outline-none transition resize-none" placeholder="Nhập nội dung cần hỗ trợ..."></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvNoiDung" runat="server" ControlToValidate="txtNoiDung" ErrorMessage="Vui lòng nhập nội dung" CssClass="text-red-500 text-xs mt-1" Display="Dynamic" ValidationGroup="Contact"></asp:RequiredFieldValidator>
                            </div>

                            <div class="pt-2">
                                <asp:Button ID="btnGui" runat="server" Text="GỬI YÊU CẦU" OnClick="btnGui_Click" ValidationGroup="Contact"
                                    CssClass="w-full bg-primary text-white font-bold py-3 rounded-lg hover:bg-green-700 transition shadow-md cursor-pointer" />
                            </div>

                            <asp:Label ID="lblMessage" runat="server" Visible="false" CssClass="block p-4 rounded-lg text-center text-sm font-medium mt-4"></asp:Label>
                        </div>
                    </ContentTemplate>
                </asp:UpdatePanel>
            </div>
        </div>
    </div>
</asp:Content>