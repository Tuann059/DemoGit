using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MonaFruit.View.khach_hang
{
    public partial class DangNhap : System.Web.UI.Page
    {
        string connectionString = ConfigurationManager.ConnectionStrings["MyConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Nếu đã đăng nhập rồi thì chuyển hướng luôn (tránh đăng nhập lại)
                if (Session["UserID"] != null)
                {
                    // Kiểm tra role để chuyển đúng trang
                    int roleId = Session["RoleID"] != null ? Convert.ToInt32(Session["RoleID"]) : 0;
                    if (roleId == 2) // Admin
                    {
                        Response.Redirect("~/View/admin/ThongKeBaoCao.aspx");
                    }
                    else // Khách hàng
                    {
                        Response.Redirect("TrangChu.aspx");
                    }
                }

                // ✅ HIỂN thị thông báo nếu được redirect từ trang thanh toán
                if (Request.QueryString["msg"] == "require_login")
                {
                    lblLoi.Text = "⚠️ Bạn cần đăng nhập để đặt hàng!";
                    lblLoi.CssClass = "text-yellow-600 bg-yellow-50 border border-yellow-200 text-sm text-center block mt-2 p-3 rounded";
                }
            }
        }

        protected void btnDangNhap_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            string matKhau = txtMatKhau.Text.Trim();

            // 1. Kiểm tra rỗng
            if (string.IsNullOrEmpty(email) || string.IsNullOrEmpty(matKhau))
            {
                lblLoi.Text = "Vui lòng nhập Email và Mật khẩu.";
                lblLoi.CssClass = "text-red-500 text-sm text-center block mt-2";
                return;
            }

            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();

                    // 2. Query kiểm tra Email và Mật khẩu
                    string query = "SELECT user_id, HoVaTen, vt_id FROM Users WHERE Email = @Email AND MatKhau = @MatKhau";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Email", email);
                        cmd.Parameters.AddWithValue("@MatKhau", matKhau);
                        SqlDataReader reader = cmd.ExecuteReader();

                        if (reader.Read())
                        {
                            // 3. ✅ Lưu thông tin vào Session
                            Session["UserID"] = reader["user_id"].ToString();
                            Session["UserName"] = reader["HoVaTen"].ToString();
                            Session["RoleID"] = reader["vt_id"].ToString();

                            int roleId = Convert.ToInt32(reader["vt_id"]);

                            // 4. ✅ CHỈ redirect về ReturnUrl nếu:
                            //    - Có ReturnUrl (bị chặn từ trang thanh toán)
                            //    - VÀ là khách hàng (không phải admin)
                            //    - VÀ ReturnUrl là trang ThanhToan
                            string returnUrl = Session["ReturnUrl"] as string;
                            if (!string.IsNullOrEmpty(returnUrl) &&
                                roleId != 2 &&
                                returnUrl.Contains("ThanhToan.aspx"))
                            {
                                Session["ReturnUrl"] = null; // Xóa sau khi dùng
                                Response.Redirect(returnUrl);
                                return;
                            }

                            // 5. ✅ Đăng nhập bình thường -> về trang mặc định
                            Session["ReturnUrl"] = null; // Xóa ReturnUrl

                            if (roleId == 2) // Admin
                            {
                                Response.Redirect("~/View/admin/ThongKeBaoCao.aspx");
                            }
                            else // Khách hàng -> VỀ TRANG CHỦ
                            {
                                Response.Redirect("TrangChu.aspx");
                            }
                        }
                        else
                        {
                            // ❌ Đăng nhập thất bại
                            lblLoi.Text = "Email hoặc mật khẩu không chính xác.";
                            lblLoi.CssClass = "text-red-500 text-sm text-center block mt-2";
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblLoi.Text = "Lỗi hệ thống: " + ex.Message;
                lblLoi.CssClass = "text-red-500 text-sm text-center block mt-2";
            }
        }
    }
}