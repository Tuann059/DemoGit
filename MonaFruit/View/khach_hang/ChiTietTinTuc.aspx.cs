using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace MonaFruit.View.khach_hang
{
    public partial class ChiTietTinTuc : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int newsId = 0;
                if (Request.QueryString["id"] != null)
                {
                    int.TryParse(Request.QueryString["id"], out newsId);
                }

                if (newsId > 0)
                {
                    LoadNewsDetail(newsId);
                    UpdateViewCount(newsId);
                    LoadRelatedPosts(newsId);
                    LoadPopularPosts();
                }
                else
                {
                    Response.Redirect("TinTuc.aspx");
                }
            }
        }

        private void LoadNewsDetail(int newsId)
        {
            try
            {
                string connStr = ConfigurationManager.ConnectionStrings["MyConnectionString"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    string query = @"SELECT tt_id, TieuDe, TomTat, NoiDung, HinhAnh, DanhMuc, 
                                    NgayDang, TacGia, LuotXem 
                                    FROM TinTuc 
                                    WHERE tt_id = @id AND TrangThai = 1";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@id", newsId);
                    SqlDataReader dr = cmd.ExecuteReader();

                    if (dr.Read())
                    {
                        // Basic info
                        lblTitle.Text = dr["TieuDe"].ToString();
                        lblBreadcrumb.Text = dr["TieuDe"].ToString();
                        lblSummary.Text = dr["TomTat"].ToString();
                        litContent.Text = dr["NoiDung"].ToString();
                        imgFeatured.ImageUrl = dr["HinhAnh"].ToString();

                        // Meta info
                        lblAuthor.Text = dr["TacGia"].ToString();
                        lblAuthorName.Text = dr["TacGia"].ToString();
                        lblDate.Text = Convert.ToDateTime(dr["NgayDang"]).ToString("dd/MM/yyyy");
                        lblViews.Text = dr["LuotXem"].ToString();

                        // Category
                        string category = dr["DanhMuc"].ToString();
                        lblCategory.Text = GetCategoryName(category);

                        // Sample tags based on category
                        string[] tags = GetTagsByCategory(category);
                        rptTags.DataSource = tags;
                        rptTags.DataBind();

                        // Set page title
                        Page.Title = dr["TieuDe"].ToString() + " - MonaFruit";
                    }
                    else
                    {
                        Response.Redirect("TinTuc.aspx");
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("LoadNewsDetail Error: " + ex.Message);
                Response.Redirect("TinTuc.aspx");
            }
        }

        private void UpdateViewCount(int newsId)
        {
            try
            {
                string connStr = ConfigurationManager.ConnectionStrings["MyConnectionString"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    string query = "UPDATE TinTuc SET LuotXem = LuotXem + 1 WHERE tt_id = @id";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@id", newsId);
                    cmd.ExecuteNonQuery();
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("UpdateViewCount Error: " + ex.Message);
            }
        }

        private void LoadRelatedPosts(int currentNewsId)
        {
            try
            {
                string connStr = ConfigurationManager.ConnectionStrings["MyConnectionString"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();

                    // Get current news category
                    string categoryQuery = "SELECT DanhMuc FROM TinTuc WHERE tt_id = @id";
                    SqlCommand categoryCmd = new SqlCommand(categoryQuery, conn);
                    categoryCmd.Parameters.AddWithValue("@id", currentNewsId);
                    string category = categoryCmd.ExecuteScalar()?.ToString();

                    // Get related posts
                    string query = @"SELECT TOP 3 tt_id, TieuDe, HinhAnh, NgayDang 
                                    FROM TinTuc 
                                    WHERE tt_id != @id 
                                    AND DanhMuc = @category 
                                    AND TrangThai = 1
                                    ORDER BY NgayDang DESC";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@id", currentNewsId);
                    cmd.Parameters.AddWithValue("@category", category ?? "");

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    rptRelatedPosts.DataSource = dt;
                    rptRelatedPosts.DataBind();
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("LoadRelatedPosts Error: " + ex.Message);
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
                    string query = @"SELECT TOP 4 tt_id, TieuDe, HinhAnh, LuotXem 
                                    FROM TinTuc 
                                    WHERE TrangThai = 1
                                    ORDER BY LuotXem DESC";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    rptPopular.DataSource = dt;
                    rptPopular.DataBind();
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("LoadPopularPosts Error: " + ex.Message);
            }
        }

        private string GetCategoryName(string category)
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

        private string[] GetTagsByCategory(string category)
        {
            switch (category?.ToLower())
            {
                case "health":
                    return new string[] { "Sức khỏe", "Dinh dưỡng", "Vitamin", "Chăm sóc sức khỏe" };
                case "recipe":
                    return new string[] { "Công thức", "Nấu ăn", "Món ngon", "Ẩm thực" };
                case "tips":
                    return new string[] { "Mẹo hay", "Bảo quản", "Chọn mua", "Hướng dẫn" };
                case "promo":
                    return new string[] { "Khuyến mãi", "Giảm giá", "Ưu đãi", "Sale" };
                default:
                    return new string[] { "Trái cây", "MonaFruit", "Tin tức" };
            }
        }
    }
}