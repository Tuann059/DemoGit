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

        public decimal ThanhTien
        {
            get { return Gia * SoLuong; }
        }
    }
}