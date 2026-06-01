using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MonaFruit.View.admin
{
    public partial class QuanLySanPham : System.Web.UI.Page
    {
        // Lấy chuỗi kết nối từ Web.config
        string strKetNoi = ConfigurationManager.ConnectionStrings["MyConnectionString"]?.ConnectionString;
        int PageSize = 10; // Số sản phẩm trên mỗi trang

        // Property lưu trang hiện tại trong ViewState
        public int CurrentPage
        {
            get
            {
                if (ViewState["CurrentPage"] == null) return 1;
                return (int)ViewState["CurrentPage"];
            }
            set { ViewState["CurrentPage"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                HienThiDuLieu();
            }
        }

        // ============================================================
        // 1. KHU VỰC HIỂN THỊ DỮ LIỆU & PHÂN TRANG
        // ============================================================
        private void HienThiDuLieu()
        {
            if (string.IsNullOrEmpty(strKetNoi)) return;

            string tuKhoa = txtSearch.Text.Trim();
            int totalRecords = 0;

            using (SqlConnection conn = new SqlConnection(strKetNoi))
            {
                conn.Open();

                // 1. Đếm tổng số bản ghi (để tính số trang)
                string countQuery = @"SELECT COUNT(*) FROM SanPham s 
                                      LEFT JOIN DanhMucSp d ON s.dm_id = d.dm_id 
                                      WHERE 1=1";
                if (!string.IsNullOrEmpty(tuKhoa))
                {
                    countQuery += " AND (s.TieuDe LIKE @tuKhoa OR d.TieuDe LIKE @tuKhoa)";
                }

                using (SqlCommand cmd = new SqlCommand(countQuery, conn))
                {
                    if (!string.IsNullOrEmpty(tuKhoa)) cmd.Parameters.AddWithValue("@tuKhoa", "%" + tuKhoa + "%");
                    totalRecords = (int)cmd.ExecuteScalar();
                }

                // 2. Lấy dữ liệu chi tiết (có phân trang OFFSET FETCH)
                string dataQuery = @"SELECT s.sp_id, s.TieuDe, s.Gia, s.SoLuong, s.HinhAnh, d.TieuDe AS TenDanhMuc 
                                     FROM SanPham s 
                                     LEFT JOIN DanhMucSp d ON s.dm_id = d.dm_id 
                                     WHERE 1=1";

                if (!string.IsNullOrEmpty(tuKhoa))
                {
                    dataQuery += " AND (s.TieuDe LIKE @tuKhoa OR d.TieuDe LIKE @tuKhoa)";
                }

                // Sắp xếp mới nhất lên đầu và lấy theo trang
                dataQuery += " ORDER BY s.sp_id DESC OFFSET @Offset ROWS FETCH NEXT @PageSize ROWS ONLY";

                using (SqlCommand cmd = new SqlCommand(dataQuery, conn))
                {
                    if (!string.IsNullOrEmpty(tuKhoa)) cmd.Parameters.AddWithValue("@tuKhoa", "%" + tuKhoa + "%");
                    cmd.Parameters.AddWithValue("@Offset", (CurrentPage - 1) * PageSize);
                    cmd.Parameters.AddWithValue("@PageSize", PageSize);

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    rptProducts.DataSource = dt;
                    rptProducts.DataBind();
                }
            }

            CapNhatGiaoDienPhanTrang(totalRecords);
        }

        private void CapNhatGiaoDienPhanTrang(int totalRecords)
        {
            if (totalRecords == 0)
            {
                pnlPhanTrang.Visible = false;
                litStart.Text = "0"; litEnd.Text = "0"; litTotal.Text = "0";
                return;
            }

            pnlPhanTrang.Visible = true;
            int totalPages = (int)Math.Ceiling((double)totalRecords / PageSize);

            // Tính toán hiển thị "Từ ... đến ... trong số ..."
            int start = ((CurrentPage - 1) * PageSize) + 1;
            int end = start + PageSize - 1;
            if (end > totalRecords) end = totalRecords;

            litStart.Text = start.ToString();
            litEnd.Text = end.ToString();
            litTotal.Text = totalRecords.ToString();

            // Tạo danh sách số trang
            List<int> pages = new List<int>();
            for (int i = 1; i <= totalPages; i++) pages.Add(i);

            rptPager.DataSource = pages;
            rptPager.DataBind();

            // Ẩn/Hiện nút Trước/Sau
            btnPrev.Enabled = CurrentPage > 1;
            btnNext.Enabled = CurrentPage < totalPages;

            // Style nút disable cho đẹp (Optional)
            btnPrev.CssClass = btnPrev.Enabled ? "flex items-center justify-center px-3 h-8 ms-0 leading-tight text-gray-500 bg-white border border-gray-300 rounded-s-lg hover:bg-gray-100" : "flex items-center justify-center px-3 h-8 ms-0 leading-tight text-gray-300 bg-gray-100 border border-gray-300 rounded-s-lg cursor-not-allowed";
            btnNext.CssClass = btnNext.Enabled ? "flex items-center justify-center px-3 h-8 leading-tight text-gray-500 bg-white border border-gray-300 rounded-e-lg hover:bg-gray-100" : "flex items-center justify-center px-3 h-8 leading-tight text-gray-300 bg-gray-100 border border-gray-300 rounded-e-lg cursor-not-allowed";
        }

        // ============================================================
        // 2. KHU VỰC THÊM / SỬA / XÓA (MODAL LOGIC)
        // ============================================================

        // Mở Modal để THÊM MỚI
        protected void btnMoModalThem_Click(object sender, EventArgs e)
        {
            litModalTitle.Text = "Thêm sản phẩm mới";
            hdfId.Value = "0"; // ID = 0 nghĩa là thêm mới

            // Reset form
            txtTenSP.Text = "";
            txtGia.Text = "";
            txtSoLuong.Text = "";
            txtMoTa.Text = "";
            imgPreview.Visible = false;
            hdfHinhAnhCu.Value = "";

            LoadDanhMuc(); // Load dropdown danh mục
            pnlModal.Visible = true; // Hiện modal
        }

        // Xử lý sự kiện click nút Edit hoặc Delete trong bảng
        protected void rptProducts_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "Delete")
            {
                XoaSanPham(id);
            }
            else if (e.CommandName == "Edit")
            {
                HienThiFormSua(id);
            }
        }

        private void XoaSanPham(int id)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(strKetNoi))
                {
                    conn.Open();
                    // Kiểm tra xem sản phẩm có trong đơn hàng chưa (nếu cần) trước khi xóa
                    string sql = "DELETE FROM SanPham WHERE sp_id = @ID";
                    using (SqlCommand cmd = new SqlCommand(sql, conn))
                    {
                        cmd.Parameters.AddWithValue("@ID", id);
                        cmd.ExecuteNonQuery();
                    }
                }
                HienThiDuLieu(); // Load lại dữ liệu
                ThongBao("Đã xóa sản phẩm thành công!");
            }
            catch (Exception ex)
            {
                ThongBao("Không thể xóa: Sản phẩm này đã phát sinh dữ liệu (đơn hàng).");
            }
        }

        private void HienThiFormSua(int id)
        {
            LoadDanhMuc();
            using (SqlConnection conn = new SqlConnection(strKetNoi))
            {
                conn.Open();
                string sql = "SELECT * FROM SanPham WHERE sp_id = @ID";
                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    cmd.Parameters.AddWithValue("@ID", id);
                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.Read())
                    {
                        litModalTitle.Text = "Chỉnh sửa sản phẩm";
                        hdfId.Value = id.ToString();

                        txtTenSP.Text = dr["TieuDe"].ToString();
                        txtGia.Text = string.Format("{0:0}", dr["Gia"]); // Bỏ số thập phân .00
                        txtSoLuong.Text = dr["SoLuong"].ToString();
                        txtMoTa.Text = dr["MoTa"].ToString();

                        if (dr["dm_id"] != DBNull.Value)
                            ddlDanhMuc.SelectedValue = dr["dm_id"].ToString();

                        string anh = dr["HinhAnh"].ToString();
                        if (!string.IsNullOrEmpty(anh))
                        {
                            imgPreview.Visible = true;
                            imgPreview.ImageUrl = anh;
                            hdfHinhAnhCu.Value = anh;
                        }
                        else
                        {
                            imgPreview.Visible = false;
                            hdfHinhAnhCu.Value = "";
                        }

                        pnlModal.Visible = true;
                    }
                }
            }
        }

        // Load Danh sách Danh mục vào DropDownList
        private void LoadDanhMuc()
        {
            using (SqlConnection conn = new SqlConnection(strKetNoi))
            {
                string sql = "SELECT dm_id, TieuDe FROM DanhMucSp";
                SqlDataAdapter da = new SqlDataAdapter(sql, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                ddlDanhMuc.DataSource = dt;
                ddlDanhMuc.DataTextField = "TieuDe";
                ddlDanhMuc.DataValueField = "dm_id";
                ddlDanhMuc.DataBind();

                ddlDanhMuc.Items.Insert(0, new ListItem("-- Chọn danh mục --", ""));
            }
        }

        // Nút LƯU (Xử lý cả Insert và Update)
        protected void btnLuu_Click(object sender, EventArgs e)
        {
            try
            {
                // 1. Validate cơ bản
                if (string.IsNullOrEmpty(txtTenSP.Text) || string.IsNullOrEmpty(txtGia.Text))
                {
                    ThongBao("Vui lòng nhập tên và giá sản phẩm.");
                    return;
                }

                // 2. Xử lý Upload ảnh
                string duongDanAnh = hdfHinhAnhCu.Value; // Mặc định lấy ảnh cũ
                if (fileHinhAnh.HasFile)
                {
                    string ext = Path.GetExtension(fileHinhAnh.FileName).ToLower();
                    if (ext == ".jpg" || ext == ".jpeg" || ext == ".png" || ext == ".gif" || ext == ".webp")
                    {
                        string fileName = DateTime.Now.Ticks + "_" + fileHinhAnh.FileName; // Tên file unique
                        string folderPath = Server.MapPath("~/images/products/");

                        if (!Directory.Exists(folderPath)) Directory.CreateDirectory(folderPath);

                        fileHinhAnh.SaveAs(folderPath + fileName);
                        duongDanAnh = "/images/products/" + fileName;
                    }
                    else
                    {
                        ThongBao("Chỉ chấp nhận file ảnh (.jpg, .png, .webp...)");
                        return;
                    }
                }

                // 3. Lưu vào CSDL
                using (SqlConnection conn = new SqlConnection(strKetNoi))
                {
                    conn.Open();
                    SqlCommand cmd = new SqlCommand();
                    cmd.Connection = conn;

                    if (hdfId.Value == "0") // INSERT
                    {
                        cmd.CommandText = @"INSERT INTO SanPham (TieuDe, dm_id, Gia, SoLuong, HinhAnh, MoTa) 
                                            VALUES (@Ten, @Dm, @Gia, @Sl, @Anh, @MoTa)";
                    }
                    else // UPDATE
                    {
                        cmd.CommandText = @"UPDATE SanPham 
                                            SET TieuDe=@Ten, dm_id=@Dm, Gia=@Gia, SoLuong=@Sl, HinhAnh=@Anh, MoTa=@MoTa 
                                            WHERE sp_id=@Id";
                        cmd.Parameters.AddWithValue("@Id", hdfId.Value);
                    }

                    cmd.Parameters.AddWithValue("@Ten", txtTenSP.Text.Trim());
                    // Xử lý null cho DropDownList
                    if (string.IsNullOrEmpty(ddlDanhMuc.SelectedValue))
                        cmd.Parameters.AddWithValue("@Dm", DBNull.Value);
                    else
                        cmd.Parameters.AddWithValue("@Dm", ddlDanhMuc.SelectedValue);

                    cmd.Parameters.AddWithValue("@Gia", Convert.ToDecimal(txtGia.Text));
                    cmd.Parameters.AddWithValue("@Sl", string.IsNullOrEmpty(txtSoLuong.Text) ? 0 : Convert.ToInt32(txtSoLuong.Text));
                    cmd.Parameters.AddWithValue("@Anh", duongDanAnh);
                    cmd.Parameters.AddWithValue("@MoTa", txtMoTa.Text);

                    cmd.ExecuteNonQuery();
                }

                // 4. Hoàn tất
                pnlModal.Visible = false; // Đóng modal
                HienThiDuLieu(); // Load lại bảng
                ThongBao("Lưu dữ liệu thành công!");
            }
            catch (Exception ex)
            {
                ThongBao("Lỗi: " + ex.Message);
            }
        }

        protected void btnCloseModal_Click(object sender, EventArgs e)
        {
            pnlModal.Visible = false;
        }

        // ============================================================
        // 3. CÁC SỰ KIỆN HỖ TRỢ (SEARCH & PAGING)
        // ============================================================
        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            CurrentPage = 1; // Reset về trang 1 khi tìm kiếm
            HienThiDuLieu();
        }

        protected void rptPager_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Page")
            {
                CurrentPage = Convert.ToInt32(e.CommandArgument);
                HienThiDuLieu();
            }
        }

        protected void btnPrev_Click(object sender, EventArgs e)
        {
            if (CurrentPage > 1)
            {
                CurrentPage--;
                HienThiDuLieu();
            }
        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            CurrentPage++;
            HienThiDuLieu();
        }

        // ============================================================
        // HÀM HIỂN THỊ THÔNG BÁO TOAST (THAY THẾ ALERT)
        // ============================================================
        private void ThongBao(string msg)
        {
            // Kiểm tra xem tin nhắn có chứa từ khóa lỗi không để đổi màu icon
            bool isError = msg.ToLower().Contains("lỗi") || msg.ToLower().Contains("không thể") || msg.ToLower().Contains("thất bại");
            string jsBool = isError ? "true" : "false";

            // Gọi hàm Javascript showToast ở client
            string script = $"<script>document.addEventListener('DOMContentLoaded', function() {{ showToast('{msg}', {jsBool}); }}); if(typeof showToast === 'function') {{ showToast('{msg}', {jsBool}); }}</script>";

            litThongBao.Text = script;
        }
    }
}