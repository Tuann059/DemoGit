using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;

// SỬA: Đổi namespace từ 'khach_vang_lai' thành 'khach_hang' cho khớp với Inherits
namespace MonaFruit.View.khach_hang
{
    public partial class LienHe : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnGui_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string hoTen = txtHoTen.Text.Trim();
                string sdt = txtSDT.Text.Trim();
                string email = txtEmail.Text.Trim();
                string noiDung = txtNoiDung.Text.Trim();

                if (SaveContactToDB(hoTen, sdt, email, noiDung))
                {
                    ShowMessage("Cảm ơn bạn! Chúng tôi đã nhận được thông tin và sẽ phản hồi sớm nhất.", true);
                    ClearForm();
                }
                else
                {
                    ShowMessage("Có lỗi xảy ra khi gửi yêu cầu. Vui lòng thử lại sau.", false);
                }
            }
        }

        private bool SaveContactToDB(string hoTen, string sdt, string email, string noiDung)
        {
            try
            {
                string connStr = ConfigurationManager.ConnectionStrings["MyConnectionString"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    // Đảm bảo bảng LienHe đã có trong database
                    string sql = @"INSERT INTO LienHe (HoTen, SDT, Email, NoiDung, NgayGui, TrangThai) 
                                   VALUES (@HoTen, @SDT, @Email, @NoiDung, GETDATE(), 0)";

                    using (SqlCommand cmd = new SqlCommand(sql, conn))
                    {
                        cmd.Parameters.AddWithValue("@HoTen", hoTen);
                        cmd.Parameters.AddWithValue("@SDT", sdt);
                        cmd.Parameters.AddWithValue("@Email", string.IsNullOrEmpty(email) ? (object)DBNull.Value : email);
                        cmd.Parameters.AddWithValue("@NoiDung", noiDung);

                        conn.Open();
                        cmd.ExecuteNonQuery();
                    }
                }
                return true;
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Lỗi lưu liên hệ: " + ex.Message);
                return false;
            }
        }

        private void ShowMessage(string msg, bool isSuccess)
        {
            lblMessage.Text = msg;
            lblMessage.Visible = true;
            if (isSuccess)
            {
                lblMessage.CssClass = "block p-4 rounded-lg text-center text-sm font-medium mt-4 bg-green-100 text-green-700 border border-green-200";
            }
            else
            {
                lblMessage.CssClass = "block p-4 rounded-lg text-center text-sm font-medium mt-4 bg-red-100 text-red-700 border border-red-200";
            }
        }

        private void ClearForm()
        {
            txtHoTen.Text = "";
            txtSDT.Text = "";
            txtEmail.Text = "";
            txtNoiDung.Text = "";
        }
    }
}