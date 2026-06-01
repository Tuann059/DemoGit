using System;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace MonaFruit.View.khach_hang
{
    [Serializable]
    public class GHItem
    {
        public int sp_id { get; set; }
        public string TenSP { get; set; }
        public string HinhAnh { get; set; }
        public decimal Gia { get; set; }
        public int SoLuong { get; set; }

        // THÊM MỚI: Trọng lượng sản phẩm (đơn vị: gram)
        public int TrongLuong { get; set; } = 250; // Mặc định 250g

        // Tính thành tiền
        public decimal ThanhTien
        {
            get { return Gia * SoLuong; }
        }

        // Hiển thị trọng lượng dạng text đẹp
        public string TrongLuongText
        {
            get
            {
                if (TrongLuong >= 1000)
                {
                    return (TrongLuong / 1000.0) + "kg";
                }
                return TrongLuong + "g";
            }
        }
    }
}