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
    public partial class BaiViet : System.Web.UI.Page
    {
        string strCon = ConfigurationManager.ConnectionStrings["MyConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["id"] != null)
                {
                    int bvId;
                    if (int.TryParse(Request.QueryString["id"], out bvId))
                    {
                        LoadChiTietBaiViet(bvId);
                        LoadBaiVietLienQuan(bvId);
                    }
                }
                else
                {
                    // Nếu không có ID thì load bài mới nhất để tránh lỗi trang trắng
                    LoadBaiVietMoiNhat();
                }
            }
        }

        private void LoadChiTietBaiViet(int id)
        {
            using (SqlConnection con = new SqlConnection(strCon))
            {
                // Query kết hợp bảng BaiViet và SanPham
                // Alias TenSP_LienKet để tránh trùng tên cột TieuDe của bài viết
                string query = @"
                    SELECT bv.*, 
                           sp.TieuDe AS TenSP_LienKet,    
                           sp.Gia AS GiaSP_LienKet,       
                           sp.HinhAnh AS HinhAnhSP, 
                           sp.MoTa AS MoTaSP 
                    FROM BaiViet bv
                    LEFT JOIN SanPham sp ON bv.sp_id = sp.sp_id
                    WHERE bv.bv_id = @id";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@id", id);
                    con.Open();
                    SqlDataReader dr = cmd.ExecuteReader();

                    if (dr.Read())
                    {
                        // --- 1. DỮ LIỆU BÀI VIẾT ---
                        string tieuDe = dr["TieuDe"].ToString();

                        Page.Title = tieuDe;
                        ltrBreadcrumbTitle.Text = tieuDe;
                        ltrTieuDe.Text = tieuDe;
                        ltrMoTaNgan.Text = dr["MoTaNgan"].ToString();

                        // QUAN TRỌNG: Dùng Server.HtmlDecode để hiển thị đúng thẻ HTML từ CKEditor/Summernote
                        ltrNoiDung.Text = Server.HtmlDecode(dr["NoiDung"].ToString());

                        string tacGia = dr["TacGia"] != DBNull.Value ? dr["TacGia"].ToString() : "Admin";
                        ltrTacGia.Text = tacGia;
                        ltrTacGiaSidebar.Text = tacGia;

                        if (dr["NgayDang"] != DBNull.Value)
                        {
                            ltrNgayDang.Text = Convert.ToDateTime(dr["NgayDang"]).ToString("dd/MM/yyyy");
                        }

                        ltrLuotXem.Text = dr["LuotXem"].ToString();
                        imgBaiViet.ImageUrl = dr["HinhAnh"].ToString();
                        imgBaiViet.AlternateText = tieuDe;

                        // Tạo avatar ảo dựa trên tên tác giả (nếu không có avatar thật)
                        string avatarUrl = $"https://ui-avatars.com/api/?name={Server.UrlEncode(tacGia)}&background=random&color=fff";
                        imgAvatarTacGia.ImageUrl = avatarUrl;
                        imgAvatarTacGiaSidebar.ImageUrl = avatarUrl;

                        // --- 2. DỮ LIỆU SẢN PHẨM LIÊN KẾT ---
                        // Kiểm tra xem cột sp_id có dữ liệu không
                        if (dr["sp_id"] != DBNull.Value && !string.IsNullOrEmpty(dr["sp_id"].ToString()))
                        {
                            ViewState["LinkedProductID"] = Convert.ToInt32(dr["sp_id"]);

                            pnlSanPhamLienKet.Visible = true;

                            ltrTenSPLienKet.Text = dr["TenSP_LienKet"].ToString();
                            ltrMoTaSPLienKet.Text = dr["MoTaSP"].ToString();

                            decimal gia = Convert.ToDecimal(dr["GiaSP_LienKet"]);
                            ltrGiaSPLienKet.Text = gia.ToString("N0") + "đ";

                            imgSPLienKet.ImageUrl = dr["HinhAnhSP"].ToString();
                        }
                        else
                        {
                            pnlSanPhamLienKet.Visible = false;
                        }
                    }
                }
            }
        }

        private void LoadBaiVietMoiNhat()
        {
            using (SqlConnection con = new SqlConnection(strCon))
            {
                string query = "SELECT TOP 1 bv_id FROM BaiViet ORDER BY NgayDang DESC";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    con.Open();
                    object result = cmd.ExecuteScalar();
                    if (result != null)
                    {
                        int newId = Convert.ToInt32(result);
                        LoadChiTietBaiViet(newId);
                        LoadBaiVietLienQuan(newId);
                    }
                }
            }
        }

        private void LoadBaiVietLienQuan(int currentId)
        {
            using (SqlConnection con = new SqlConnection(strCon))
            {
                string query = "SELECT TOP 5 bv_id, TieuDe, HinhAnh, NgayDang FROM BaiViet WHERE bv_id != @currentId ORDER BY NgayDang DESC";
                using (SqlDataAdapter da = new SqlDataAdapter(query, con))
                {
                    da.SelectCommand.Parameters.AddWithValue("@currentId", currentId);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    rptBaiVietKhac.DataSource = dt;
                    rptBaiVietKhac.DataBind();
                }
            }
        }

        // Sự kiện click nút Mua Ngay
        protected void btnThemVaoGio_Click(object sender, EventArgs e)
        {
            if (ViewState["LinkedProductID"] != null)
            {
                int spId = Convert.ToInt32(ViewState["LinkedProductID"]);
                ThemVaoGioHang(spId);
            }
        }

        private void ThemVaoGioHang(int spId)
        {
            DataTable dt = new DataTable();
            using (SqlConnection con = new SqlConnection(strCon))
            {
                string query = "SELECT * FROM SanPham WHERE sp_id = @id";
                using (SqlDataAdapter da = new SqlDataAdapter(query, con))
                {
                    da.SelectCommand.Parameters.AddWithValue("@id", spId);
                    da.Fill(dt);
                }
            }

            if (dt.Rows.Count > 0)
            {
                DataRow row = dt.Rows[0];

                // Khởi tạo session giỏ hàng nếu chưa có
                if (Session["GioHang"] == null)
                {
                    Session["GioHang"] = new List<GHItem>();
                }

                List<GHItem> gioHang = Session["GioHang"] as List<GHItem>;

                // Kiểm tra sản phẩm đã có trong giỏ chưa
                GHItem item = gioHang.FirstOrDefault(x => x.sp_id == spId);

                if (item != null)
                {
                    item.SoLuong++;
                    // Tổng tiền thường được tính bằng Property trong Class GHItem (get { return SoLuong * Gia; })
                }
                else
                {
                    GHItem newItem = new GHItem()
                    {
                        sp_id = spId,
                        TenSP = row["TieuDe"].ToString(), // Cột DB là TieuDe, Property class là TenSP
                        HinhAnh = row["HinhAnh"].ToString(),
                        Gia = Convert.ToDecimal(row["Gia"]),
                        SoLuong = 1
                    };
                    gioHang.Add(newItem);
                }

                Session["GioHang"] = gioHang;

                // Thông báo và chuyển hướng (tuỳ chọn)
                ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Đã thêm sản phẩm vào giỏ hàng thành công!');", true);
            }
        }
    }
}