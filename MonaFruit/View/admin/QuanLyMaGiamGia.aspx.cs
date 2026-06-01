using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MonaFruit.View.admin
{
    public partial class QuanLyMaGiamGia : System.Web.UI.Page
    {
        string strConn = ConfigurationManager.ConnectionStrings["MyConnectionString"]?.ConnectionString;

        // Lưu ID của voucher đang được thao tác (Sửa/Xóa)
        public int? CurrentId
        {
            get { return ViewState["CurrentId"] as int?; }
            set { ViewState["CurrentId"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindGrid();
            }
        }

        // --- 1. HIỂN THỊ DANH SÁCH VÀ TÌM KIẾM ---
        private void BindGrid()
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                // Truy vấn dựa trên các cột thực tế trong database: v_id, MaGiamGia, GiaTriGiam, NgayBatDau, NgayKetThuc
                string sql = @"SELECT v_id, MaGiamGia, GiaTriGiam, NgayBatDau, NgayKetThuc 
                               FROM Voucher 
                               WHERE (@Keyword = '' OR MaGiamGia LIKE '%' + @Keyword + '%')
                               ORDER BY v_id DESC";

                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    cmd.Parameters.AddWithValue("@Keyword", txtSearch.Text.Trim());
                    try
                    {
                        conn.Open();
                        SqlDataAdapter da = new SqlDataAdapter(cmd);
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        rptVouchers.DataSource = dt;
                        rptVouchers.DataBind();
                        pnlNoData.Visible = dt.Rows.Count == 0;
                    }
                    catch (Exception ex) { ShowError("Lỗi hệ thống: " + ex.Message); }
                }
            }
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e) { BindGrid(); }

        // --- 2. XỬ LÝ SỰ KIỆN CRUD ---
        protected void btnCreateNew_Click(object sender, EventArgs e)
        {
            ResetForm();
            ToggleView(true);
            litFormTitle.Text = "Tạo Voucher Mới";
        }

        protected void rptVouchers_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            if (e.CommandName == "EditItem")
            {
                LoadDataForEdit(id);
            }
            else if (e.CommandName == "DeleteVoucher")
            {
                DeleteVoucher(id);
                BindGrid();
            }
        }

        private void LoadDataForEdit(int id)
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                string sql = "SELECT * FROM Voucher WHERE v_id = @ID";
                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    cmd.Parameters.AddWithValue("@ID", id);
                    try
                    {
                        conn.Open();
                        SqlDataReader dr = cmd.ExecuteReader();
                        if (dr.Read())
                        {
                            CurrentId = id;
                            txtMaGiamGia.Text = dr["MaGiamGia"].ToString();
                            txtGiaTriGiam.Text = Convert.ToDecimal(dr["GiaTriGiam"]).ToString("0.##");

                            if (dr["NgayBatDau"] != DBNull.Value)
                                txtNgayBatDau.Text = Convert.ToDateTime(dr["NgayBatDau"]).ToString("yyyy-MM-dd");

                            if (dr["NgayKetThuc"] != DBNull.Value)
                                txtNgayKetThuc.Text = Convert.ToDateTime(dr["NgayKetThuc"]).ToString("yyyy-MM-dd");

                            ToggleView(true);
                            litFormTitle.Text = "Cập Nhật Thông Tin Voucher";
                        }
                    }
                    catch (Exception ex) { ShowError(ex.Message); }
                }
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtMaGiamGia.Text) || string.IsNullOrWhiteSpace(txtGiaTriGiam.Text))
            {
                ShowError("Vui lòng điền đầy đủ Mã và Giá trị giảm.");
                return;
            }

            using (SqlConnection conn = new SqlConnection(strConn))
            {
                string sql = (CurrentId == null)
                    ? "INSERT INTO Voucher (MaGiamGia, GiaTriGiam, NgayBatDau, NgayKetThuc) VALUES (@Code, @Value, @Start, @End)"
                    : "UPDATE Voucher SET MaGiamGia=@Code, GiaTriGiam=@Value, NgayBatDau=@Start, NgayKetThuc=@End WHERE v_id=@ID";

                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    cmd.Parameters.AddWithValue("@Code", txtMaGiamGia.Text.Trim());
                    cmd.Parameters.AddWithValue("@Value", decimal.Parse(txtGiaTriGiam.Text));
                    cmd.Parameters.AddWithValue("@Start", string.IsNullOrEmpty(txtNgayBatDau.Text) ? (object)DBNull.Value : DateTime.Parse(txtNgayBatDau.Text));
                    cmd.Parameters.AddWithValue("@End", string.IsNullOrEmpty(txtNgayKetThuc.Text) ? (object)DBNull.Value : DateTime.Parse(txtNgayKetThuc.Text));

                    if (CurrentId != null) cmd.Parameters.AddWithValue("@ID", CurrentId);

                    try
                    {
                        conn.Open();
                        cmd.ExecuteNonQuery();
                        btnCancel_Click(null, null);
                    }
                    catch (Exception ex) { ShowError("Lỗi khi lưu: " + ex.Message); }
                }
            }
        }

        private void DeleteVoucher(int id)
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                using (SqlCommand cmd = new SqlCommand("DELETE FROM Voucher WHERE v_id = @ID", conn))
                {
                    cmd.Parameters.AddWithValue("@ID", id);
                    try { conn.Open(); cmd.ExecuteNonQuery(); }
                    catch (Exception ex) { ShowError(ex.Message); }
                }
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ResetForm();
            ToggleView(false);
            BindGrid();
        }

        // --- 3. CÁC HÀM HỖ TRỢ GIAO DIỆN ---
        private void ToggleView(bool showForm)
        {
            viewList.Visible = !showForm;
            viewForm.Visible = showForm;
            btnCreateNew.Visible = !showForm;
            lblMessage.Visible = false;
        }

        private void ResetForm()
        {
            CurrentId = null;
            txtMaGiamGia.Text = string.Empty;
            txtGiaTriGiam.Text = string.Empty;
            txtNgayBatDau.Text = string.Empty;
            txtNgayKetThuc.Text = string.Empty;
        }

        private void ShowError(string msg)
        {
            lblMessage.Text = msg;
            lblMessage.Visible = true;
        }

        // HÀM TÍNH TRẠNG THÁI DUY NHẤT - SỬA LỖI CS0111
        public string CalculateStatus(object start, object end)
        {
            DateTime now = DateTime.Today;
            DateTime? dStart = (start != DBNull.Value && start != null) ? Convert.ToDateTime(start) : (DateTime?)null;
            DateTime? dEnd = (end != DBNull.Value && end != null) ? Convert.ToDateTime(end) : (DateTime?)null;

            if (dEnd.HasValue && now > dEnd.Value)
                return "<span class='inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-gray-100 text-gray-800'>Hết hạn</span>";

            if (dStart.HasValue && now < dStart.Value)
                return "<span class='inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-yellow-100 text-yellow-800'>Chưa diễn ra</span>";

            return "<span class='inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-green-100 text-green-800'>Đang hoạt động</span>";
        }
    }
}