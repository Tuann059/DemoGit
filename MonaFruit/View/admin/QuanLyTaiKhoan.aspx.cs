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
    public partial class QuanLyTaiKhoan : System.Web.UI.Page
    {
        string connectionString = ConfigurationManager.ConnectionStrings["MyConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadUsers();
            }
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            LoadUsers();
        }

        private void LoadUsers()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    string query = "SELECT user_id, HoVaTen, Email, SoDienThoai, DiaChi, AnhDaiDien, vt_id, NgayTao FROM Users WHERE 1=1";

                    // 1. Lọc theo từ khóa (Tên, Email, SĐT)
                    if (!string.IsNullOrEmpty(txtSearch.Text.Trim()))
                    {
                        query += " AND (HoVaTen LIKE @Search OR Email LIKE @Search OR SoDienThoai LIKE @Search)";
                    }

                    // 2. Lọc theo Vai trò (vt_id)
                    if (ddlRole.SelectedValue != "")
                    {
                        query += " AND vt_id = @Role";
                    }

                    query += " ORDER BY user_id DESC";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        if (!string.IsNullOrEmpty(txtSearch.Text.Trim()))
                            cmd.Parameters.AddWithValue("@Search", "%" + txtSearch.Text.Trim() + "%");

                        if (ddlRole.SelectedValue != "")
                            cmd.Parameters.AddWithValue("@Role", ddlRole.SelectedValue);

                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            if (dt.Rows.Count > 0)
                            {
                                rptTaiKhoan.DataSource = dt;
                                rptTaiKhoan.DataBind();
                                pnlNoData.Visible = false;
                            }
                            else
                            {
                                rptTaiKhoan.DataSource = null;
                                rptTaiKhoan.DataBind();
                                pnlNoData.Visible = true;
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Lỗi tải dữ liệu: " + ex.Message + "');</script>");
            }
        }

        // --- XỬ LÝ SỰ KIỆN TRONG BẢNG (SỬA / XÓA) ---
        protected void rptTaiKhoan_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            string userId = e.CommandArgument.ToString();

            if (e.CommandName == "EditUser")
            {
                hfCurrentUserId.Value = userId;
                GetUserDetail(userId);
                pnlUpdateModal.Visible = true;
            }
            else if (e.CommandName == "DeleteUser")
            {
                DeleteUser(userId);
            }
        }

        // Lấy chi tiết 1 user đưa lên Modal
        private void GetUserDetail(string id)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                string query = "SELECT HoVaTen, Email, SoDienThoai, DiaChi, AnhDaiDien, vt_id FROM Users WHERE user_id = @Id";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Id", id);
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            txtModalName.Text = reader["HoVaTen"].ToString();
                            txtModalEmail.Text = reader["Email"].ToString();
                            txtModalPhone.Text = reader["SoDienThoai"].ToString();
                            txtModalAddress.Text = reader["DiaChi"].ToString();

                            // Set ảnh đại diện
                            string avatar = reader["AnhDaiDien"].ToString();
                            imgModalAvatar.ImageUrl = string.IsNullOrEmpty(avatar) ?
                                "https://api.dicebear.com/7.x/avataaars/svg?seed=" + txtModalName.Text : avatar;

                            // Set Dropdown vai trò
                            string roleId = reader["vt_id"].ToString();

                            // Clear selection trước khi set
                            ddlModalRole.ClearSelection();

                            ListItem item = ddlModalRole.Items.FindByValue(roleId);
                            if (item != null)
                            {
                                item.Selected = true;
                            }
                        }
                    }
                }
            }
        }

        // Lưu cập nhật
        protected void btnSaveUser_Click(object sender, EventArgs e)
        {
            string userId = hfCurrentUserId.Value;

            if (!string.IsNullOrEmpty(userId))
            {
                try
                {
                    using (SqlConnection conn = new SqlConnection(connectionString))
                    {
                        conn.Open();
                        // Cập nhật thông tin cơ bản và phân quyền (vt_id)
                        string query = @"UPDATE Users 
                                         SET HoVaTen = @Name, 
                                             SoDienThoai = @Phone, 
                                             DiaChi = @Address, 
                                             vt_id = @RoleId 
                                         WHERE user_id = @Id";

                        using (SqlCommand cmd = new SqlCommand(query, conn))
                        {
                            cmd.Parameters.AddWithValue("@Name", txtModalName.Text.Trim());
                            cmd.Parameters.AddWithValue("@Phone", txtModalPhone.Text.Trim());
                            cmd.Parameters.AddWithValue("@Address", txtModalAddress.Text.Trim());

                            int roleId = Convert.ToInt32(ddlModalRole.SelectedValue);
                            cmd.Parameters.AddWithValue("@RoleId", roleId);

                            cmd.Parameters.AddWithValue("@Id", userId);

                            int rowsAffected = cmd.ExecuteNonQuery();

                            if (rowsAffected > 0)
                            {
                                // Dùng ClientScript để hiện thông báo thay vì Response.Write để tránh vỡ giao diện
                                ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Cập nhật tài khoản thành công!');", true);
                            }
                            else
                            {
                                ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Không tìm thấy tài khoản để cập nhật.');", true);
                            }
                        }
                    }
                }
                catch (Exception ex)
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Lỗi: " + ex.Message + "');", true);
                }
            }

            pnlUpdateModal.Visible = false;
            LoadUsers();
        }

        // Xóa user
        private void DeleteUser(string id)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();

                    string query = "DELETE FROM Users WHERE user_id = @Id";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Id", id);
                        cmd.ExecuteNonQuery();
                    }
                }
                ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Đã xóa tài khoản thành công!');", true);
                LoadUsers();
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Không thể xóa tài khoản này (Có thể do ràng buộc dữ liệu đơn hàng). Lỗi: " + ex.Message + "');", true);
            }
        }

        protected void btnCloseModal_Click(object sender, EventArgs e)
        {
            pnlUpdateModal.Visible = false;
        }

        public string GetRoleHtml(object vtIdObj)
        {
            if (vtIdObj == null) return "";

            int vtId = Convert.ToInt32(vtIdObj);

            
            if (vtId == 2)
                return "<span class='inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-emerald-100 text-emerald-800 border border-emerald-200'>Quản trị viên</span>";
            else
                return "<span class='inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-gray-100 text-gray-600 border border-gray-200'>Khách hàng</span>";
        }
    }
}