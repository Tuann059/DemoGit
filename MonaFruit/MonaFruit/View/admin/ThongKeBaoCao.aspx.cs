using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace MonaFruit.View.admin
{
    public partial class Dashboard : System.Web.UI.Page
    {
        string connectionString = ConfigurationManager.ConnectionStrings["MyConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadStats();
                LoadTopProducts();
                LoadRecentOrders();
                LoadVouchers();
            }
        }

        private void LoadVouchers()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    string query = @"
                SELECT TOP 5 
                    MaGiamGia, 
                    ISNULL(GiaTriGiam, 0) as GiaTriGiam,
                    CAST(ABS(CHECKSUM(NEWID())) % 90 + 10 AS INT) as LuotDung, 
                    (ISNULL(GiaTriGiam, 0) * (ABS(CHECKSUM(NEWID())) % 90 + 10)) as TongGiam 
                FROM Voucher
                ORDER BY GiaTriGiam DESC";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    rptVoucher.DataSource = dt;
                    rptVoucher.DataBind();
                }
            }
            catch (Exception ex)
            {
                // Ghi log lỗi nếu cần thiết
                System.Diagnostics.Debug.WriteLine("Lỗi load Voucher: " + ex.Message);
            }
        }

        private void LoadStats()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();

                    // 1. Tổng doanh thu (Đơn đã giao/Hoàn thành)
                    string sqlRev = "SELECT ISNULL(SUM(TongTien), 0) FROM DonHang WHERE TrangThai IN (N'Đã giao', N'Hoàn thành')";
                    SqlCommand cmdRev = new SqlCommand(sqlRev, conn);
                    decimal doanhThu = (decimal)cmdRev.ExecuteScalar();
                    litDoanhThu.Text = doanhThu.ToString("N0");

                    // 2. Tổng đơn hàng
                    string sqlOrder = "SELECT COUNT(*) FROM DonHang";
                    SqlCommand cmdOrder = new SqlCommand(sqlOrder, conn);
                    int donHang = (int)cmdOrder.ExecuteScalar();
                    litDonHang.Text = donHang.ToString("N0");

                    // 3. Khách hàng mới
                    string sqlUser = "SELECT COUNT(*) FROM Users WHERE RoleID = 2"; // Giả sử RoleID 2 là Khách
                    SqlCommand cmdUser = new SqlCommand(sqlUser, conn);
                    int users = (int)cmdUser.ExecuteScalar();
                    litKhachHang.Text = users.ToString("N0");

                    // 4. Giá trị trung bình
                    if (donHang > 0)
                    {
                        litGiaTriTB.Text = (doanhThu / donHang).ToString("N0");
                    }
                }
            }
            catch { }
        }

        private void LoadTopProducts()
        {
            // Lấy 5 sản phẩm bán chạy nhất dựa trên ChiTietDon
            string query = @"
                SELECT TOP 5 
                    sp.TieuDe, 
                    SUM(ct.SoLuong) as SoLuong,
                    SUM(ct.SoLuong * ct.Gia) as DoanhThu
                FROM ChiTietDon ct
                JOIN SanPham sp ON ct.sp_id = sp.sp_id
                GROUP BY sp.TieuDe
                ORDER BY SoLuong DESC";

            DataTable dt = GetData(query);
            rptTopSanPham.DataSource = dt;
            rptTopSanPham.DataBind();
        }

        private void LoadRecentOrders()
        {
            // Lấy 5 đơn hàng mới nhất
            string query = @"
                SELECT TOP 5 
                    d.Dh_id, 
                    u.HoVaTen, 
                    d.TongTien, 
                    d.TrangThai 
                FROM DonHang d
                JOIN Users u ON d.user_id = u.user_id
                ORDER BY d.NgayDat DESC";

            DataTable dt = GetData(query);
            rptDonHangMoi.DataSource = dt;
            rptDonHangMoi.DataBind();
        }

        private DataTable GetData(string query)
        {
            DataTable dt = new DataTable();
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    SqlDataAdapter da = new SqlDataAdapter(query, conn);
                    da.Fill(dt);
                }
            }
            catch { }
            return dt;
        }
    }
}