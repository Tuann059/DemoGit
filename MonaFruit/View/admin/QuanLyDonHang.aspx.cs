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
    public partial class QuanLyDonHang : System.Web.UI.Page
    {
        string connectionString = ConfigurationManager.ConnectionStrings["MyConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDonHang();
            }
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            LoadDonHang();
        }
        protected void rptDonHang_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            // Kiểm tra xem người dùng nhấn nút UpdateStatus
            if (e.CommandName == "UpdateStatus")
            {
                string dhId = e.CommandArgument.ToString();

                // 1. Lưu ID vào HiddenField để lát nữa dùng nút Lưu
                hfCurrentOrderId.Value = dhId;
                litModalOrderId.Text = dhId;

                // 2. Lấy trạng thái hiện tại từ DB để gán vào Dropdown (Optional)
                string currentStatus = GetCurrentStatus(dhId);
                if (!string.IsNullOrEmpty(currentStatus))
                {
                    // Tìm item trong dropdown có text hoặc value trùng và chọn nó
                    ListItem item = ddlUpdateStatus.Items.FindByValue(currentStatus);
                    if (item != null)
                    {
                        ddlUpdateStatus.ClearSelection();
                        item.Selected = true;
                    }
                }

                // 3. Hiển thị Modal
                pnlUpdateModal.Visible = true;
            }
        }
        protected void btnSaveStatus_Click(object sender, EventArgs e)
        {
            string dhId = hfCurrentOrderId.Value;
            string newStatus = ddlUpdateStatus.SelectedValue;

            if (!string.IsNullOrEmpty(dhId))
            {
                try
                {
                    using (SqlConnection conn = new SqlConnection(connectionString))
                    {
                        conn.Open();
                        string query = "UPDATE DonHang SET TrangThai = @TrangThai WHERE Dh_id = @DhId";
                        using (SqlCommand cmd = new SqlCommand(query, conn))
                        {
                            cmd.Parameters.AddWithValue("@TrangThai", newStatus);
                            cmd.Parameters.AddWithValue("@DhId", dhId);
                            cmd.ExecuteNonQuery();
                        }
                    }

                  
                }
                catch (Exception ex)
                {
                    Response.Write("<script>alert('Lỗi cập nhật: " + ex.Message + "');</script>");
                }
            }

            // Ẩn modal và load lại dữ liệu
            pnlUpdateModal.Visible = false;
            LoadDonHang();
        }
        protected void btnCloseModal_Click(object sender, EventArgs e)
        {
            pnlUpdateModal.Visible = false;
        }

        // Hàm phụ lấy trạng thái hiện tại
        private string GetCurrentStatus(string id)
        {
            string status = "";
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                string query = "SELECT TrangThai FROM DonHang WHERE Dh_id = @Id";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Id", id);
                    object result = cmd.ExecuteScalar();
                    if (result != null) status = result.ToString();
                }
            }
            return status;
        }


        private void LoadDonHang()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();

                    // Câu lệnh SQL:
                    // 1. Join DonHang với Users để lấy tên khách.
                    // 2. Tính tổng tiền từ bảng ChiTietDon (Gia * SoLuong).
                    // 3. Có điều kiện lọc theo Trạng thái và Từ khóa tìm kiếm.
                    string query = @"
                        SELECT 
                            d.Dh_id, 
                            d.NgayDat, 
                            d.TrangThai, 
                            d.PhuongThucTT,
                            u.HoVaTen,
                            (SELECT ISNULL(SUM(ct.Gia * ct.SoLuong), 0) FROM ChiTietDon ct WHERE ct.Dh_id = d.Dh_id) as TongTien
                        FROM DonHang d
                        JOIN Users u ON d.user_id = u.user_id
                        WHERE 1=1 
                    ";

                    // Thêm điều kiện lọc nếu có
                    if (ddlStatus.SelectedValue != "")
                    {
                        query += " AND d.TrangThai = @TrangThai";
                    }

                    if (!string.IsNullOrEmpty(txtSearch.Text.Trim()))
                    {
                        query += " AND (d.Dh_id LIKE @Search OR u.HoVaTen LIKE @Search)";
                    }

                    query += " ORDER BY d.NgayDat DESC";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        if (ddlStatus.SelectedValue != "")
                        {
                            cmd.Parameters.AddWithValue("@TrangThai", ddlStatus.SelectedValue);
                        }

                        if (!string.IsNullOrEmpty(txtSearch.Text.Trim()))
                        {
                            cmd.Parameters.AddWithValue("@Search", "%" + txtSearch.Text.Trim() + "%");
                        }

                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            if (dt.Rows.Count > 0)
                            {
                                rptDonHang.DataSource = dt;
                                rptDonHang.DataBind();
                                pnlNoData.Visible = false;
                            }
                            else
                            {
                                rptDonHang.DataSource = null;
                                rptDonHang.DataBind();
                                pnlNoData.Visible = true;
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Xử lý lỗi (ghi log hoặc hiện thông báo)
                Response.Write("<script>alert('Lỗi: " + ex.Message + "');</script>");
            }
        }

        // Hàm Helper: Trả về HTML chứa class màu sắc tương ứng với trạng thái
        // Được gọi trực tiếp từ file .aspx: <%# GetStatusHtml(...) %>
        public string GetStatusHtml(string status)
        {
            string cssClass = "";
            string statusText = status;

            switch (status)
            {
                case "Chờ xác nhận":
                    // Màu vàng (Warning)
                    cssClass = "bg-warning/10 text-yellow-600 dark:text-yellow-400";
                    break;
                case "Đang giao":
                    // Màu xanh dương (Info)
                    cssClass = "bg-info/10 text-info";
                    break;
                case "Đã giao":
                    // Màu xanh lá (Success)
                    cssClass = "bg-success/10 text-success";
                    break;
                case "Đã hủy":
                    // Màu đỏ (Danger)
                    cssClass = "bg-danger/10 text-danger";
                    break;
                default:
                    // Mặc định màu xám
                    cssClass = "bg-gray-100 text-gray-600";
                    break;
            }

            return String.Format("<span class='inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium {0}'>{1}</span>", cssClass, statusText);
        }
    }
}