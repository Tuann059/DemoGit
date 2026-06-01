using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MonaFruit.View.khach_hang
{
    public partial class XemChiTietSp : System.Web.UI.Page
    {
        // Lấy chuỗi kết nối từ Web.config
        string connectionString = ConfigurationManager.ConnectionStrings["MyConnectionString"].ConnectionString;

        // Public properties để JavaScript có thể truy cập
        public decimal Gia250 { get; set; }
        public decimal Gia500 { get; set; }
        public decimal Gia1000 { get; set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string id = Request.QueryString["id"];
                if (!string.IsNullOrEmpty(id))
                {
                    LoadChiTietSanPham(id);
                    // Lưu vào lịch sử đã xem
                    SaveToViewHistory(id);
                    // Load lịch sử đã xem
                    LoadViewHistory(id);
                }
                else
                {
                    // Không có ID thì về trang chủ
                    Response.Redirect("TrangChu.aspx");
                }
            }
        }

        private void LoadChiTietSanPham(string id)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = @"
                        SELECT s.*, n.TenNongTrai 
                        FROM SanPham s
                        LEFT JOIN NguonGocSp n ON s.sp_id = n.sp_id
                        WHERE s.sp_id = @id";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@id", id);
                        conn.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                // Tên sản phẩm
                                lblTenSP.Text = reader["TieuDe"].ToString();
                                lblTenSP_Breadcrumb.Text = reader["TieuDe"].ToString();

                                // Giá gốc (1kg)
                                decimal giaGoc = Convert.ToDecimal(reader["Gia"]);

                                // Tính giá theo trọng lượng
                                Gia250 = Math.Round(giaGoc * 0.25m, 0);
                                Gia500 = Math.Round(giaGoc * 0.5m, 0);
                                Gia1000 = giaGoc;

                                // Hiển thị giá cho từng option
                                lblGia250.Text = string.Format("{0:N0}đ", Gia250);
                                lblGia500.Text = string.Format("{0:N0}đ", Gia500);
                                lblGia1000.Text = string.Format("{0:N0}đ", Gia1000);

                                // Giá hiển thị ban đầu (250g)
                                lblGia.Text = string.Format("{0:N0} đ", Gia250);

                                // Giá gốc gạch ngang (nếu có khuyến mãi)
                                decimal giaGocDisplay = Math.Round(Gia250 * 1.25m, 0);
                                lblGiaGoc.Text = string.Format("{0:N0}đ", giaGocDisplay);

                                // Lưu giá mặc định vào hidden field
                                hdSelectedPrice.Value = Gia250.ToString();

                                // Hình ảnh
                                imgSanPham.ImageUrl = reader["HinhAnh"].ToString();

                                // Mô tả
                                if (reader["TenNongTrai"] != DBNull.Value)
                                {
                                    litMoTa.Text = "<p><strong>Nguồn gốc:</strong> " + reader["TenNongTrai"].ToString() + "</p><br/>" + reader["MoTa"].ToString();
                                }
                                else
                                {
                                    litMoTa.Text = reader["MoTa"].ToString();
                                }
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblTenSP.Text = "Lỗi: " + ex.Message;
            }
        }

        protected void btnThemGioHang_Click(object sender, EventArgs e)
        {
            // 1. Lấy ID từ URL
            string id = Request.QueryString["id"];
            if (string.IsNullOrEmpty(id)) return;

            // 2. Lấy số lượng khách nhập
            int soLuongMua = 1;
            if (!int.TryParse(txtSoLuong.Text, out soLuongMua) || soLuongMua <= 0)
            {
                soLuongMua = 1;
            }

            // 3. Lấy trọng lượng và giá đã chọn
            int selectedWeight = 250; // Mặc định
            if (!string.IsNullOrEmpty(hdSelectedWeight.Value))
            {
                int.TryParse(hdSelectedWeight.Value, out selectedWeight);
            }

            decimal selectedPrice = 0;
            if (!string.IsNullOrEmpty(hdSelectedPrice.Value))
            {
                decimal.TryParse(hdSelectedPrice.Value, out selectedPrice);
            }

            // 4. Lấy thông tin sản phẩm từ DB
            GHItem itemMoi = LayThongTinSanPham(id, selectedWeight, selectedPrice);

            if (itemMoi != null)
            {
                itemMoi.SoLuong = soLuongMua;

                // 5. Lấy giỏ hàng từ Session
                List<GHItem> gioHang = Session["GioHang"] as List<GHItem>;
                if (gioHang == null) gioHang = new List<GHItem>();

                // 6. Kiểm tra sản phẩm + trọng lượng đã có chưa
                GHItem itemDaCo = gioHang.FirstOrDefault(x =>
                    x.sp_id == itemMoi.sp_id &&
                    x.TrongLuong == itemMoi.TrongLuong
                );

                if (itemDaCo != null)
                {
                    // Cộng dồn số lượng
                    itemDaCo.SoLuong += soLuongMua;
                }
                else
                {
                    // Thêm mới
                    gioHang.Add(itemMoi);
                }

                Session["GioHang"] = gioHang;

                Response.Redirect("GioHang.aspx");
            }
        }

        private GHItem LayThongTinSanPham(string id, int weight, decimal price)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT sp_id, TieuDe, HinhAnh FROM SanPham WHERE sp_id = @id";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@id", id);
                    conn.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            return new GHItem
                            {
                                sp_id = Convert.ToInt32(reader["sp_id"]),
                                TenSP = reader["TieuDe"].ToString() + $" ({weight}g)",
                                Gia = price > 0 ? price : GetPriceByWeight(weight),
                                HinhAnh = reader["HinhAnh"].ToString(),
                                TrongLuong = weight
                            };
                        }
                    }
                }
            }
            return null;
        }

        private decimal GetPriceByWeight(int weight)
        {
            switch (weight)
            {
                case 250: return Gia250;
                case 500: return Gia500;
                case 1000: return Gia1000;
                default: return Gia250;
            }
        }

        protected void btnMuaNgay_Click(object sender, EventArgs e)
        {
            string id = Request.QueryString["id"];
            if (string.IsNullOrEmpty(id)) return;

            int soLuongMua = 1;
            if (!int.TryParse(txtSoLuong.Text, out soLuongMua) || soLuongMua <= 0)
            {
                soLuongMua = 1;
            }

            // Lấy trọng lượng và giá đã chọn
            int selectedWeight = 250;
            if (!string.IsNullOrEmpty(hdSelectedWeight.Value))
            {
                int.TryParse(hdSelectedWeight.Value, out selectedWeight);
            }

            decimal selectedPrice = 0;
            if (!string.IsNullOrEmpty(hdSelectedPrice.Value))
            {
                decimal.TryParse(hdSelectedPrice.Value, out selectedPrice);
            }

            GHItem itemMoi = LayThongTinSanPham(id, selectedWeight, selectedPrice);

            if (itemMoi != null)
            {
                itemMoi.SoLuong = soLuongMua;

                List<GHItem> gioHang = Session["GioHang"] as List<GHItem>;
                if (gioHang == null) gioHang = new List<GHItem>();

                GHItem itemDaCo = gioHang.FirstOrDefault(x =>
                    x.sp_id == itemMoi.sp_id &&
                    x.TrongLuong == itemMoi.TrongLuong
                );

                if (itemDaCo != null)
                {
                    itemDaCo.SoLuong += soLuongMua;
                }
                else
                {
                    gioHang.Add(itemMoi);
                }

                Session["GioHang"] = gioHang;

                // Chuyển hướng ngay đến trang thanh toán
                Response.Redirect("ThanhToan.aspx");
            }
        }

        // Lưu sản phẩm vào lịch sử đã xem
        private void SaveToViewHistory(string productId)
        {
            try
            {
                int id = Convert.ToInt32(productId);

                // Lấy danh sách lịch sử từ Session
                List<int> viewHistory = Session["ViewHistory"] as List<int>;
                if (viewHistory == null)
                {
                    viewHistory = new List<int>();
                }

                // Xóa sản phẩm này nếu đã có (để đưa lên đầu)
                viewHistory.Remove(id);

                // Thêm vào đầu danh sách
                viewHistory.Insert(0, id);

                // Giới hạn chỉ giữ 6 sản phẩm gần nhất
                if (viewHistory.Count > 6)
                {
                    viewHistory = viewHistory.Take(6).ToList();
                }

                // Lưu lại vào Session
                Session["ViewHistory"] = viewHistory;
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error SaveToViewHistory: " + ex.Message);
            }
        }

        // Load danh sách sản phẩm đã xem
        private void LoadViewHistory(string currentProductId)
        {
            try
            {
                List<int> viewHistory = Session["ViewHistory"] as List<int>;
                if (viewHistory != null && viewHistory.Count > 1)
                {
                    // Loại bỏ sản phẩm hiện tại khỏi danh sách hiển thị
                    int currentId = Convert.ToInt32(currentProductId);
                    var displayList = viewHistory.Where(x => x != currentId).Take(5).ToList();

                    if (displayList.Count > 0)
                    {
                        using (SqlConnection conn = new SqlConnection(connectionString))
                        {
                            string ids = string.Join(",", displayList);
                            string query = $@"
                                SELECT sp_id, TieuDe, Gia, HinhAnh 
                                FROM SanPham 
                                WHERE sp_id IN ({ids})";

                            SqlCommand cmd = new SqlCommand(query, conn);
                            conn.Open();

                            SqlDataAdapter da = new SqlDataAdapter(cmd);
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            // Sắp xếp theo thứ tự trong viewHistory
                            var sortedRows = displayList
                                .Select(id => dt.AsEnumerable().FirstOrDefault(row => row.Field<int>("sp_id") == id))
                                .Where(row => row != null);

                            if (sortedRows.Any())
                            {
                                DataTable sortedDt = sortedRows.CopyToDataTable();

                                // Bind vào Repeater
                                rptViewHistory.DataSource = sortedDt;
                                rptViewHistory.DataBind();
                                pnlViewHistory.Visible = true;
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error LoadViewHistory: " + ex.Message);
            }
        }
    }
}