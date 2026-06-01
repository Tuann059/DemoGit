using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace MonaFruit.View.khach_hang
{
    public partial class TrangChu : System.Web.UI.Page
    {
        string connectionString = ConfigurationManager.ConnectionStrings["MyConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadSanPhamChatLuong();
                LoadSanPhamBanChay();
            }
        }

        // 1. Sản phẩm Mới
        private void LoadSanPhamChatLuong()
        {
            // SỬA LỖI: Thêm LEFT JOIN NguonGocSp để lấy TenNongTrai
            string query = @"
                SELECT TOP 8 
                    s.sp_id, 
                    s.TieuDe, 
                    s.Gia, 
                    s.HinhAnh, 
                    s.SoLuong, 
                    ISNULL(n.TenNongTrai, N'Nông trại MonaFruit') as TenNongTrai
                FROM SanPham s
                LEFT JOIN NguonGocSp n ON s.sp_id = n.sp_id
                ORDER BY s.sp_id DESC";

            DataTable dt = GetData(query);
            if (dt.Rows.Count > 0)
            {
                rptSanPham.DataSource = dt;
                rptSanPham.DataBind();
            }
        }

        // 2. Sản phẩm Bán chạy
        private void LoadSanPhamBanChay()
        {
            // SỬA LỖI: Thêm LEFT JOIN tương tự
            string query = @"
                SELECT TOP 4 
                    s.sp_id, 
                    s.TieuDe, 
                    s.Gia, 
                    s.HinhAnh, 
                    s.SoLuong, 
                    ISNULL(n.TenNongTrai, N'Nông trại MonaFruit') as TenNongTrai
                FROM SanPham s
                LEFT JOIN NguonGocSp n ON s.sp_id = n.sp_id
                ORDER BY s.SoLuong DESC";

            DataTable dt = GetData(query);
            if (dt.Rows.Count > 0)
            {
                rptSanPhamBanChay.DataSource = dt;
                rptSanPhamBanChay.DataBind();
            }
        }

        private DataTable GetData(string query)
        {
            DataTable dt = new DataTable();
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            da.Fill(dt);
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Thay Debug.WriteLine bằng Response.Write để hiện lỗi lên màn hình nếu có
                // Giúp bạn biết ngay database đang bị lỗi gì (sai tên cột, sai kết nối...)
                Response.Write($"<script>console.log('Lỗi SQL: {ex.Message}'); alert('Lỗi tải dữ liệu: {ex.Message}');</script>");
            }
            return dt;
        }
    }
}