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
            if (!IsPostBack)
            {
                ViewState["VoucherCode"] = null;
                ViewState["VoucherValue"] = 0m;

                LoadCart();

                if (Session["User"] != null)
                {
                    // Code tự động điền thông tin user nếu có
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

        //protected void btnDatHang_Click(object sender, EventArgs e)
        //{
        //    List<GHItem> listCart = Session["GioHang"] as List<GHItem>;
        //    if (listCart == null || listCart.Count == 0) return;

        //    decimal tamTinh = listCart.Sum(x => x.ThanhTien);
        //    decimal giamGia = ViewState["VoucherValue"] != null ? (decimal)ViewState["VoucherValue"] : 0;
        //    decimal tongTienFinal = tamTinh - giamGia;
        //    if (tongTienFinal < 0) tongTienFinal = 0;

        //    string voucherCode = ViewState["VoucherCode"] as string;
        //    string thongTinGiaoHang = $"[KHÁCH]: {txtHoTen.Text} - {txtSDT.Text} - {txtEmail.Text} | [Đ/C]: {txtDiaChi.Text}, {txtTinhThanh.Text}";
        //    string ghiChuVoucher = !string.IsNullOrEmpty(voucherCode) ? $" | [VOUCHER]: {voucherCode} (-{giamGia:N0}đ)" : "";
        //    string ghiChuFinal = $"{thongTinGiaoHang}{ghiChuVoucher}. [GHI CHÚ]: {txtGhiChu.Text.Trim()}";

        //    string phuongThuc = "ChuyenKhoan";
        //    if (rbCOD.Checked) phuongThuc = "COD";
        //    // Kiểm tra RadioButton Momo
        //    bool isMomo = Request.Form["ctl00$ContentPlaceHolder1$Payment"] == "rbMomo" || (FindControl("rbMomo") as RadioButton)?.Checked == true;
        //    if (isMomo) phuongThuc = "Momo";

        //    int? userId = null;
        //    if (Session["UserID"] != null) userId = Convert.ToInt32(Session["UserID"]);

        //    // Transaction
        //    using (SqlConnection conn = new SqlConnection(strConn))
        //    {
        //        conn.Open();
        //        SqlTransaction transaction = conn.BeginTransaction();
        //        bool isCommitted = false;

        //        try
        //        {
        //            string sqlDonHang = @"INSERT INTO DonHang (user_id, NgayDat, TongTien, TrangThai, PhuongThucTT, GhiChu) 
        //                                  VALUES (@UserId, GETDATE(), @TongTien, N'ChoXacNhan', @PTTT, @GhiChu);
        //                                  SELECT SCOPE_IDENTITY();";

        //            SqlCommand cmdDonHang = new SqlCommand(sqlDonHang, conn, transaction);
        //            if (userId.HasValue) cmdDonHang.Parameters.AddWithValue("@UserId", userId.Value);
        //            else cmdDonHang.Parameters.AddWithValue("@UserId", DBNull.Value);

        //            cmdDonHang.Parameters.AddWithValue("@TongTien", tongTienFinal);
        //            cmdDonHang.Parameters.AddWithValue("@PTTT", phuongThuc);
        //            cmdDonHang.Parameters.AddWithValue("@GhiChu", ghiChuFinal);

        //            int donHangId = Convert.ToInt32(cmdDonHang.ExecuteScalar());

        //            foreach (GHItem item in listCart)
        //            {
        //                string sqlChiTiet = @"INSERT INTO ChiTietDon (Dh_id, sp_id, Gia, SoLuong) VALUES (@DhId, @SpId, @Gia, @SoLuong)";
        //                SqlCommand cmdChiTiet = new SqlCommand(sqlChiTiet, conn, transaction);
        //                cmdChiTiet.Parameters.AddWithValue("@DhId", donHangId);
        //                cmdChiTiet.Parameters.AddWithValue("@SpId", item.sp_id);
        //                cmdChiTiet.Parameters.AddWithValue("@Gia", item.Gia);
        //                cmdChiTiet.Parameters.AddWithValue("@SoLuong", item.SoLuong);
        //                cmdChiTiet.ExecuteNonQuery();
        //            }

        //            transaction.Commit();
        //            isCommitted = true;

        //            if (isMomo)
        //            {
        //                MomoService momo = new MomoService();
        //                string orderIdMomo = DateTime.Now.Ticks.ToString();
        //                string orderInfo = "Thanh toan don hang #" + donHangId;
        //                string amount = ((int)tongTienFinal).ToString();

        //                // Sửa URL localhost cho đúng máy bạn
        //                string returnUrl = "https://localhost:44363/View/khach_hang/KetQuaMomo.aspx";
        //                string notifyUrl = "https://localhost:44363/View/khach_hang/KetQuaMomo.aspx";

        //                string payUrl = momo.CreatePayment(orderIdMomo, orderInfo, amount, returnUrl, notifyUrl);

        //                if (!string.IsNullOrEmpty(payUrl))
        //                {
        //                    Response.Redirect(payUrl, false);
        //                    Context.ApplicationInstance.CompleteRequest();
        //                }
        //            }
        //            else
        //            {
        //                Session["GioHang"] = null;
        //                ViewState["VoucherCode"] = null;
        //                UpdateOrderStatus(donHangId, "ChoXacNhan");

        //                string script = "alert('Đặt hàng thành công! Mã đơn: #" + donHangId + "'); window.location='TrangChu.aspx';";
        //                ClientScript.RegisterStartupScript(this.GetType(), "OrderSuccess", script, true);
        //            }
        //        }
        //        catch (Exception ex)
        //        {
        //            if (!isCommitted) transaction.Rollback();
        //            if (!(ex is System.Threading.ThreadAbortException))
        //            {
        //                string script = $"alert('Lỗi: {ex.Message}');";
        //                ClientScript.RegisterStartupScript(this.GetType(), "OrderError", script, true);
        //            }
        //        }
        //    }
        //}
        protected void btnDatHang_Click(object sender, EventArgs e)
        {
            // 1. KIỂM TRA GIỎ HÀNG
            if (Session["GioHang"] == null)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "CartError", "alert('Lỗi: Phiên đăng nhập hết hạn hoặc giỏ hàng rỗng!');", true);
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

            // 3. LẤY DỮ LIỆU TỪ FORM (Nếu ô nào trống thì điền mặc định để test)
            string hoTen = string.IsNullOrEmpty(txtHoTen.Text) ? "Khách Test" : txtHoTen.Text;
            string sdt = string.IsNullOrEmpty(txtSDT.Text) ? "0000000000" : txtSDT.Text;
            string diaChi = string.IsNullOrEmpty(txtDiaChi.Text) ? "Địa chỉ Test" : txtDiaChi.Text;

            string thongTinGiaoHang = $"[KHÁCH]: {hoTen} - {sdt} - {txtEmail.Text} | [Đ/C]: {diaChi}, {txtTinhThanh.Text}";
            string ghiChuUser = txtGhiChu.Text.Trim();
            string ghiChuVoucher = !string.IsNullOrEmpty(voucherCode) ? $" | [VOUCHER]: {voucherCode} (-{giamGia:N0}đ)" : "";
            string ghiChuFinal = $"{thongTinGiaoHang}{ghiChuVoucher}. [GHI CHÚ]: {ghiChuUser}";

            // 4. XÁC ĐỊNH PHƯƠNG THỨC THANH TOÁN
            // Kiểm tra trực tiếp property Checked của RadioButton server control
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

            int? userId = null;
            if (Session["UserID"] != null)
            {
                int uId;
                if (int.TryParse(Session["UserID"].ToString(), out uId)) userId = uId;
            }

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
                    if (userId.HasValue) cmdDonHang.Parameters.AddWithValue("@UserId", userId.Value);
                    else cmdDonHang.Parameters.AddWithValue("@UserId", DBNull.Value);

                    cmdDonHang.Parameters.AddWithValue("@TongTien", tongTienFinal);
                    cmdDonHang.Parameters.AddWithValue("@PTTT", phuongThuc);
                    cmdDonHang.Parameters.AddWithValue("@GhiChu", ghiChuFinal);

                    // Thực thi lệnh Insert Đơn Hàng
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

                        // Đảm bảo URL này đúng
                        string returnUrl = "https://localhost:44363/View/khach_hang/KetQuaMomo.aspx";
                        string notifyUrl = "https://localhost:44363/View/khach_hang/KetQuaMomo.aspx";

                        string payUrl = momo.CreatePayment(orderIdMomo, orderInfo, amount, returnUrl, notifyUrl);

                        if (string.IsNullOrEmpty(payUrl))
                        {
                            ClientScript.RegisterStartupScript(this.GetType(), "MomoErr", "alert('Lỗi: Không nhận được link thanh toán từ Momo. Vui lòng kiểm tra lại cấu hình Key.');", true);
                        }
                        else
                        {
                            Response.Redirect(payUrl, false);
                            Context.ApplicationInstance.CompleteRequest();
                        }
                    }
                    else
                    {
                        // COD hoặc Chuyển khoản
                        Session["GioHang"] = null;
                        ViewState["VoucherCode"] = null;

                        // Hiển thị thông báo thành công
                        string script = "alert('Đặt hàng thành công! Mã đơn: #" + donHangId + "'); window.location='TrangChu.aspx';";
                        ClientScript.RegisterStartupScript(this.GetType(), "OrderSuccess", script, true);
                    }
                }
                catch (Exception ex)
                {
                    if (!isCommitted) transaction.Rollback();
                    // In lỗi chi tiết ra màn hình
                    ClientScript.RegisterStartupScript(this.GetType(), "DbError", $"alert('Lỗi Hệ Thống: {ex.Message}');", true);
                }
            }
        }

        private void UpdateOrderStatus(int dhId, string status)
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                string sql = "UPDATE DonHang SET TrangThai = @Status WHERE Dh_id = @ID";
                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    cmd.Parameters.AddWithValue("@Status", status);
                    cmd.Parameters.AddWithValue("@ID", dhId);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
            }
        }
    }
}