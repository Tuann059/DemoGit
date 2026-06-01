using MonaFruit.View.khach_hang;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MonaFruit.View.khach_vang_lai
{
    public partial class Head : System.Web.UI.MasterPage
    {
        public string ProductContextJson = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadGioHangMini();
                LoadProductContext();
                CheckUserLogin(); // Kiểm tra đăng nhập
            }
            else
            {
                LoadGioHangMini();
                LoadProductContext();
                CheckUserLogin(); // Cập nhật avatar mỗi lần postback
            }
        }

        // THÊM MỚI: Kiểm tra đăng nhập và hiển thị avatar
        private void CheckUserLogin()
        {
            if (Session["UserName"] != null)
            {
                string userName = Session["UserName"].ToString();

                // Hiển thị panel đã đăng nhập
                pnlLoggedIn.Visible = true;
                pnlLoggedOut.Visible = false;

                // Gán tên người dùng
                lblUserName.Text = userName;

                // Lấy chữ cái đầu tiên cho avatar
                string firstLetter = userName.Length > 0 ? userName.Substring(0, 1).ToUpper() : "U";
                lblAvatarLetter.Text = firstLetter;
            }
            else
            {
                // Hiển thị panel chưa đăng nhập
                pnlLoggedIn.Visible = false;
                pnlLoggedOut.Visible = true;
            }
        }

        // THÊM MỚI: Xử lý đăng xuất
        protected void btnLogout_Click(object sender, EventArgs e)
        {
            // Xóa tất cả session
            Session.Clear();
            Session.Abandon();

            // Chuyển về trang chủ
            Response.Redirect("~/View/khach_hang/TrangChu.aspx");
        }

        private void LoadProductContext()
        {
            try
            {
                StringBuilder sb = new StringBuilder();
                sb.Append("Bạn là trợ lý ảo của MonaFruit. Dưới đây là dữ liệu sản phẩm hiện có:\\n");

                string connStr = ConfigurationManager.ConnectionStrings["MyConnectionString"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    SqlCommand cmd = new SqlCommand("SELECT TieuDe, Gia, MoTa FROM SanPham", conn);
                    SqlDataReader dr = cmd.ExecuteReader();
                    while (dr.Read())
                    {
                        string gia = string.Format("{0:N0}", dr["Gia"]);
                        string moTa = dr["MoTa"].ToString().Replace("\r", "").Replace("\n", " ");
                        sb.Append($"- {dr["TieuDe"]} (Giá: {gia}đ): {moTa}\\n");
                    }
                }
                sb.Append("\\nHãy trả lời ngắn gọn, thân thiện. Có thể dùng Icon.");
                ProductContextJson = sb.ToString();
            }
            catch
            {
                ProductContextJson = "Bạn là trợ lý ảo MonaFruit. Hãy tư vấn nhiệt tình.";
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string keyword = txtSearch.Text.Trim();
            if (!string.IsNullOrEmpty(keyword))
            {
                Response.Redirect("/View/khach_hang/Timkiem.aspx?q=" + Server.UrlEncode(keyword));
            }
        }

        public void LoadGioHangMini()
        {
            List<GHItem> cart = Session["GioHang"] as List<GHItem>;

            if (cart != null && cart.Count > 0)
            {
                rptGioHangMini.DataSource = cart;
                rptGioHangMini.DataBind();

                decimal tongTien = cart.Sum(item => item.ThanhTien);
                int soLuongItem = cart.Sum(item => item.SoLuong);

                if (lblTongTienMini != null) lblTongTienMini.Text = String.Format("{0:N0} đ", tongTien);
                if (lblCartCount != null) lblCartCount.Text = soLuongItem.ToString();
                if (lblEmptyCart != null) lblEmptyCart.Visible = false;
            }
            else
            {
                rptGioHangMini.DataSource = null;
                rptGioHangMini.DataBind();
                if (lblTongTienMini != null) lblTongTienMini.Text = "0 đ";
                if (lblCartCount != null) lblCartCount.Text = "0";
                if (lblEmptyCart != null) lblEmptyCart.Visible = true;
            }
        }

        protected void rptGioHangMini_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Xoa")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                List<GHItem> cart = Session["GioHang"] as List<GHItem>;

                if (cart != null)
                {
                    GHItem item = cart.FirstOrDefault(x => x.sp_id == id);
                    if (item != null)
                    {
                        cart.Remove(item);
                        Session["GioHang"] = cart;
                        LoadGioHangMini();
                    }
                }
            }
        }

        protected void btnTTCN_Click(object sender, EventArgs e)
        {
            Response.Redirect("/View/khach_hang/ThongTinCaNhan.aspx");
        }
    }
}