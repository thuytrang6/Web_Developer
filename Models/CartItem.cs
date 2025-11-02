using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Xml.Serialization;

namespace ThuyTrang_B9.Models
{

    public class CartItem
    {
       public int MaSP { get; set; }
        public string TenSP { get; set; }
        public string Anh { get; set; }
        public decimal Gia { get; set; }
        public int SoLuong { get; set; }
        public decimal ThanhTien
        {
            get
            {
                return SoLuong * Gia;
            }
        }
        QLSachEntities db = new QLSachEntities();

        public CartItem(int id)
        {
            tblSach sach = db.tblSaches.FirstOrDefault(x => x.MaSach == id);
           if(sach !=null)
            {
                MaSP = sach.MaSach;
                TenSP = sach.TenSach;
                Anh=sach.AnhBia;
                Gia=sach.GiaBan.Value;
                SoLuong = 1;
            }
        }
    }
}