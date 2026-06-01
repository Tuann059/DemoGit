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
            }
        }

        private void LoadProductContext() { /* Code cũ giữ nguyên */ }
        protected void btnSearch_Click(object sender, EventArgs e) { /* Code cũ giữ nguyên */ }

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

            // --- SỬA LỖI TẠI ĐÂY ---
            // Chỉ gọi Update() cho UpdatePanel nào có UpdateMode="Conditional"
            if (upCount != null) upCount.Update();

            // Xóa dòng upCart.Update() đi vì upCart đang để UpdateMode="Always" (tự động cập nhật)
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

                        if (Page is GioHang)
                        {
                            Response.Redirect(Request.RawUrl);
                        }
                    }
                }
            }
        }
    }
}