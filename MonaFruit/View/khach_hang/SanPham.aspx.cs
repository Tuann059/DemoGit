using MonaFruit.View.khach_vang_lai;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MonaFruit.View.khach_hang
{
    public partial class SanPham : System.Web.UI.Page
    {
        private string connStr = ConfigurationManager.ConnectionStrings["MyConnectionString"].ConnectionString;
        private const int PageSize = 9;

        private int CurrentPage
        {
            get { return ViewState["CurrentPage"] != null ? (int)ViewState["CurrentPage"] : 1; }
            set { ViewState["CurrentPage"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCategories();
                LoadProducts();
            }
        }

        // --- 1. LOAD CATEGORIES (FILTER) ---
        private void LoadCategories()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = @"SELECT DISTINCT d.dm_id, d.TenDanhMuc 
                                     FROM DanhMuc d
                                     INNER JOIN SanPham s ON d.dm_id = s.dm_id
                                     ORDER BY d.TenDanhMuc";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    conn.Open();
                    SqlDataReader dr = cmd.ExecuteReader();

                    cblCategories.Items.Clear();
                    while (dr.Read())
                    {
                        int count = GetProductCountByCategory(dr["dm_id"]);

                        if (count > 0)
                        {
                            ListItem item = new ListItem
                            {
                                Text = $"{dr["TenDanhMuc"]} <span class='text-gray-400 text-xs ml-1'>({count})</span>",
                                Value = dr["dm_id"].ToString()
                            };
                            item.Attributes.Add("class", "filter-checkbox py-1");
                            cblCategories.Items.Add(item);
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error LoadCategories: " + ex.Message);
            }
        }

        private int GetProductCountByCategory(object categoryId)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = "SELECT COUNT(*) FROM SanPham WHERE dm_id = @dm_id";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@dm_id", categoryId);
                    conn.Open();
                    return (int)cmd.ExecuteScalar();
                }
            }
            catch { return 0; }
        }

        // --- 2. LOAD PRODUCTS (MAIN) ---
        private void LoadProducts()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    SqlCommand cmd = new SqlCommand();
                    cmd.Connection = conn;

                    string sqlSelect = @"SELECT sp_id, TieuDe, Gia, 
                                                ISNULL(GiamGia, 0) as GiamGia, 
                                                ISNULL(HinhAnh, '/images/no-image.png') as HinhAnh, 
                                                MoTa 
                                         FROM SanPham 
                                         WHERE 1=1";

                    // -- Filter by Category --
                    List<string> selectedCats = GetSelectedCategories();
                    if (selectedCats.Count > 0)
                    {
                        string inClause = string.Join(",", selectedCats);
                        sqlSelect += $" AND dm_id IN ({inClause})";
                    }

                    // -- Filter by Price --
                    if (!string.IsNullOrEmpty(txtMinPrice.Text) && decimal.TryParse(txtMinPrice.Text, out decimal minP))
                    {
                        sqlSelect += " AND Gia >= @MinPrice";
                        cmd.Parameters.AddWithValue("@MinPrice", minP);
                    }
                    if (!string.IsNullOrEmpty(txtMaxPrice.Text) && decimal.TryParse(txtMaxPrice.Text, out decimal maxP))
                    {
                        sqlSelect += " AND Gia <= @MaxPrice";
                        cmd.Parameters.AddWithValue("@MaxPrice", maxP);
                    }

                    // -- Sort --
                    string sortBy = ddlSort.SelectedValue;
                    switch (sortBy)
                    {
                        case "price-asc": sqlSelect += " ORDER BY Gia ASC"; break;
                        case "price-desc": sqlSelect += " ORDER BY Gia DESC"; break;
                        case "name-asc": sqlSelect += " ORDER BY TieuDe ASC"; break;
                        default: sqlSelect += " ORDER BY sp_id DESC"; break;
                    }

                    cmd.CommandText = sqlSelect;
                    conn.Open();

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    // Fix Discount Percentage (e.g., 10 -> 0.1)
                    foreach (DataRow row in dt.Rows)
                    {
                        if (row["GiamGia"] != DBNull.Value)
                        {
                            decimal val = Convert.ToDecimal(row["GiamGia"]);
                            if (val > 1)
                            {
                                row["GiamGia"] = val / 100m;
                            }
                        }
                    }

                    // --- PAGINATION LOGIC ---
                    int totalItems = dt.Rows.Count;
                    lblResultCount.Text = totalItems.ToString();

                    if (totalItems > 0)
                    {
                        pnlEmpty.Visible = false;

                        var pagedRows = dt.AsEnumerable()
                                          .Skip((CurrentPage - 1) * PageSize)
                                          .Take(PageSize);

                        if (pagedRows.Any())
                        {
                            rptProducts.DataSource = pagedRows.CopyToDataTable();
                            rptProducts.DataBind();
                        }
                        else
                        {
                            CurrentPage = 1;
                            LoadProducts();
                            return;
                        }

                        CreatePagination(totalItems);
                    }
                    else
                    {
                        rptProducts.DataSource = null;
                        rptProducts.DataBind();
                        pnlEmpty.Visible = true;
                        rptPagination.Visible = false;
                        btnPrevPage.Visible = false;
                        btnNextPage.Visible = false;
                    }
                }

                upProducts.Update();
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error LoadProducts: " + ex.ToString());
            }
        }

        private List<string> GetSelectedCategories()
        {
            List<string> ids = new List<string>();
            foreach (ListItem item in cblCategories.Items)
            {
                if (item.Selected) ids.Add(item.Value);
            }
            return ids;
        }

        private void CreatePagination(int totalItems)
        {
            int totalPages = (int)Math.Ceiling((double)totalItems / PageSize);

            if (totalPages <= 1)
            {
                rptPagination.Visible = false;
                btnPrevPage.Visible = false;
                btnNextPage.Visible = false;
                return;
            }

            rptPagination.Visible = true;
            btnPrevPage.Visible = true;
            btnNextPage.Visible = true;

            int startPage = Math.Max(1, CurrentPage - 2);
            int endPage = Math.Min(totalPages, startPage + 4);

            if (endPage - startPage < 4)
            {
                startPage = Math.Max(1, endPage - 4);
            }

            List<PageInfo> pages = new List<PageInfo>();
            for (int i = startPage; i <= endPage; i++)
            {
                pages.Add(new PageInfo { PageNumber = i, IsActive = (i == CurrentPage) });
            }

            rptPagination.DataSource = pages;
            rptPagination.DataBind();

            btnPrevPage.Enabled = (CurrentPage > 1);
            btnNextPage.Enabled = (CurrentPage < totalPages);

            if (!btnPrevPage.Enabled) btnPrevPage.CssClass += " opacity-50 cursor-not-allowed";
            else btnPrevPage.CssClass = btnPrevPage.CssClass.Replace(" opacity-50 cursor-not-allowed", "");

            if (!btnNextPage.Enabled) btnNextPage.CssClass += " opacity-50 cursor-not-allowed";
            else btnNextPage.CssClass = btnNextPage.CssClass.Replace(" opacity-50 cursor-not-allowed", "");
        }

        // --- EVENT HANDLERS ---

        protected void ApplyFilters(object sender, EventArgs e)
        {
            CurrentPage = 1;
            LoadProducts();
        }

        protected void ResetFilters(object sender, EventArgs e)
        {
            foreach (ListItem item in cblCategories.Items) item.Selected = false;
            txtMinPrice.Text = "";
            txtMaxPrice.Text = "";
            ddlSort.SelectedIndex = 0;

            CurrentPage = 1;
            LoadProducts();
        }

        protected void ddlSort_SelectedIndexChanged(object sender, EventArgs e)
        {
            CurrentPage = 1;
            LoadProducts();
        }

        protected void rptPagination_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Page")
            {
                CurrentPage = Convert.ToInt32(e.CommandArgument);
                LoadProducts();
                ScriptManager.RegisterStartupScript(this, GetType(), "ScrollTop", "window.scrollTo({ top: 0, behavior: 'smooth' });", true);
            }
        }

        protected void ChangePage(object sender, EventArgs e)
        {
            LinkButton btn = (LinkButton)sender;
            string command = btn.CommandArgument;

            if (command == "prev" && CurrentPage > 1)
            {
                CurrentPage--;
            }
            else if (command == "next")
            {
                CurrentPage++;
            }
            LoadProducts();
            ScriptManager.RegisterStartupScript(this, GetType(), "ScrollTop", "window.scrollTo({ top: 0, behavior: 'smooth' });", true);
        }

        protected void rptProducts_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "AddToCart")
            {
                int spId = Convert.ToInt32(e.CommandArgument);
                AddToCart(spId);
            }
        }

        // FIXED: Thêm TrongLuong mặc định khi thêm từ trang sản phẩm
        private void AddToCart(int productId)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = "SELECT sp_id, TieuDe, Gia, ISNULL(GiamGia, 0) as GiamGia, HinhAnh FROM SanPham WHERE sp_id = @id";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@id", productId);
                    conn.Open();
                    SqlDataReader dr = cmd.ExecuteReader();

                    if (dr.Read())
                    {
                        List<GHItem> cart = Session["GioHang"] as List<GHItem>;
                        if (cart == null) cart = new List<GHItem>();

                        // Tính giá sau giảm giá
                        decimal giaGoc = Convert.ToDecimal(dr["Gia"]);
                        decimal giam = Convert.ToDecimal(dr["GiamGia"]);
                        if (giam > 1) giam = giam / 100m;

                        // Giá 1kg (gốc) - đây chính là giá hiển thị trên trang sản phẩm
                        decimal gia1kg = giaGoc * (1 - giam);

                        // QUAN TRỌNG: Tìm item theo CẢ sp_id VÀ TrongLuong
                        int trongLuongMacDinh = 1000; // MẶC ĐỊNH 1KG khi thêm từ trang sản phẩm
                        GHItem item = cart.FirstOrDefault(x => x.sp_id == productId && x.TrongLuong == trongLuongMacDinh);

                        if (item != null)
                        {
                            // Đã có sản phẩm với trọng lượng này -> tăng số lượng
                            item.SoLuong++;
                        }
                        else
                        {
                            // Chưa có -> thêm mới
                            cart.Add(new GHItem
                            {
                                sp_id = productId,
                                TenSP = dr["TieuDe"].ToString(),
                                Gia = gia1kg,
                                SoLuong = 1,
                                HinhAnh = dr["HinhAnh"].ToString(),
                                TrongLuong = trongLuongMacDinh // Mặc định 1kg
                            });
                        }

                        Session["GioHang"] = cart;

                        // Cập nhật giỏ hàng mini trên header
                        if (Master is MonaFruit.View.khach_vang_lai.Head masterPage)
                        {
                            masterPage.LoadGioHangMini();
                        }

                        string tenSp = dr["TieuDe"].ToString();
                        ScriptManager.RegisterStartupScript(this, GetType(), "Toast",
                            $"alert('Đã thêm \"{tenSp} (1kg)\" vào giỏ hàng!');", true);
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error AddToCart: " + ex.Message);
                ScriptManager.RegisterStartupScript(this, GetType(), "Error",
                    $"alert('Lỗi: {ex.Message}');", true);
            }
        }
    }

    // Class PageInfo
    public class PageInfo
    {
        public int PageNumber { get; set; }
        public bool IsActive { get; set; }
    }
}