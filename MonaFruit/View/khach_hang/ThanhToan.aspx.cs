using MonaFruit.App_Code;
using MonaFruit.View.khach_hang;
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
    public partial class ThanhToan : System.Web.UI.Page
    {
        string strConn = ConfigurationManager.ConnectionStrings["MyConnectionString"]?.ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // KIỂM TRA ĐĂNG NHẬP - Chặn khách vãng lai
            if (Session["UserID"] == null)
            {
                // Lưu URL hiện tại để quay lại sau khi đăng nhập
                Session["ReturnUrl"] = Request.Url.ToString();

                // Chuyển hướng về trang đăng nhập với thông báo
                Response.Redirect("DangNhap.aspx?msg=require_login", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            if (!IsPostBack)
            {
                ViewState["VoucherCode"] = null;
                ViewState["VoucherValue"] = 0m;

                LoadCart();
                LoadUserInfo(); // Tự động điền thông tin user
            }
        }

        // THÊM MỚI: Tự động điền thông tin người dùng đã đăng nhập
        private void LoadUserInfo()
        {
            if (Session["UserID"] == null) return;

            int userId = Convert.ToInt32(Session["UserID"]);

            using (SqlConnection conn = new SqlConnection(strConn))
            {
                // ✅ Dùng đúng tên cột như trong DangNhap.aspx.cs của bạn
                string sql = @"SELECT HoVaTen, Email FROM Users WHERE user_id = @UserId";
                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    conn.Open();
                    SqlDataReader dr = cmd.ExecuteReader();

                    if (dr.Read())
                    {
                        txtHoTen.Text = dr["HoVaTen"] != DBNull.Value ? dr["HoVaTen"].ToString() : "";
                        txtEmail.Text = dr["Email"] != DBNull.Value ? dr["Email"].ToString() : "";
                        // Không tự động điền SDT và DiaChi vì có thể DB không có cột này
                    }
                }
            }
        }

        private void LoadCart()
        {
            if (Session["GioHang"] == null) { ShowEmptyCart(); return; }

            List<GHItem> listCart = Session["GioHang"] as List<GHItem>;
            if (listCart == null || listCart.Count == 0) { ShowEmptyCart(); return; }

            rptOrderItems.DataSource = listCart;
            rptOrderItems.DataBind();

            // Tính toán
            decimal tamTinh = listCart.Sum(x => x.ThanhTien);
            decimal giamGia = ViewState["VoucherValue"] != null ? (decimal)ViewState["VoucherValue"] : 0;
            decimal tongTien = tamTinh - giamGia;
            if (tongTien < 0) tongTien = 0;

            // Hiển thị
            litTamTinh.Text = tamTinh.ToString("N0") + "₫";
            litTongTien.Text = tongTien.ToString("N0") + "₫";

            if (giamGia > 0)
            {
                rowGiamGia.Visible = true;
                litMaGiam.Text = ViewState["VoucherCode"].ToString();
                litSoTienGiam.Text = giamGia.ToString("N0") + "₫";
            }
            else rowGiamGia.Visible = false;
        }

        private void ShowEmptyCart()
        {
            pnlEmptyCart.Visible = true;
            pnlContent.Visible = false;
        }

        protected void btnApplyVoucher_Click(object sender, EventArgs e)
        {
            // Kiểm tra đăng nhập trước khi áp dụng voucher
            if (Session["UserID"] == null)
            {
                lblVoucherMessage.Text = "Vui lòng đăng nhập để sử dụng voucher!";
                lblVoucherMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            string code = txtVoucherCode.Text.Trim();
            if (string.IsNullOrEmpty(code)) return;

            using (SqlConnection conn = new SqlConnection(strConn))
            {
                string sql = @"SELECT GiaTriGiam FROM Voucher WHERE MaGiamGia = @Code AND GETDATE() BETWEEN NgayBatDau AND NgayKetThuc";
                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    cmd.Parameters.AddWithValue("@Code", code);
                    conn.Open();
                    object result = cmd.ExecuteScalar();

                    if (result != null)
                    {
                        ViewState["VoucherCode"] = code;
                        ViewState["VoucherValue"] = Convert.ToDecimal(result);
                        lblVoucherMessage.Text = "Áp dụng thành công!";
                        lblVoucherMessage.ForeColor = System.Drawing.Color.Green;
                        LoadCart();
                    }
                    else
                    {
                        ViewState["VoucherCode"] = null;
                        ViewState["VoucherValue"] = 0m;
                        LoadCart();
                        lblVoucherMessage.Text = "Mã không hợp lệ!";
                        lblVoucherMessage.ForeColor = System.Drawing.Color.Red;
                    }
                }
            }
        }

        protected void btnDatHang_Click(object sender, EventArgs e)
        {
            // KIỂM TRA ĐĂNG NHẬP LẦN NỮA (Double check)
            if (Session["UserID"] == null)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "LoginRequired",
                    "alert('Vui lòng đăng nhập để đặt hàng!'); window.location='DangNhap.aspx';", true);
                return;
            }

            // 1. KIỂM TRA GIỎ HÀNG
            if (Session["GioHang"] == null)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "CartError", "alert('Lỗi: Giỏ hàng rỗng!');", true);
                return;
            }

            List<GHItem> listCart = Session["GioHang"] as List<GHItem>;
            if (listCart == null || listCart.Count == 0)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "CartError2", "alert('Lỗi: Giỏ hàng chưa có sản phẩm!');", true);
                return;
            }

            // 2. TÍNH TOÁN TIỀN
            decimal tamTinh = listCart.Sum(x => x.ThanhTien);
            decimal giamGia = ViewState["VoucherValue"] != null ? (decimal)ViewState["VoucherValue"] : 0;
            decimal tongTienFinal = tamTinh - giamGia;
            if (tongTienFinal < 0) tongTienFinal = 0;

            string voucherCode = ViewState["VoucherCode"] as string;

            // 3. LẤY DỮ LIỆU TỪ FORM
            string hoTen = txtHoTen.Text.Trim();
            string sdt = txtSDT.Text.Trim();
            string diaChi = txtDiaChi.Text.Trim();
            string email = txtEmail.Text.Trim();

            // Validation cơ bản
            if (string.IsNullOrEmpty(hoTen) || string.IsNullOrEmpty(sdt) || string.IsNullOrEmpty(diaChi))
            {
                ClientScript.RegisterStartupScript(this.GetType(), "ValidationError",
                    "alert('Vui lòng điền đầy đủ thông tin giao hàng!');", true);
                return;
            }

            string thongTinGiaoHang = $"[KHÁCH]: {hoTen} - {sdt} - {email} | [Đ/C]: {diaChi}, {txtTinhThanh.Text}";
            string ghiChuUser = txtGhiChu.Text.Trim();
            string ghiChuVoucher = !string.IsNullOrEmpty(voucherCode) ? $" | [VOUCHER]: {voucherCode} (-{giamGia:N0}đ)" : "";
            string ghiChuFinal = $"{thongTinGiaoHang}{ghiChuVoucher}. [GHI CHÚ]: {ghiChuUser}";

            // 4. XÁC ĐỊNH PHƯƠNG THỨC THANH TOÁN
            string phuongThuc = "COD";
            bool isMomo = false;

            if (rbMomo.Checked)
            {
                phuongThuc = "Momo";
                isMomo = true;
            }
            else if (rbBank.Checked)
            {
                phuongThuc = "ChuyenKhoan";
            }

            int userId = Convert.ToInt32(Session["UserID"]);

            // 5. LƯU VÀO DATABASE
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                conn.Open();
                SqlTransaction transaction = conn.BeginTransaction();
                bool isCommitted = false;

                try
                {
                    // A. Insert Đơn Hàng
                    string sqlDonHang = @"INSERT INTO DonHang (user_id, NgayDat, TongTien, TrangThai, PhuongThucTT, GhiChu) 
                                  VALUES (@UserId, GETDATE(), @TongTien, N'ChoXacNhan', @PTTT, @GhiChu);
                                  SELECT SCOPE_IDENTITY();";

                    SqlCommand cmdDonHang = new SqlCommand(sqlDonHang, conn, transaction);
                    cmdDonHang.Parameters.AddWithValue("@UserId", userId);
                    cmdDonHang.Parameters.AddWithValue("@TongTien", tongTienFinal);
                    cmdDonHang.Parameters.AddWithValue("@PTTT", phuongThuc);
                    cmdDonHang.Parameters.AddWithValue("@GhiChu", ghiChuFinal);

                    object resultId = cmdDonHang.ExecuteScalar();
                    if (resultId == null) throw new Exception("Không lấy được ID đơn hàng vừa tạo.");

                    int donHangId = Convert.ToInt32(resultId);

                    // B. Insert Chi Tiết
                    foreach (GHItem item in listCart)
                    {
                        string sqlChiTiet = @"INSERT INTO ChiTietDon (Dh_id, sp_id, Gia, SoLuong) 
                                      VALUES (@DhId, @SpId, @Gia, @SoLuong)";
                        SqlCommand cmdChiTiet = new SqlCommand(sqlChiTiet, conn, transaction);
                        cmdChiTiet.Parameters.AddWithValue("@DhId", donHangId);
                        cmdChiTiet.Parameters.AddWithValue("@SpId", item.sp_id);
                        cmdChiTiet.Parameters.AddWithValue("@Gia", item.Gia);
                        cmdChiTiet.Parameters.AddWithValue("@SoLuong", item.SoLuong);
                        cmdChiTiet.ExecuteNonQuery();
                    }

                    // C. Commit Transaction
                    transaction.Commit();
                    isCommitted = true;

                    // 6. XỬ LÝ CHUYỂN HƯỚNG
                    if (isMomo)
                    {
                        MomoService momo = new MomoService();
                        string orderIdMomo = DateTime.Now.Ticks.ToString();
                        string orderInfo = "Thanh toan don hang #" + donHangId;
                        string amount = ((int)tongTienFinal).ToString();

                        string returnUrl = "https://localhost:44363/View/khach_hang/KetQuaMomo.aspx";
                        string notifyUrl = "https://localhost:44363/View/khach_hang/KetQuaMomo.aspx";

                        string payUrl = momo.CreatePayment(orderIdMomo, orderInfo, amount, returnUrl, notifyUrl);

                        if (string.IsNullOrEmpty(payUrl))
                        {
                            ClientScript.RegisterStartupScript(this.GetType(), "MomoErr",
                                "alert('Lỗi: Không nhận được link thanh toán từ Momo.');", true);
                        }
                        else
                        {
                            Response.Redirect(payUrl, false);
                            Context.ApplicationInstance.CompleteRequest();
                        }
                    }
                    else
                    {
                        Session["GioHang"] = null;
                        ViewState["VoucherCode"] = null;

                        string script = "alert('Đặt hàng thành công! Mã đơn: #" + donHangId + "'); window.location='TrangChu.aspx';";
                        ClientScript.RegisterStartupScript(this.GetType(), "OrderSuccess", script, true);
                    }
                }
                catch (Exception ex)
                {
                    if (!isCommitted) transaction.Rollback();
                    ClientScript.RegisterStartupScript(this.GetType(), "DbError",
                        $"alert('Lỗi Hệ Thống: {ex.Message}');", true);
                }
            }
        }
    }
}