using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MonaFruit.View.admin
{
    public partial class QuanLyDanhMucSP : System.Web.UI.Page
    {
        string connectionString = ConfigurationManager.ConnectionStrings["MyConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadData();
            }
        }

        private void LoadData(string sort = "TieuDe ASC")
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    // Select columns matching your DB structure
                    // Column 'SoLuong' is available in the table, no need for COUNT()
                    string query = @"
                        SELECT dm_id, TieuDe, MoTa, SoLuong
                        FROM DanhMucSp
                        WHERE TieuDe LIKE @Search
                        ORDER BY " + sort;

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@Search", "%" + txtSearch.Text.Trim() + "%");

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    rptDanhMuc.DataSource = dt;
                    rptDanhMuc.DataBind();
                }
            }
            catch (Exception ex)
            {
                // Display error alert if any
                Response.Write($"<script>alert('Lỗi tải dữ liệu: {ex.Message}');</script>");
            }
        }

        // --- SORTING & SEARCHING ---
        protected void btnSearch_Click(object sender, EventArgs e) => LoadData();
        protected void btnSortName_Click(object sender, EventArgs e) => LoadData("TieuDe ASC");
        protected void btnSortCount_Click(object sender, EventArgs e) => LoadData("SoLuong DESC");

        // --- ADD NEW ---
        protected void btnAddNew_Click(object sender, EventArgs e)
        {
            hfCatId.Value = ""; // Reset ID
            txtTenDM.Text = "";
            txtMoTaDM.Text = "";
            litModalTitle.Text = "Thêm danh mục mới";

            // Open Modal via JS
            ScriptManager.RegisterStartupScript(this, GetType(), "OpenModal", "openModal();", true);
        }

        // --- EDIT / DELETE ---
        protected void rptDanhMuc_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditCat")
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    SqlCommand cmd = new SqlCommand("SELECT * FROM DanhMucSp WHERE dm_id = @ID", conn);
                    cmd.Parameters.AddWithValue("@ID", id);
                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.Read())
                    {
                        hfCatId.Value = id.ToString();
                        txtTenDM.Text = dr["TieuDe"].ToString();
                        txtMoTaDM.Text = dr["MoTa"].ToString();
                        litModalTitle.Text = "Cập nhật danh mục";
                    }
                }
                ScriptManager.RegisterStartupScript(this, GetType(), "OpenModal", "openModal();", true);
            }
            else if (e.CommandName == "DeleteCat")
            {
                try
                {
                    using (SqlConnection conn = new SqlConnection(connectionString))
                    {
                        conn.Open();
                        // Delete query
                        SqlCommand cmd = new SqlCommand("DELETE FROM DanhMucSp WHERE dm_id = @ID", conn);
                        cmd.Parameters.AddWithValue("@ID", id);
                        cmd.ExecuteNonQuery();
                    }
                    LoadData();
                }
                catch (Exception ex)
                {
                    Response.Write($"<script>alert('Lỗi xóa: {ex.Message}');</script>");
                }
            }
        }

        // --- SAVE (ADD/EDIT) ---
        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    SqlCommand cmd = new SqlCommand();
                    cmd.Connection = conn;

                    if (string.IsNullOrEmpty(hfCatId.Value))
                    {
                        // INSERT
                        cmd.CommandText = "INSERT INTO DanhMucSp (TieuDe, MoTa, SoLuong) VALUES (@Ten, @MoTa, 0)";
                    }
                    else
                    {
                        // UPDATE
                        cmd.CommandText = "UPDATE DanhMucSp SET TieuDe = @Ten, MoTa = @MoTa WHERE dm_id = @ID";
                        cmd.Parameters.AddWithValue("@ID", hfCatId.Value);
                    }

                    cmd.Parameters.AddWithValue("@Ten", txtTenDM.Text.Trim());
                    cmd.Parameters.AddWithValue("@MoTa", txtMoTaDM.Text.Trim());

                    cmd.ExecuteNonQuery();
                }
                LoadData();
            }
            catch (Exception ex)
            {
                Response.Write($"<script>alert('Lỗi lưu: {ex.Message}');</script>");
            }
        }
    }
}