using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MonaFruit.View.khach_vang_lai
{
    public partial class TinTuc : System.Web.UI.Page
    {
        private const int PageSize = 6;

        // Đặt là Public để ASPX có thể truy cập (sửa lỗi CS0103)
        public int CurrentPage
        {
            get { return ViewState["CurrentPage"] != null ? (int)ViewState["CurrentPage"] : 1; }
            set { ViewState["CurrentPage"] = value; }
        }

        private string CurrentFilter
        {
            get { return ViewState["CurrentFilter"] != null ? (string)ViewState["CurrentFilter"] : "all"; }
            set { ViewState["CurrentFilter"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadFeaturedPost();
                LoadNews();
                LoadPopularPosts();
            }
        }

        // --- LOAD DỮ LIỆU ---
        private void LoadFeaturedPost()
        {
            try
            {
                string connStr = ConfigurationManager.ConnectionStrings["MyConnectionString"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    string query = @"SELECT TOP 1 tt_id, TieuDe, TomTat, NoiDung, HinhAnh, DanhMuc, 
                                    NgayDang, TacGia, LuotXem 
                                    FROM TinTuc 
                                    ORDER BY LuotXem DESC, NgayDang DESC"; // Lấy bài xem nhiều nhất làm nổi bật

                    SqlCommand cmd = new SqlCommand(query, conn);
                    SqlDataReader dr = cmd.ExecuteReader();

                    if (dr.Read())
                    {
                        imgFeatured.ImageUrl = dr["HinhAnh"].ToString();
                        lblFeaturedDate.Text = Convert.ToDateTime(dr["NgayDang"]).ToString("dd/MM/yyyy");
                        lblFeaturedAuthor.Text = dr["TacGia"].ToString();
                        lblFeaturedViews.Text = dr["LuotXem"].ToString() + " lượt xem";
                        hlFeaturedTitle.Text = dr["TieuDe"].ToString();
                        hlFeaturedTitle.NavigateUrl = "ChiTietTinTuc.aspx?id=" + dr["tt_id"].ToString();
                        lblFeaturedExcerpt.Text = dr["TomTat"].ToString();
                        hlFeaturedReadMore.NavigateUrl = "ChiTietTinTuc.aspx?id=" + dr["tt_id"].ToString();
                        pnlFeaturedPost.Visible = true;
                    }
                    else
                    {
                        pnlFeaturedPost.Visible = false;
                    }
                }
            }
            catch { pnlFeaturedPost.Visible = false; }
        }

        private void LoadNews()
        {
            try
            {
                string connStr = ConfigurationManager.ConnectionStrings["MyConnectionString"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();

                    // 1. Đếm tổng số bài viết
                    string countQuery = "SELECT COUNT(*) FROM TinTuc WHERE 1=1";
                    if (CurrentFilter != "all") countQuery += " AND DanhMuc = @filter";

                    SqlCommand countCmd = new SqlCommand(countQuery, conn);
                    if (CurrentFilter != "all") countCmd.Parameters.AddWithValue("@filter", CurrentFilter);

                    int totalRecords = (int)countCmd.ExecuteScalar();
                    int totalPages = (int)Math.Ceiling((double)totalRecords / PageSize);

                    // 2. Lấy dữ liệu phân trang
                    string query = @"SELECT * FROM (
                                        SELECT ROW_NUMBER() OVER (ORDER BY NgayDang DESC) AS RowNum,
                                        tt_id, TieuDe, TomTat, HinhAnh, DanhMuc, NgayDang, LuotXem
                                        FROM TinTuc 
                                        WHERE 1=1";

                    if (CurrentFilter != "all") query += " AND DanhMuc = @filter";

                    query += @") AS NewsWithRowNum
                               WHERE RowNum BETWEEN @startRow AND @endRow";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    if (CurrentFilter != "all") cmd.Parameters.AddWithValue("@filter", CurrentFilter);

                    cmd.Parameters.AddWithValue("@startRow", (CurrentPage - 1) * PageSize + 1);
                    cmd.Parameters.AddWithValue("@endRow", CurrentPage * PageSize);

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    if (dt.Rows.Count > 0)
                    {
                        rptNews.DataSource = dt;
                        rptNews.DataBind();
                        pnlNoResults.Visible = false;
                        BuildPagination(totalPages);
                    }
                    else
                    {
                        rptNews.DataSource = null;
                        rptNews.DataBind();
                        pnlNoResults.Visible = true;
                        pnlPagination.Visible = false;
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine(ex.Message);
                pnlNoResults.Visible = true;
            }
        }

        private void LoadPopularPosts()
        {
            try
            {
                string connStr = ConfigurationManager.ConnectionStrings["MyConnectionString"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = "SELECT TOP 5 tt_id, TieuDe, HinhAnh, LuotXem FROM TinTuc ORDER BY LuotXem DESC";
                    SqlDataAdapter da = new SqlDataAdapter(query, conn);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    rptPopularPosts.DataSource = dt;
                    rptPopularPosts.DataBind();
                }
            }
            catch { }
        }

        // --- XỬ LÝ SỰ KIỆN ---
        protected void FilterNews(object sender, EventArgs e)
        {
            LinkButton btn = (LinkButton)sender;
            CurrentFilter = btn.CommandArgument;
            CurrentPage = 1;
            ResetTabStyles();
            btn.CssClass = btn.CssClass.Replace("border-transparent", "border-primary text-primary");
            LoadNews();
        }

        private void ResetTabStyles()
        {
            string defaultClass = "px-6 py-3 font-semibold text-gray-600 hover:text-primary border-b-2 border-transparent hover:border-primary transition whitespace-nowrap";
            btnAllNews.CssClass = defaultClass;
            btnHealthNews.CssClass = defaultClass;
            btnRecipeNews.CssClass = defaultClass;
            btnTipsNews.CssClass = defaultClass;
            btnPromoNews.CssClass = defaultClass;
        }

        protected void ChangePage(object sender, EventArgs e)
        {
            LinkButton btn = (LinkButton)sender;
            string direction = btn.CommandArgument;

            if (direction == "prev" && CurrentPage > 1) CurrentPage--;
            else if (direction == "next") CurrentPage++;

            LoadNews();
        }

        protected void rptPagination_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Page")
            {
                CurrentPage = Convert.ToInt32(e.CommandArgument);
                LoadNews();
            }
        }

        // --- HÀM HỖ TRỢ ---
        private void BuildPagination(int totalPages)
        {
            if (totalPages <= 1)
            {
                pnlPagination.Visible = false;
                return;
            }

            pnlPagination.Visible = true;
            btnPrevPage.Enabled = CurrentPage > 1;
            btnNextPage.Enabled = CurrentPage < totalPages;

            List<int> pages = new List<int>();
            for (int i = 1; i <= totalPages; i++)
            {
                pages.Add(i);
            }

            rptPagination.DataSource = pages;
            rptPagination.DataBind();
        }

        // Hàm này được gọi từ giao diện ASPX
        protected string GetCategoryName(string category)
        {
            switch (category?.ToLower())
            {
                case "health": return "Sức khỏe";
                case "recipe": return "Công thức";
                case "tips": return "Mẹo hay";
                case "promo": return "Khuyến mãi";
                default: return "Tin tức";
            }
        }
    }
}