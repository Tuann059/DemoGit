using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MonaFruit.View.khach_hang
{
    public partial class ThongTinCaNhan : System.Web.UI.Page
    {
        // Chuỗi kết nối database
        string connectionString = GetConnectionString();

        protected void Page_Load(object sender, EventArgs e)
        {
            // Tắt chế độ kiểm tra jQuery để sửa lỗi "WebForms UnobtrusiveValidationMode"
            UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;

            if (!IsPostBack)
            {
                // Kiểm tra đăng nhập
                if (Session["UserID"] == null)
                {
                    // Hiện panel yêu cầu đăng nhập, ẩn nội dung chính
                    pnlLoginRequired.Visible = true;
                    pnlMainContent.Visible = false;
                }
                else
                {
                    // Đã đăng nhập: Hiện nội dung, ẩn panel đăng nhập
                    pnlLoginRequired.Visible = false;
                    pnlMainContent.Visible = true;
                    LoadUserData();
                }

                // Mặc định hiển thị tab Thông tin cá nhân
                mvContent.ActiveViewIndex = 0;
                UpdateNavigationStyle();
            }
        }

        private static string GetConnectionString()
        {
            try
            {
                // Thử tìm connection string với tên MonaFruit hoặc NongSanSachDB
                var connString = ConfigurationManager.ConnectionStrings["MyConnectionString"];
                if (connString == null)
                {
                    connString = ConfigurationManager.ConnectionStrings["MyConnectionString"];
                }

                if (connString != null && !string.IsNullOrEmpty(connString.ConnectionString))
                {
                    return connString.ConnectionString;
                }
            }
            catch { }

            // Fallback connection string cho development
            return @"Data Source=.;Initial Catalog=MonaFruitDB;Integrated Security=True";
        }

        #region Load Data Methods

        private void LoadUserData()
        {
            // Nếu không có connection string, không làm gì
            if (string.IsNullOrEmpty(connectionString))
            {
                ShowNotification("Lỗi: Không thể kết nối database", false);
                return;
            }

            try
            {
                int userId = Convert.ToInt32(Session["UserID"]);

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = @"SELECT Email, HoVaTen, SoDienThoai, DiaChi, AnhDaiDien 
                                    FROM Users WHERE user_id = @UserID";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@UserID", userId);

                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                    {
                        // Điền vào các textbox
                        txtEmailReadOnly.Text = reader["Email"].ToString();
                        litUserNameSide.Text = reader["HoVaTen"].ToString();
                        txtHoTen.Text = reader["HoVaTen"].ToString();
                        txtPhone.Text = reader["SoDienThoai"] != DBNull.Value ? reader["SoDienThoai"].ToString() : "";
                        txtDiaChi.Text = reader["DiaChi"] != DBNull.Value ? reader["DiaChi"].ToString() : "";

                        // Giới tính không có trong database, mặc định Nam
                        rbNam.Checked = true;

                        // Cập nhật avatar
                        string avatar = reader["AnhDaiDien"] != DBNull.Value ? reader["AnhDaiDien"].ToString() : "";
                        if (!string.IsNullOrEmpty(avatar))
                        {
                            imgAvatarBig.ImageUrl = avatar;
                            imgAvatarSmall.ImageUrl = avatar;
                        }
                        else
                        {
                            // Avatar mặc định
                            imgAvatarBig.ImageUrl = "https://api.dicebear.com/7.x/avataaars/svg?seed=" + userId;
                            imgAvatarSmall.ImageUrl = "https://api.dicebear.com/7.x/avataaars/svg?seed=" + userId;
                        }
                    }
                    reader.Close();
                }

                // Load đơn hàng và lịch sử QR
                LoadOrders(userId);
                LoadQRHistory(userId);
            }
            catch (Exception ex)
            {
                ShowNotification("Lỗi tải dữ liệu: " + ex.Message, false);
            }
        }

        private void LoadOrders(int userId)
        {
            // Nếu không có connection string, không làm gì
            if (string.IsNullOrEmpty(connectionString))
            {
                pnlNoDonMua.Visible = true;
                return;
            }

            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = @"
                        SELECT 
                            dh.Dh_id,
                            dh.NgayDat,
                            ISNULL(dh.TrangThai, N'Chờ xử lý') as TrangThai,
                            ISNULL(dh.TongTien, 0) as TongTien,
                            ISNULL(dh.PhuongThucTT, N'COD') as PhuongThucTT
                        FROM DonHang dh
                        WHERE dh.user_id = @UserID
                        ORDER BY dh.NgayDat DESC";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@UserID", userId);

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    if (dt.Rows.Count > 0)
                    {
                        rptDonMua.DataSource = dt;
                        rptDonMua.DataBind();
                        pnlNoDonMua.Visible = false;
                    }
                    else
                    {
                        rptDonMua.DataSource = null;
                        rptDonMua.DataBind();
                        pnlNoDonMua.Visible = true;
                    }
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Lỗi tải đơn hàng: " + ex.Message, false);
                pnlNoDonMua.Visible = true;
            }
        }

        private void LoadQRHistory(int userId)
        {
            // Nếu không có connection string, không làm gì
            if (string.IsNullOrEmpty(connectionString))
            {
                pnlNoQRHistory.Visible = true;
                return;
            }

            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = @"
                        SELECT 
                            nk.nk_id,
                            nk.sp_id,
                            ISNULL(sp.TieuDe, N'Sản phẩm không xác định') as TenSanPham,
                            nk.ThoiGian as NgayQuet,
                            CASE 
                                WHEN nk.HanhDong = N'Xem' THEN N'Đã xem'
                                WHEN nk.HanhDong = N'QuetQR' THEN N'Đã quét QR'
                                ELSE ISNULL(nk.HanhDong, N'Đã xem')
                            END as TrangThai
                        FROM NhatKyHanhVi nk
                        LEFT JOIN SanPham sp ON nk.sp_id = sp.sp_id
                        WHERE nk.user_id = @UserID 
                        ORDER BY nk.ThoiGian DESC";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@UserID", userId);

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    if (dt.Rows.Count > 0)
                    {
                        rptLichSuQR.DataSource = dt;
                        rptLichSuQR.DataBind();
                        pnlNoQRHistory.Visible = false;
                    }
                    else
                    {
                        rptLichSuQR.DataSource = null;
                        rptLichSuQR.DataBind();
                        pnlNoQRHistory.Visible = true;
                    }
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Lỗi tải lịch sử: " + ex.Message, false);
                pnlNoQRHistory.Visible = true;
            }
        }

        #endregion

        #region Save Methods

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            try
            {
                string hoTen = txtHoTen.Text.Trim();
                string sdt = txtPhone.Text.Trim();
                string diaChi = txtDiaChi.Text.Trim();
                string matKhauMoi = txtNewPass.Text.Trim();

                string avatarFileName = null;

                // Xử lý upload avatar
                if (fileUploadAvatar.HasFile)
                {
                    avatarFileName = ProcessAvatarUpload();
                    if (avatarFileName == null) return; // Có lỗi trong upload
                }

                // Lưu vào database
                if (Session["UserID"] != null)
                {
                    int userId = Convert.ToInt32(Session["UserID"]);
                    SaveToDatabase(userId, hoTen, sdt, diaChi, avatarFileName, matKhauMoi);
                }

                // Clear password fields
                txtNewPass.Text = "";
                txtConfirmPass.Text = "";
            }
            catch (Exception ex)
            {
                ShowNotification("Có lỗi xảy ra: " + ex.Message, false);
            }
        }

        private string ProcessAvatarUpload()
        {
            try
            {
                string fileExtension = Path.GetExtension(fileUploadAvatar.FileName).ToLower();

                if (fileExtension != ".jpg" && fileExtension != ".png" && fileExtension != ".jpeg")
                {
                    ShowNotification("Chỉ chấp nhận file ảnh .jpg, .jpeg hoặc .png", false);
                    return null;
                }

                // Kiểm tra kích thước file (1MB = 1048576 bytes)
                if (fileUploadAvatar.FileContent.Length > 1048576)
                {
                    ShowNotification("Kích thước file không được vượt quá 1MB", false);
                    return null;
                }

                string fileName = "Avatar_" + Session["UserID"] + "_" + DateTime.Now.Ticks + fileExtension;
                string uploadPath = Server.MapPath("~/Uploads/Avatars/");

                if (!Directory.Exists(uploadPath))
                {
                    Directory.CreateDirectory(uploadPath);
                }

                string savePath = Path.Combine(uploadPath, fileName);
                fileUploadAvatar.SaveAs(savePath);

                // Đường dẫn tương đối để lưu vào DB
                string relativePath = "~/Uploads/Avatars/" + fileName;

                // Cập nhật hiển thị
                imgAvatarBig.ImageUrl = relativePath;
                imgAvatarSmall.ImageUrl = relativePath;

                return relativePath;
            }
            catch (Exception ex)
            {
                ShowNotification("Lỗi upload ảnh: " + ex.Message, false);
                return null;
            }
        }

        private void SaveToDatabase(int userId, string hoTen, string sdt,
                                   string diaChi, string avatarFileName, string matKhauMoi)
        {
            // Nếu không có connection string
            if (string.IsNullOrEmpty(connectionString))
            {
                ShowNotification("Lỗi: Không thể kết nối database", false);
                return;
            }

            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = @"UPDATE Users SET 
                                    HoVaTen = @HoVaTen,
                                    SoDienThoai = @SoDienThoai,
                                    DiaChi = @DiaChi";

                    if (!string.IsNullOrEmpty(avatarFileName))
                    {
                        query += ", AnhDaiDien = @AnhDaiDien";
                    }

                    if (!string.IsNullOrEmpty(matKhauMoi))
                    {
                        query += ", MatKhau = @MatKhau";
                    }

                    query += " WHERE user_id = @UserID";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@HoVaTen", hoTen);
                    cmd.Parameters.AddWithValue("@SoDienThoai", string.IsNullOrEmpty(sdt) ? (object)DBNull.Value : sdt);
                    cmd.Parameters.AddWithValue("@DiaChi", string.IsNullOrEmpty(diaChi) ? (object)DBNull.Value : diaChi);
                    cmd.Parameters.AddWithValue("@UserID", userId);

                    if (!string.IsNullOrEmpty(avatarFileName))
                    {
                        cmd.Parameters.AddWithValue("@AnhDaiDien", avatarFileName);
                    }

                    if (!string.IsNullOrEmpty(matKhauMoi))
                    {
                        // Hash mật khẩu trước khi lưu (hoặc lưu plain text nếu test)
                        // Trong production nên dùng BCrypt hoặc SHA256
                        cmd.Parameters.AddWithValue("@MatKhau", matKhauMoi); // Plain text cho test
                        // cmd.Parameters.AddWithValue("@MatKhau", HashPassword(matKhauMoi)); // Dùng hash
                    }

                    conn.Open();
                    int result = cmd.ExecuteNonQuery();

                    if (result > 0)
                    {
                        litUserNameSide.Text = hoTen;
                        Session["UserName"] = hoTen;
                        ShowNotification("✓ Cập nhật thông tin thành công!", true);

                        // Reload lại dữ liệu để hiển thị thông tin mới
                        LoadUserData();
                    }
                    else
                    {
                        ShowNotification("Không thể cập nhật thông tin", false);
                    }
                }
            }
            catch (Exception ex)
            {
                ShowNotification("Lỗi lưu dữ liệu: " + ex.Message, false);
            }
        }

        private string HashPassword(string password)
        {
            // Sử dụng SHA256 để hash mật khẩu
            using (System.Security.Cryptography.SHA256 sha256 = System.Security.Cryptography.SHA256.Create())
            {
                byte[] bytes = sha256.ComputeHash(System.Text.Encoding.UTF8.GetBytes(password));
                System.Text.StringBuilder builder = new System.Text.StringBuilder();
                for (int i = 0; i < bytes.Length; i++)
                {
                    builder.Append(bytes[i].ToString("x2"));
                }
                return builder.ToString();
            }
        }

        #endregion

        #region Navigation Methods

        protected void lnkThongTinCaNhan_Click(object sender, EventArgs e)
        {
            mvContent.ActiveViewIndex = 0;
            UpdateNavigationStyle();
        }

        protected void lnkDonMua_Click(object sender, EventArgs e)
        {
            mvContent.ActiveViewIndex = 1;
            UpdateNavigationStyle();

            // Reload dữ liệu đơn hàng
            if (Session["UserID"] != null)
            {
                LoadOrders(Convert.ToInt32(Session["UserID"]));
            }
        }

        protected void lnkLichSuQR_Click(object sender, EventArgs e)
        {
            mvContent.ActiveViewIndex = 2;
            UpdateNavigationStyle();

            // Reload lịch sử
            if (Session["UserID"] != null)
            {
                LoadQRHistory(Convert.ToInt32(Session["UserID"]));
            }
        }

        protected void lnkDangXuat_Click(object sender, EventArgs e)
        {
            // Xóa session
            Session.Clear();
            Session.Abandon();

            // Redirect về trang đăng nhập
            Response.Redirect("~/View/khach_hang/DangNhap.aspx");
        }

        private void UpdateNavigationStyle()
        {
            // Reset tất cả các link
            string defaultClass = "flex items-center gap-3 px-3 py-2.5 text-gray-600 hover:bg-gray-50 hover:text-gray-900 rounded-lg transition-colors";
            string activeClass = "flex items-center gap-3 px-3 py-2.5 bg-green-50 text-primary font-medium rounded-lg nav-link-active";

            lnkThongTinCaNhan.CssClass = defaultClass;
            lnkDonMua.CssClass = defaultClass;
            lnkLichSuQR.CssClass = defaultClass;

            // Highlight link đang active
            switch (mvContent.ActiveViewIndex)
            {
                case 0:
                    lnkThongTinCaNhan.CssClass = activeClass;
                    break;
                case 1:
                    lnkDonMua.CssClass = activeClass;
                    break;
                case 2:
                    lnkLichSuQR.CssClass = activeClass;
                    break;
            }
        }

        #endregion

        #region Helper Methods

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            // Reload lại dữ liệu ban đầu
            if (Session["UserID"] != null)
            {
                LoadUserData();
            }

            // Clear password fields
            txtNewPass.Text = "";
            txtConfirmPass.Text = "";

            ShowNotification("Đã hủy các thay đổi", false);
        }

        protected void btnXemChiTiet_Click(object sender, EventArgs e)
        {
            LinkButton btn = (LinkButton)sender;
            string maDonHang = btn.CommandArgument;

            // Redirect đến trang chi tiết đơn hàng
            Response.Redirect("~/View/khach_hang/ChiTietDonHang.aspx?id=" + maDonHang);
        }

        protected string GetStatusClass(string trangThai)
        {
            if (string.IsNullOrEmpty(trangThai)) return "bg-gray-100 text-gray-700";

            trangThai = trangThai.ToLower().Trim();

            if (trangThai.Contains("hoàn thành") || trangThai.Contains("đã giao"))
                return "bg-green-100 text-green-700";
            else if (trangThai.Contains("đang giao") || trangThai.Contains("đang vận chuyển"))
                return "bg-blue-100 text-blue-700";
            else if (trangThai.Contains("chờ") || trangThai.Contains("xác nhận") || trangThai.Contains("đang xử lý"))
                return "bg-yellow-100 text-yellow-700";
            else if (trangThai.Contains("hủy"))
                return "bg-red-100 text-red-700";
            else
                return "bg-gray-100 text-gray-700";
        }

        private void ShowNotification(string message, bool isSuccess)
        {
            lblMessage.Visible = true;
            lblMessage.Text = message;

            if (isSuccess)
            {
                lblMessage.CssClass = "block mb-4 p-4 rounded-lg bg-green-100 text-green-700 border border-green-200";
            }
            else
            {
                lblMessage.CssClass = "block mb-4 p-4 rounded-lg bg-red-100 text-red-700 border border-red-200";
            }
        }

        #endregion
    }
}