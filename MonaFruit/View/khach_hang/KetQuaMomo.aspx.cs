using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MonaFruit.View.khach_hang
{
    public partial class KetQuaMomo : System.Web.UI.Page
    {
        string strConn = ConfigurationManager.ConnectionStrings["MyConnectionString"]?.ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                
                // 1. Lấy các tham số quan trọng
                string errorCode = Request.QueryString["errorCode"]; // 0 là thành công
                string orderId = Request.QueryString["orderId"];     // Mã giao dịch phía Momo
                string message = Request.QueryString["message"];
                string amount = Request.QueryString["amount"];
                string orderInfo = Request.QueryString["orderInfo"]; // Chứa thông tin "Thanh toan don hang #123"

                // Hiển thị thông tin cơ bản
                lblOrderId.Text = orderId;
                lblAmount.Text = string.Format("{0:N0}đ", Convert.ToDecimal(amount));
                lblOrderInfo.Text = orderInfo;

                if (errorCode == "0")
                {
                    // --- THANH TOÁN THÀNH CÔNG ---
                    pnlSuccess.Visible = true;
                    pnlError.Visible = false;

                    // Cập nhật Database
                    // orderInfo có dạng: "Thanh toan don hang #105" -> Cần lấy số 105
                    int dhId = ExtractDonHangId(orderInfo);

                    if (dhId > 0)
                    {
                        UpdateOrderStatus(dhId, "DaXacNhan"); // Hoặc "DaThanhToan" tùy enum của bạn
                    }

                    // Xóa giỏ hàng sau khi thanh toán xong
                    Session["GioHang"] = null;
                }
                else
                {
                    // --- THANH TOÁN THẤT BẠI ---
                    pnlSuccess.Visible = false;
                    pnlError.Visible = true;
                    lblLoi.Text = "Lý do: " + message;
                }
            }
        }

        // Hàm tách mã đơn hàng từ chuỗi orderInfo
        private int ExtractDonHangId(string orderInfo)
        {
            try
            {
                // Giả sử orderInfo là "Thanh toan don hang #105"
                string[] parts = orderInfo.Split('#');
                if (parts.Length > 1)
                {
                    return Convert.ToInt32(parts[1]);
                }
                return 0;
            }
            catch
            {
                return 0;
            }
        }

        // Hàm cập nhật trạng thái đơn hàng trong SQL
        private void UpdateOrderStatus(int dhId, string status)
        {
            using (SqlConnection conn = new SqlConnection(strConn))
            {
                // Cập nhật trạng thái và ghi chú là đã thanh toán Momo
                string sql = @"UPDATE DonHang 
                               SET TrangThai = @Status, 
                                   GhiChu = GhiChu + N' | Đã thanh toán qua MoMo' 
                               WHERE Dh_id = @ID";

                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    cmd.Parameters.AddWithValue("@Status", status);
                    cmd.Parameters.AddWithValue("@ID", dhId);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
            }
        }
    }
}