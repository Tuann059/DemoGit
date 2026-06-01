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

namespace MonaFruit.View.admin
{
    public partial class QuanLyBaiViet : System.Web.UI.Page
    {
        // Đổi tên connection string cho khớp với Web.config của bạn
        string strConn = ConfigurationManager.ConnectionStrings["MyConnectionString"]?.ConnectionString;
        private int PageSize = 10;

        public int? CurrentId
        {
            get { return ViewState["CurrentId"] as int?; }
            set { ViewState["CurrentId"] = value; }
        }

        public int CurrentPage
        {
            get { return ViewState["CurrentPage"] == null ? 1 : (int)ViewState["CurrentPage"]; }
            set { ViewState["CurrentPage"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDataFromDB();
            }
        }

        // --- 1. LOAD DỮ LIỆU ---
        private void LoadDataFromDB()
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                // SỬA: Bỏ cột HienThi, thêm TacGia, LuotXem cho đúng Database
                string sql = @"SELECT bv_id, TieuDe, NoiDung, HinhAnh, NgayDang, MoTaNgan, TacGia, LuotXem 
                               FROM BaiViet 
                               WHERE (TieuDe LIKE @Search OR @Search = '')
                               ORDER BY NgayDang DESC";

                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    string searchKeyword = string.IsNullOrEmpty(txtSearch.Text) ? "" : "%" + txtSearch.Text.Trim() + "%";
                    cmd.Parameters.AddWithValue("@Search", searchKeyword);

                    try
                    {
                        conn.Open();
                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);
                            BindDataToRepeater(dt);
                        }
                    }
                    catch (Exception ex)
                    {
                        ShowError("Lỗi tải dữ liệu: " + ex.Message);
                    }
                }
            }
        }

        private void BindDataToRepeater(DataTable dt)
        {
            int totalRecords = dt.Rows.Count;
            if (totalRecords > 0)
            {
                lblNoData.Visible = false;
                pnlPaging.Visible = true;
                int totalPages = (int)Math.Ceiling((double)totalRecords / PageSize);
                if (CurrentPage < 1) CurrentPage = 1;
                if (CurrentPage > totalPages) CurrentPage = totalPages;

                var pagedRows = dt.AsEnumerable().Skip((CurrentPage - 1) * PageSize).Take(PageSize);
                DataTable dtPaged = pagedRows.Any() ? pagedRows.CopyToDataTable() : dt.Clone();

                rptArticles.DataSource = dtPaged;
                rptArticles.DataBind();

                litStart.Text = (((CurrentPage - 1) * PageSize) + 1).ToString();
                litEnd.Text = (((CurrentPage - 1) * PageSize) + dtPaged.Rows.Count).ToString();
                litTotal.Text = totalRecords.ToString();
                BindPagination(totalPages);
            }
            else
            {
                rptArticles.DataSource = null;
                rptArticles.DataBind();
                lblNoData.Visible = true;
                pnlPaging.Visible = false;
            }
        }

        private void BindPagination(int totalPages)
        {
            List<int> pages = new List<int>();
            for (int i = 1; i <= totalPages; i++) pages.Add(i);
            rptPager.DataSource = pages;
            rptPager.DataBind();
            btnPrev.Enabled = CurrentPage > 1;
            btnNext.Enabled = CurrentPage < totalPages;
        }

        // --- 2. SỰ KIỆN KHÁC ---
        protected void txtSearch_TextChanged(object sender, EventArgs e) { CurrentPage = 1; LoadDataFromDB(); }
        protected void rptPager_ItemCommand(object source, RepeaterCommandEventArgs e) { if (e.CommandName == "Page") { CurrentPage = Convert.ToInt32(e.CommandArgument); LoadDataFromDB(); } }
        protected void btnPrev_Click(object sender, EventArgs e) { if (CurrentPage > 1) { CurrentPage--; LoadDataFromDB(); } }
        protected void btnNext_Click(object sender, EventArgs e) { CurrentPage++; LoadDataFromDB(); }

        protected void btnAddNew_Click(object sender, EventArgs e)
        {
            ResetForm();
            viewList.Visible = false;
            viewForm.Visible = true;
            litFormTitle.Text = "Thêm bài viết mới";
            btnAddNew.Visible = false;
        }

        protected void rptArticles_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            if (e.CommandName == "EditItem") LoadArticleForEdit(id);
            else if (e.CommandName == "DeleteItem") DeleteArticle(id);
        }

        // --- 3. LOAD CHI TIẾT ĐỂ SỬA ---
        private void LoadArticleForEdit(int id)
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                string sql = "SELECT * FROM BaiViet WHERE bv_id = @ID";
                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    cmd.Parameters.AddWithValue("@ID", id);
                    conn.Open();
                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.Read())
                    {
                        CurrentId = id;
                        txtTitle.Text = dr["TieuDe"].ToString();
                        txtContent.Text = dr["NoiDung"].ToString();

                        // Load MoTaNgan (Có trong DB của bạn)
                        txtSummary.Text = dr["MoTaNgan"] != DBNull.Value ? dr["MoTaNgan"].ToString() : "";

                        // Lưu ý: Database bạn KHÔNG CÓ cột HienThi, nên bỏ qua việc load check box HienThi

                        string imgPath = dr["HinhAnh"].ToString();
                        hdfCurrentImage.Value = imgPath;
                        if (!string.IsNullOrEmpty(imgPath))
                        {
                            imgPreview.ImageUrl = imgPath;
                            imgPreview.CssClass = imgPreview.CssClass.Replace("hidden", "");
                        }

                        viewList.Visible = false;
                        viewForm.Visible = true;
                        btnAddNew.Visible = false;
                        litFormTitle.Text = "Cập nhật bài viết";
                    }
                }
            }
        }

        // --- 4. LƯU DỮ LIỆU (QUAN TRỌNG NHẤT) ---
        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtTitle.Text)) return;

            string imagePath = hdfCurrentImage.Value;
            if (fileImage.HasFile)
            {
                try
                {
                    string fileName = DateTime.Now.Ticks.ToString() + Path.GetExtension(fileImage.FileName).ToLower();
                    string folderPath = Server.MapPath("~/images/news/");
                    if (!Directory.Exists(folderPath)) Directory.CreateDirectory(folderPath);
                    fileImage.SaveAs(folderPath + fileName);
                    imagePath = "/images/news/" + fileName;
                }
                catch (Exception ex)
                {
                    ShowError("Lỗi upload ảnh: " + ex.Message);
                    return;
                }
            }

            using (SqlConnection conn = new SqlConnection(strConn))
            {
                string sql;
                if (CurrentId == null) // INSERT
                {
                    // SỬA: INSERT khớp với DB của bạn (Bỏ HienThi, thêm TacGia, LuotXem)
                    sql = @"INSERT INTO BaiViet (TieuDe, MoTaNgan, NoiDung, HinhAnh, NgayDang, TacGia, LuotXem) 
                            VALUES (@TieuDe, @MoTaNgan, @NoiDung, @HinhAnh, GETDATE(), @TacGia, 0)";
                }
                else // UPDATE
                {
                    // SỬA: UPDATE khớp với DB (Bỏ HienThi)
                    sql = @"UPDATE BaiViet 
                            SET TieuDe = @TieuDe, 
                                MoTaNgan = @MoTaNgan, 
                                NoiDung = @NoiDung, 
                                HinhAnh = @HinhAnh
                            WHERE bv_id = @ID";
                }

                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    cmd.Parameters.AddWithValue("@TieuDe", txtTitle.Text.Trim());
                    cmd.Parameters.AddWithValue("@MoTaNgan", txtSummary.Text.Trim()); // Cột này có trong DB
                    cmd.Parameters.AddWithValue("@NoiDung", txtContent.Text);

                    // Thêm Tác giả mặc định là Admin (vì Form không có chỗ nhập)
                    if (CurrentId == null)
                    {
                        cmd.Parameters.AddWithValue("@TacGia", "Admin");
                    }

                    if (string.IsNullOrEmpty(imagePath))
                        cmd.Parameters.AddWithValue("@HinhAnh", DBNull.Value);
                    else
                        cmd.Parameters.AddWithValue("@HinhAnh", imagePath);

                    if (CurrentId != null)
                        cmd.Parameters.AddWithValue("@ID", CurrentId);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
            }

            btnCancel_Click(null, null);
            ShowSuccess("Lưu bài viết thành công!");
        }

        private void DeleteArticle(int id)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(strConn))
                {
                    string sql = "DELETE FROM BaiViet WHERE bv_id = @ID";
                    using (SqlCommand cmd = new SqlCommand(sql, conn))
                    {
                        cmd.Parameters.AddWithValue("@ID", id);
                        conn.Open();
                        cmd.ExecuteNonQuery();
                    }
                }
                LoadDataFromDB();
                ShowSuccess("Đã xóa bài viết!");
            }
            catch (Exception ex)
            {
                ShowError("Lỗi khi xóa: " + ex.Message);
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ResetForm();
            txtSearch.Text = string.Empty;
            CurrentPage = 1;
            viewList.Visible = true;
            viewForm.Visible = false;
            btnAddNew.Visible = true;
            LoadDataFromDB();
        }

        private void ResetForm()
        {
            CurrentId = null;
            txtTitle.Text = string.Empty;
            txtSummary.Text = string.Empty;
            txtContent.Text = string.Empty;
            hdfCurrentImage.Value = string.Empty;
            imgPreview.ImageUrl = "";
            if (!imgPreview.CssClass.Contains("hidden")) imgPreview.CssClass += " hidden";
            pnlMessage.Visible = false;
        }

        private void ShowSuccess(string msg)
        {
            lblMessage.Text = msg;
            pnlMessage.Visible = true;
            pnlMessage.CssClass = "mb-6 p-4 rounded-lg border bg-green-100 text-green-700";
        }

        private void ShowError(string msg)
        {
            lblMessage.Text = msg;
            pnlMessage.Visible = true;
            pnlMessage.CssClass = "mb-6 p-4 rounded-lg border bg-red-100 text-red-700";
        }
    }
}