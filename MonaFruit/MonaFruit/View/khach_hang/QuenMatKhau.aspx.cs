using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Net;
using System.Net.Mail;
using System.Security.Cryptography;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MonaFruit.View.khach_hang
{
    public partial class QuenMatKhau : System.Web.UI.Page
    {
        string connectionString = ConfigurationManager.ConnectionStrings["MyConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
        }

        // --- BƯỚC 1: GỬI MÃ OTP ---
        protected void btnGuiOTP_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();

            // 1. Kiểm tra email có tồn tại trong hệ thống không
            if (!CheckEmailExists(email))
            {
                ShowNotification("Email này chưa được đăng ký!", false);
                return;
            }

            // 2. Tạo mã OTP ngẫu nhiên (6 số)
            string otp = new Random().Next(100000, 999999).ToString();

            // 3. Lưu OTP vào Database
            if (SaveOTPToDatabase(email, otp))
            {
                // 4. Gửi Email (Cần cấu hình SMTP)
                if (SendEmail(email, otp))
                {
                    // Chuyển sang View 2
                    litEmailSent.Text = email;
                    mvQuenMatKhau.ActiveViewIndex = 1;
                    ShowNotification("Đã gửi mã OTP. Vui lòng kiểm tra email!", true);
                }
                else
                {
                    ShowNotification("Lỗi gửi email. Vui lòng thử lại sau.", false);
                }
            }
        }

        // --- BƯỚC 2: XÁC THỰC & ĐỔI MẬT KHẨU ---
        protected void btnDoiMatKhau_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            string otpInput = txtOTP.Text.Trim();
            string newPass = txtMatKhauMoi.Text.Trim();

            // 1. Kiểm tra OTP
            if (VerifyOTP(email, otpInput))
            {
                // 2. Đổi mật khẩu
                if (UpdatePassword(email, newPass))
                {
                    // Thành công -> Chuyển về đăng nhập
                    Response.Write("<script>alert('Đổi mật khẩu thành công!'); window.location='DangNhap.aspx';</script>");
                }
                else
                {
                    ShowNotification("Lỗi cập nhật mật khẩu.", false);
                }
            }
            else
            {
                ShowNotification("Mã OTP không đúng hoặc đã hết hạn!", false);
            }
        }

        #region Helper Methods (Database & Email)

        private bool CheckEmailExists(string email)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Users WHERE Email = @Email", conn);
                    cmd.Parameters.AddWithValue("@Email", email);
                    int count = (int)cmd.ExecuteScalar();
                    return count > 0;
                }
            }
            catch { return false; }
        }

        private bool SaveOTPToDatabase(string email, string otp)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    // Xóa OTP cũ của email này (nếu có)
                    SqlCommand cmdDel = new SqlCommand("DELETE FROM QuenMatKhau WHERE Email = @Email", conn);
                    cmdDel.Parameters.AddWithValue("@Email", email);
                    cmdDel.ExecuteNonQuery();

                    // Thêm OTP mới (Hết hạn sau 5 phút)
                    string query = "INSERT INTO QuenMatKhau (Email, OTP, ThoiGianHetHan) VALUES (@Email, @OTP, DATEADD(minute, 5, GETDATE()))";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@OTP", otp);
                    cmd.ExecuteNonQuery();
                    return true;
                }
            }
            catch { return false; }
        }

        private bool VerifyOTP(string email, string otp)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    string query = "SELECT COUNT(*) FROM QuenMatKhau WHERE Email = @Email AND OTP = @OTP AND ThoiGianHetHan > GETDATE()";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@OTP", otp);
                    int count = (int)cmd.ExecuteScalar();
                    return count > 0;
                }
            }
            catch { return false; }
        }

        private bool UpdatePassword(string email, string newPass)
        {
            try
            {
                // Hash mật khẩu (SHA256) để bảo mật
                //string hashedPassword = HashPassword(newPass);

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    // Cập nhật pass mới
                    SqlCommand cmd = new SqlCommand("UPDATE Users SET MatKhau = @Pass WHERE Email = @Email", conn);
                    cmd.Parameters.AddWithValue("@Pass", newPass);
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.ExecuteNonQuery();

                    // Xóa OTP đã dùng
                    SqlCommand cmdDel = new SqlCommand("DELETE FROM QuenMatKhau WHERE Email = @Email", conn);
                    cmdDel.Parameters.AddWithValue("@Email", email);
                    cmdDel.ExecuteNonQuery();

                    return true;
                }
            }
            catch { return false; }
        }

        private bool SendEmail(string toEmail, string otp)
        {
            try
            {
                // --- CẤU HÌNH EMAIL CỦA BẠN TẠI ĐÂY ---
                string fromEmail = "hovansi2004@gmail.com";
                string password = "jahg uvyk dhww wazu";

                MailMessage mail = new MailMessage();
                mail.To.Add(toEmail);
                mail.From = new MailAddress(fromEmail, "MonaFruit Support");
                mail.Subject = "Mã xác thực đặt lại mật khẩu - MonaFruit";
                mail.Body = $@"
                    <div style='font-family: Arial, sans-serif; padding: 20px; border: 1px solid #eee; border-radius: 10px;'>
                        <h2 style='color: #4CAF50;'>Yêu cầu đặt lại mật khẩu</h2>
                        <p>Xin chào,</p>
                        <p>Bạn vừa yêu cầu đặt lại mật khẩu cho tài khoản MonaFruit.</p>
                        <p>Mã xác thực (OTP) của bạn là:</p>
                        <h1 style='background: #f4f4f4; padding: 10px; text-align: center; letter-spacing: 5px; color: #333;'>{otp}</h1>
                        <p>Mã này có hiệu lực trong 5 phút. Vui lòng không chia sẻ mã này cho bất kỳ ai.</p>
                    </div>";
                mail.IsBodyHtml = true;

                SmtpClient smtp = new SmtpClient("smtp.gmail.com", 587); // Nếu dùng Gmail
                smtp.EnableSsl = true;
                smtp.Credentials = new NetworkCredential(fromEmail, password);
                smtp.Send(mail);
                return true;
            }
            catch (Exception ex)
            {
                // Ghi log lỗi để debug: ex.Message
                return false;
            }
        }

        private string HashPassword(string password)
        {
            using (SHA256 sha256 = SHA256.Create())
            {
                byte[] bytes = sha256.ComputeHash(Encoding.UTF8.GetBytes(password));
                StringBuilder builder = new StringBuilder();
                for (int i = 0; i < bytes.Length; i++)
                {
                    builder.Append(bytes[i].ToString("x2"));
                }
                return builder.ToString();
            }
        }

        private void ShowNotification(string msg, bool success)
        {
            lblMessage.Visible = true;
            lblMessage.Text = msg;
            // Xanh nếu thành công, Đỏ nếu lỗi
            lblMessage.CssClass = success
                ? "block mb-4 p-3 rounded-lg text-sm text-center font-medium bg-green-100 text-green-700 border border-green-200"
                : "block mb-4 p-3 rounded-lg text-sm text-center font-medium bg-red-100 text-red-700 border border-red-200";
        }

        #endregion
    }
}