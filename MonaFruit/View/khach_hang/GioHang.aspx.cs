using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MonaFruit.View.khach_hang
{
    public partial class GioHang : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadGioHang();
            }
        }

        private void LoadGioHang()
        {
            // Lấy danh sách giỏ hàng từ Session
            List<GHItem> cart = Session["GioHang"] as List<GHItem>;

            if (cart != null && cart.Count > 0)
            {
                // Có sản phẩm -> Hiển thị Repeater
                rptGioHang.DataSource = cart;
                rptGioHang.DataBind();

                // Tính tổng tiền
                decimal tongTien = cart.Sum(item => item.ThanhTien);
                int tongSoLuong = cart.Sum(item => item.SoLuong);

                lblTongTien.Text = String.Format("{0:N0} đ", tongTien);
                lblTongSoLuong.Text = tongSoLuong.ToString();

                pnlGioHangRong.Visible = false;
                pnlTongTien.Visible = true;
            }
            else
            {
                // Giỏ hàng rỗng
                rptGioHang.DataSource = null;
                rptGioHang.DataBind();

                lblTongSoLuong.Text = "0";
                pnlGioHangRong.Visible = true;
                pnlTongTien.Visible = false;
            }
        }

        // Xử lý sự kiện khi bấm nút Tăng/Giảm/Xóa
        protected void rptGioHang_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            // QUAN TRỌNG: CommandArgument giờ là "sp_id,TrongLuong"
            string[] args = e.CommandArgument.ToString().Split(',');
            if (args.Length != 2) return;

            int id = Convert.ToInt32(args[0]);
            int trongLuong = Convert.ToInt32(args[1]);

            List<GHItem> cart = Session["GioHang"] as List<GHItem>;
            if (cart == null) return;

            // Tìm sản phẩm trong giỏ theo CẢ sp_id VÀ TrongLuong
            GHItem item = cart.FirstOrDefault(x => x.sp_id == id && x.TrongLuong == trongLuong);

            if (item != null)
            {
                switch (e.CommandName)
                {
                    case "Tang":
                        item.SoLuong++;
                        break;

                    case "Giam":
                        if (item.SoLuong > 1)
                            item.SoLuong--;
                        else
                            cart.Remove(item); // Nếu giảm về 0 thì xóa luôn
                        break;

                    case "Xoa":
                        cart.Remove(item);
                        break;
                }

                // Cập nhật lại Session
                Session["GioHang"] = cart;

                // Tải lại giao diện
                LoadGioHang();
            }
        }
    }
}