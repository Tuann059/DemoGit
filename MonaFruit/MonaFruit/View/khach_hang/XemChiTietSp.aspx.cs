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
    public partial class XemChiTietSp : System.Web.UI.Page
    {
        // Lấy chuỗi kết nối từ Web.config
        string connectionString = ConfigurationManager.ConnectionStrings["MyConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string id = Request.QueryString["id"];
                if (!string.IsNullOrEmpty(id))
                {
                    LoadChiTietSanPham(id);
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
                    // SỬA LỖI: Thêm LEFT JOIN để lấy cột TenNongTrai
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
                                lblTenSP.Text = reader["TieuDe"].ToString();
                                lblTenSP_Breadcrumb.Text = reader["TieuDe"].ToString();

                                decimal gia = Convert.ToDecimal(reader["Gia"]);
                                lblGia.Text = string.Format("{0:N0} đ", gia);

                                imgSanPham.ImageUrl = reader["HinhAnh"].ToString();

                                // Bây giờ cột TenNongTrai đã có trong kết quả query
                                if (reader["TenNongTrai"] != DBNull.Value)
                                {
                                    litMoTa.Text = "<b>Nguồn gốc:</b> " + reader["TenNongTrai"].ToString() + "<br/><br/>" + reader["MoTa"].ToString();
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
                lblTenSP.Text = "Lỗi SQL: " + ex.Message;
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

            // 3. Lấy thông tin sản phẩm từ DB
            GHItem itemMoi = LayThongTinSanPham(id);

            if (itemMoi != null)
            {
                itemMoi.SoLuong = soLuongMua;

                // 4. Lấy giỏ hàng từ Session
                List<GHItem> gioHang = Session["GioHang"] as List<GHItem>;
                if (gioHang == null) gioHang = new List<GHItem>();

                // 5. Kiểm tra sản phẩm đã có chưa để cộng dồn
                GHItem itemDaCo = gioHang.FirstOrDefault(x => x.sp_id == itemMoi.sp_id);

                if (itemDaCo != null)
                {
                    itemDaCo.SoLuong += soLuongMua;
                }
                else
                {
                    gioHang.Add(itemMoi);
                }

                Session["GioHang"] = gioHang;

                Response.Redirect("GioHang.aspx");
            }
        }

        private GHItem LayThongTinSanPham(string id)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT sp_id, TieuDe, [Gia], HinhAnh FROM SanPham WHERE sp_id = @id";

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
                                TenSP = reader["TieuDe"].ToString(),
                                Gia = Convert.ToDecimal(reader["Gia"]),
                                HinhAnh = reader["HinhAnh"].ToString()
                            };
                        }
                    }
                }
            }
            return null;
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

            GHItem itemMoi = LayThongTinSanPham(id);

            if (itemMoi != null)
            {
                itemMoi.SoLuong = soLuongMua;

                // 4. Lấy giỏ hàng từ Session
                List<GHItem> gioHang = Session["GioHang"] as List<GHItem>;
                if (gioHang == null) gioHang = new List<GHItem>();

                // 5. Kiểm tra sản phẩm đã có chưa để cộng dồn
                GHItem itemDaCo = gioHang.FirstOrDefault(x => x.sp_id == itemMoi.sp_id);

                if (itemDaCo != null)
                {
                    itemDaCo.SoLuong += soLuongMua;
                }
                else
                {
                    gioHang.Add(itemMoi);
                }

                // 6. Cập nhật Session
                Session["GioHang"] = gioHang;

                // 7. CHUYỂN HƯỚNG NGAY ĐẾN TRANG THANH TOÁN
                Response.Redirect("ThanhToan.aspx");
            }
        }
    }
}