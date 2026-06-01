using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MonaFruit.View.khach_vang_lai
{
    public partial class TinTuc : System.Web.UI.Page
    {
        private const int PageSize = 6;
        private int CurrentPage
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
                                    WHERE NoiBat = 1 
                                    ORDER BY NgayDang DESC";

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
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("LoadFeaturedPost Error: " + ex.Message);
                pnlFeaturedPost.Visible = false;
            }
        }

        private void LoadNews()
        {
            try
            {
                string connStr = ConfigurationManager.ConnectionStrings["MyConnectionString"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();

                    // Count total records
                    string countQuery = @"SELECT COUNT(*) FROM TinTuc WHERE 1=1";
                    if (CurrentFilter != "all")
                    {
                        countQuery += " AND DanhMuc = @filter";
                    }

                    SqlCommand countCmd = new SqlCommand(countQuery, conn);
                    if (CurrentFilter != "all")
                    {
                        countCmd.Parameters.AddWithValue("@filter", CurrentFilter);
                    }
                    int totalRecords = (int)countCmd.ExecuteScalar();
                    int totalPages = (int)Math.Ceiling((double)totalRecords / PageSize);

                    // Get paginated data
                    string query = @"SELECT * FROM (
                                    SELECT ROW_NUMBER() OVER (ORDER BY NgayDang DESC) AS RowNum,
                                    tt_id, TieuDe, TomTat, HinhAnh, DanhMuc, NgayDang, LuotXem
                                    FROM TinTuc 
                                    WHERE 1=1";

                    if (CurrentFilter != "all")
                    {
                        query += " AND DanhMuc = @filter";
                    }

                    query += @") AS NewsWithRowNum
                              WHERE RowNum BETWEEN @startRow AND @endRow";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    if (CurrentFilter != "all")
                    {
                        cmd.Parameters.AddWithValue("@filter", CurrentFilter);
                    }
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
                System.Diagnostics.Debug.WriteLine("LoadNews Error: " + ex.Message);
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
                    conn.Open();
                    string query = @"SELECT TOP 5 tt_id, TieuDe, HinhAnh, LuotXem 
                                    FROM TinTuc 
                                    ORDER BY LuotXem DESC";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    rptPopularPosts.DataSource = dt;
                    rptPopularPosts.DataBind();
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("LoadPopularPosts Error: " + ex.Message);
            }
        }

        protected void FilterNews(object sender, EventArgs e)
        {
            LinkButton btn = (LinkButton)sender;
            CurrentFilter = btn.CommandArgument;
            CurrentPage = 1;

            // Update active tab styling
            ResetTabStyles();
            btn.CssClass = btn.CssClass.Replace("border-transparent", "border-primary text-primary");

            LoadNews();
            upNews.Update();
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

            if (direction == "prev" && CurrentPage > 1)
            {
                CurrentPage--;
            }
            else if (direction == "next")
            {
                CurrentPage++;
            }
            else
            {
                CurrentPage = Convert.ToInt32(direction);
            }

            LoadNews();
            upNews.Update();
        }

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

            StringBuilder sb = new StringBuilder();

            for (int i = 1; i <= totalPages; i++)
            {
                if (i == CurrentPage)
                {
                    sb.AppendFormat("<span class='w-10 h-10 rounded-lg bg-primary text-white flex items-center justify-center font-bold'>{0}</span>", i);
                }
                else
                {
                    sb.AppendFormat("<a href='javascript:void(0)' onclick='__doPostBack(\"{0}\",\"{1}\")' class='w-10 h-10 rounded-lg border border-gray-200 flex items-center justify-center hover:bg-primary hover:text-white hover:border-primary transition'>{1}</a>",
                        btnPrevPage.UniqueID.Replace("btnPrevPage", "pageNum"), i);
                }
            }

            litPageNumbers.Text = sb.ToString();
        }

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