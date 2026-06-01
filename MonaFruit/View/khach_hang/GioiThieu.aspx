<%@ Page Title="" Language="C#" MasterPageFile="~/View/khach_hang/Head.Master" AutoEventWireup="true" CodeBehind="GioiThieu.aspx.cs" Inherits="MonaFruit.View.khach_hang.GioiThieu" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* FAQ Accordion Styles */
        .faq-item {
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            margin-bottom: 12px;
            overflow: hidden;
            transition: all 0.3s ease;
        }
        
        .faq-item:hover {
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
        }
        
        .faq-question {
            padding: 20px;
            cursor: pointer;
            background: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-weight: 600;
            color: #1f2937;
            transition: all 0.3s ease;
        }
        
        .faq-question:hover {
            background: #f9fafb;
            color: #81c408;
        }
        
        .faq-question.active {
            background: #f0fdf4;
            color: #81c408;
        }
        
        .faq-answer {
            max-height: 0;
            overflow: hidden;
            transition: max-height 0.3s ease;
            background: #fafafa;
        }
        
        .faq-answer.active {
            max-height: 500px;
        }
        
        .faq-answer-content {
            padding: 20px;
            color: #6b7280;
            line-height: 1.8;
        }
        
        .faq-icon {
            transition: transform 0.3s ease;
        }
        
        .faq-icon.active {
            transform: rotate(180deg);
        }

        /* Working Hours Table */
        .hours-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
        }
        
        .hours-table tr {
            border-bottom: 1px solid #e5e7eb;
        }
        
        .hours-table tr:last-child {
            border-bottom: none;
        }
        
        .hours-table td {
            padding: 16px;
        }
        
        .hours-table td:first-child {
            font-weight: 600;
            color: #374151;
        }
        
        .hours-table td:last-child {
            text-align: right;
            color: #6b7280;
        }

        /* Stats Counter Animation */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        .animate-fadeInUp {
            animation: fadeInUp 0.6s ease-out;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Breadcrumb -->
    <div class="bg-gray-50 py-6 border-b border-gray-200">
        <div class="max-w-screen-xl mx-auto px-4">
            <div class="flex items-center gap-2 text-sm">
                <a href="TrangChu.aspx" class="text-gray-500 hover:text-primary transition" style="text-decoration: none;">Trang chủ</a>
                <span class="material-icons-outlined text-gray-400" style="font-size: 16px;">chevron_right</span>
                <span class="text-gray-800 font-semibold">Giới thiệu</span>
            </div>
        </div>
    </div>

    <!-- Hero Banner -->
    <div class="relative bg-gradient-to-r from-green-50 to-green-100 py-20">
        <div class="max-w-screen-xl mx-auto px-4">
            <div class="text-center max-w-3xl mx-auto">
                <h1 class="text-5xl font-bold text-gray-900 mb-6">
                    Chào mừng đến với <span class="text-primary">MonaFruit</span>
                </h1>
                <p class="text-xl text-gray-600 leading-relaxed">
                    Hệ thống cửa hàng trái cây nhập khẩu uy tín hàng đầu Việt Nam
                </p>
            </div>
        </div>
    </div>

    <!-- About Section -->
    <div class="py-16 bg-white">
        <div class="max-w-screen-xl mx-auto px-4">
            <div class="grid md:grid-cols-2 gap-12 items-center">
                <div>
                    <h2 class="text-3xl font-bold text-gray-900 mb-6">
                        Về <span class="text-primary">MonaFruit</span>
                    </h2>
                    <div class="space-y-4 text-gray-600 leading-relaxed">
                        <p>
                            Chúng tôi là website chuyên cung cấp các loại trái cây tươi ngon và thực phẩm liên quan, 
                            mang đến cho bạn sự lựa chọn hoàn hảo để tăng cường sức khỏe và tận hưởng hương vị tự nhiên. 
                            Với sứ mệnh làm việc với các nhà cung cấp đáng tin cậy và trồng trọt bền vững, chúng tôi 
                            cam kết mang đến cho bạn những sản phẩm chất lượng cao và tươi ngon nhất.
                        </p>
                        <p>
                            Tại đây, chúng tôi cung cấp một loạt các loại trái cây tươi ngon, từ những loại thông dụng 
                            như táo, cam, nho, đến những loại đặc biệt như măng cụt, sầu riêng, quả lựu. Chúng tôi cũng 
                            mang đến cho bạn những sản phẩm chế biến từ trái cây như sinh tố, nước ép, mứt và nhiều hơn nữa.
                        </p>
                    </div>
                    
                    <!-- Stats -->
                    <div class="grid grid-cols-3 gap-6 mt-10">
                        <div class="text-center p-4 bg-green-50 rounded-lg">
                            <div class="text-3xl font-bold text-primary mb-2">1000+</div>
                            <div class="text-sm text-gray-600">Sản phẩm</div>
                        </div>
                        <div class="text-center p-4 bg-green-50 rounded-lg">
                            <div class="text-3xl font-bold text-primary mb-2">50K+</div>
                            <div class="text-sm text-gray-600">Khách hàng</div>
                        </div>
                        <div class="text-center p-4 bg-green-50 rounded-lg">
                            <div class="text-3xl font-bold text-primary mb-2">15+</div>
                            <div class="text-sm text-gray-600">Cửa hàng</div>
                        </div>
                    </div>
                </div>
                
                <div>
                    <img src="https://images.unsplash.com/photo-1610832958506-aa56368176cf?w=600&h=800&fit=crop" 
                         alt="About MonaFruit" 
                         class="rounded-2xl shadow-2xl w-full h-full object-cover"
                         style="max-height: 600px;">
                </div>
            </div>
        </div>
    </div>

    <!-- Features -->
    <div class="py-16 bg-gray-50">
        <div class="max-w-screen-xl mx-auto px-4">
            <div class="text-center mb-12">
                <h2 class="text-3xl font-bold text-gray-900 mb-4">Tại sao chọn chúng tôi?</h2>
                <p class="text-gray-600">Những giá trị cốt lõi mà MonaFruit mang lại</p>
            </div>
            
            <div class="grid md:grid-cols-4 gap-8">
                <div class="bg-white p-6 rounded-xl shadow-sm hover:shadow-md transition text-center">
                    <div class="w-16 h-16 bg-green-100 rounded-full flex items-center justify-center mx-auto mb-4">
                        <span class="material-icons-outlined text-primary text-3xl">verified</span>
                    </div>
                    <h3 class="font-bold text-gray-900 mb-2">Chất lượng đảm bảo</h3>
                    <p class="text-sm text-gray-600">100% trái cây tươi ngon, nhập khẩu chính ngạch</p>
                </div>
                
                <div class="bg-white p-6 rounded-xl shadow-sm hover:shadow-md transition text-center">
                    <div class="w-16 h-16 bg-green-100 rounded-full flex items-center justify-center mx-auto mb-4">
                        <span class="material-icons-outlined text-primary text-3xl">local_shipping</span>
                    </div>
                    <h3 class="font-bold text-gray-900 mb-2">Giao hàng nhanh</h3>
                    <p class="text-sm text-gray-600">Miễn phí ship cho đơn hàng từ 200.000đ</p>
                </div>
                
                <div class="bg-white p-6 rounded-xl shadow-sm hover:shadow-md transition text-center">
                    <div class="w-16 h-16 bg-green-100 rounded-full flex items-center justify-center mx-auto mb-4">
                        <span class="material-icons-outlined text-primary text-3xl">support_agent</span>
                    </div>
                    <h3 class="font-bold text-gray-900 mb-2">Hỗ trợ 24/7</h3>
                    <p class="text-sm text-gray-600">Đội ngũ tư vấn nhiệt tình, chuyên nghiệp</p>
                </div>
                
                <div class="bg-white p-6 rounded-xl shadow-sm hover:shadow-md transition text-center">
                    <div class="w-16 h-16 bg-green-100 rounded-full flex items-center justify-center mx-auto mb-4">
                        <span class="material-icons-outlined text-primary text-3xl">autorenew</span>
                    </div>
                    <h3 class="font-bold text-gray-900 mb-2">Đổi trả dễ dàng</h3>
                    <p class="text-sm text-gray-600">Chính sách đổi trả linh hoạt trong 7 ngày</p>
                </div>
            </div>
        </div>
    </div>

    <!-- FAQ Section -->
    <div class="py-16 bg-white">
        <div class="max-w-screen-xl mx-auto px-4">
            <div class="text-center mb-12">
                <h2 class="text-3xl font-bold text-gray-900 mb-4">Câu hỏi thường gặp</h2>
                <p class="text-gray-600">Những thông tin hữu ích dành cho bạn</p>
            </div>
            
            <div class="max-w-4xl mx-auto">
                <div class="faq-item">
                    <div class="faq-question" onclick="toggleFAQ(this)">
                        <span>Các sản phẩm được bán trên trang web có phải là trái cây tươi ngon không?</span>
                        <span class="material-icons-outlined faq-icon">expand_more</span>
                    </div>
                    <div class="faq-answer">
                        <div class="faq-answer-content">
                            Chúng tôi cam kết chỉ cung cấp trái cây tươi ngon và chất lượng cao nhất. Chúng tôi chọn lựa 
                            kỹ càng và thu hoạch trái cây tại thời điểm tối ưu để đảm bảo hương vị tươi ngon và giữ được 
                            giá trị dinh dưỡng.
                        </div>
                    </div>
                </div>
                
                <div class="faq-item">
                    <div class="faq-question" onclick="toggleFAQ(this)">
                        <span>Làm thế nào để biết trái cây được trồng và thu hoạch một cách bền vững?</span>
                        <span class="material-icons-outlined faq-icon">expand_more</span>
                    </div>
                    <div class="faq-answer">
                        <div class="faq-answer-content">
                            Chúng tôi coi trọng việc trồng trọt bền vững và hỗ trợ cộng đồng nông dân địa phương. 
                            Chúng tôi làm việc với các nhà cung cấp có uy tín và tuân thủ các tiêu chuẩn trồng trọt 
                            và thu hoạch bền vững để đảm bảo sự bảo vệ môi trường và sức khỏe của người trồng.
                        </div>
                    </div>
                </div>
                
                <div class="faq-item">
                    <div class="faq-question" onclick="toggleFAQ(this)">
                        <span>Làm thế nào để các sản phẩm được vận chuyển và bảo quản một cách an toàn?</span>
                        <span class="material-icons-outlined faq-icon">expand_more</span>
                    </div>
                    <div class="faq-answer">
                        <div class="faq-answer-content">
                            Chúng tôi đảm bảo rằng hàng hóa sẽ được đóng gói cẩn thận để giữ cho trái cây tươi ngon 
                            và không bị hư hỏng trong quá trình vận chuyển. Chúng tôi sử dụng các biện pháp bảo quản 
                            phù hợp và chọn lựa các phương pháp giao hàng nhanh chóng để đảm bảo rằng sản phẩm sẽ 
                            đến tay bạn trong tình trạng tốt nhất.
                        </div>
                    </div>
                </div>
                
                <div class="faq-item">
                    <div class="faq-question" onclick="toggleFAQ(this)">
                        <span>Có những loại trái cây nào được cung cấp?</span>
                        <span class="material-icons-outlined faq-icon">expand_more</span>
                    </div>
                    <div class="faq-answer">
                        <div class="faq-answer-content">
                            Chúng tôi cung cấp một loạt các loại trái cây tươi ngon. Từ những loại thông dụng như táo, 
                            cam, nho đến những loại đặc biệt như măng cụt, sầu riêng, quả lựu. Chúng tôi cũng có các 
                            sản phẩm chế biến từ trái cây như sinh tố, nước ép, mứt và nhiều hơn nữa.
                        </div>
                    </div>
                </div>
                
                <div class="faq-item">
                    <div class="faq-question" onclick="toggleFAQ(this)">
                        <span>Đặt hàng như thế nào và có giao hàng tận nơi không?</span>
                        <span class="material-icons-outlined faq-icon">expand_more</span>
                    </div>
                    <div class="faq-answer">
                        <div class="faq-answer-content">
                            Bạn có thể đặt hàng trực tuyến thông qua trang web của chúng tôi. Chúng tôi cung cấp dịch vụ 
                            giao hàng tận nơi để đảm bảo rằng sản phẩm sẽ đến tay bạn một cách thuận tiện và an toàn.
                        </div>
                    </div>
                </div>
                
                <div class="faq-item">
                    <div class="faq-question" onclick="toggleFAQ(this)">
                        <span>Nếu có bất kỳ câu hỏi hoặc yêu cầu đặc biệt, tôi có thể liên hệ với ai?</span>
                        <span class="material-icons-outlined faq-icon">expand_more</span>
                    </div>
                    <div class="faq-answer">
                        <div class="faq-answer-content">
                            Chúng tôi luôn sẵn sàng lắng nghe và giúp đỡ bạn. Bạn có thể liên hệ với đội ngũ chăm sóc 
                            khách hàng thông qua số điện thoại hoặc email được cung cấp trên trang web của chúng tôi. 
                            Chúng tôi sẽ cố gắng giải đáp mọi câu hỏi và đáp ứng yêu cầu của bạn một cách nhanh chóng 
                            và tận tâm.
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Working Hours & Contact -->
    <div class="py-16 bg-gray-50">
        <div class="max-w-screen-xl mx-auto px-4">
            <div class="grid md:grid-cols-2 gap-8">
                <!-- Working Hours -->
                <div class="bg-white rounded-xl shadow-sm p-8">
                    <h3 class="text-2xl font-bold text-gray-900 mb-6 flex items-center gap-3">
                        <span class="material-icons-outlined text-primary">schedule</span>
                        Giờ làm việc
                    </h3>
                    <table class="hours-table">
                        <tr>
                            <td>Thứ hai:</td>
                            <td>09:00 - 18:00</td>
                        </tr>
                        <tr>
                            <td>Thứ ba:</td>
                            <td>09:00 - 18:00</td>
                        </tr>
                        <tr>
                            <td>Thứ tư:</td>
                            <td>09:00 - 18:00</td>
                        </tr>
                        <tr>
                            <td>Thứ năm:</td>
                            <td>09:00 - 18:00</td>
                        </tr>
                        <tr>
                            <td>Thứ sáu:</td>
                            <td>09:00 - 18:00</td>
                        </tr>
                        <tr>
                            <td>Thứ bảy:</td>
                            <td class="text-red-500">Đóng cửa</td>
                        </tr>
                        <tr>
                            <td>Chủ nhật:</td>
                            <td class="text-red-500">Đóng cửa</td>
                        </tr>
                    </table>
                </div>
                
                <!-- Contact Support -->
                <div class="bg-primary rounded-xl shadow-sm p-8 text-white">
                    <h3 class="text-2xl font-bold mb-6 flex items-center gap-3">
                        <span class="material-icons-outlined">headset_mic</span>
                        Hỗ trợ 24/7
                    </h3>
                    <p class="mb-6 text-green-50">
                        Đội ngũ chăm sóc khách hàng của chúng tôi luôn sẵn sàng hỗ trợ bạn bất cứ lúc nào.
                    </p>
                    
                    <div class="space-y-4">
                        <div class="flex items-center gap-4 bg-white/10 p-4 rounded-lg">
                            <span class="material-icons-outlined text-3xl">phone_in_talk</span>
                            <div>
                                <div class="text-sm text-green-100">Hotline</div>
                                <a href="tel:19001234" class="text-lg font-bold hover:underline" style="text-decoration: none;">1900 1234</a>
                            </div>
                        </div>
                        
                        <div class="flex items-center gap-4 bg-white/10 p-4 rounded-lg">
                            <span class="material-icons-outlined text-3xl">mail</span>
                            <div>
                                <div class="text-sm text-green-100">Email</div>
                                <a href="mailto:support@monafruit.com" class="text-lg font-bold hover:underline" style="text-decoration: none;">support@monafruit.com</a>
                            </div>
                        </div>
                        
                        <div class="flex items-center gap-4 bg-white/10 p-4 rounded-lg">
                            <span class="material-icons-outlined text-3xl">location_on</span>
                            <div>
                                <div class="text-sm text-green-100">Địa chỉ</div>
                                <div class="font-semibold">123 Nguyễn Văn Linh, Q. Hải Châu, TP. Đà Nẵng</div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        function toggleFAQ(element) {
            const answer = element.nextElementSibling;
            const icon = element.querySelector('.faq-icon');
            
            // Close all other FAQs
            document.querySelectorAll('.faq-answer').forEach(item => {
                if (item !== answer) {
                    item.classList.remove('active');
                }
            });
            
            document.querySelectorAll('.faq-question').forEach(item => {
                if (item !== element) {
                    item.classList.remove('active');
                    item.querySelector('.faq-icon').classList.remove('active');
                }
            });
            
            // Toggle current FAQ
            answer.classList.toggle('active');
            element.classList.toggle('active');
            icon.classList.toggle('active');
        }
    </script>
</asp:Content>