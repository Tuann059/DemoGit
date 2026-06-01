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
                    Response.Redirect("TrangChu.aspx"); // Hoặc trang Admin tùy logic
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
                return;
            }

            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();

                    // 2. Query kiểm tra Email và Mật khẩu
                    // Lấy thêm Role_ID để biết là Admin hay Khách hàng
                    string query = "SELECT user_id, HoVaTen, vt_id FROM Users WHERE Email = @Email AND MatKhau = @MatKhau";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Email", email);
                        cmd.Parameters.AddWithValue("@MatKhau", matKhau);

                        SqlDataReader reader = cmd.ExecuteReader();

                        if (reader.Read())
                        {
                            // 3. Lưu thông tin vào Session (Phiên làm việc)
                            Session["UserID"] = reader["user_id"].ToString();
                            Session["UserName"] = reader["HoVaTen"].ToString();
                            Session["RoleID"] = reader["vt_id"].ToString();

                            // 4. Kiểm tra phân quyền để chuyển hướng
                            int roleId = Convert.ToInt32(reader["vt_id"]);

                            if (roleId == 2) // 1 là Admin
                            {
                                Response.Redirect("~/View/admin/ThongKeBaoCao.aspx");
                            }
                            else
                            {
                                Response.Redirect("~/View/khach_hang/TrangChu.aspx");
                            }
                        }
                        else
                        {
                            lblLoi.Text = "Tên đăng nhập hoặc mật khẩu không chính xác.";
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblLoi.Text = "Lỗi hệ thống: " + ex.Message;
            }
        }
    }
}