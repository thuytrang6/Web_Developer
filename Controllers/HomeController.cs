using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Helpers;
using System.Web.Mvc;
using System.Web.UI.WebControls;
using ThuyTrang_B9.Models;

namespace ThuyTrang_B9.Controllers
{
    public class HomeController : Controller
    {
        QLSachEntities db = new QLSachEntities();
        public ActionResult Index()
        {
            return View(db.tblSaches.ToList());
        }
        public ActionResult _ChuDe()
        {
            
            return PartialView(db.tblLoaiSaches.ToList());
        }
        public ActionResult TimKiemTheoChuDe(int id)
        {
            List<tblSach> sach=db.tblSaches.Where(x=>x.LoaiSach==id).ToList();
            return View("Index", sach);
        }
        public ActionResult _NhaXuatBan()
        {

            return PartialView(db.tblNXBs.ToList());
        }
        public ActionResult TimKiemTheoNXB(int id)
        {
            List<tblSach> nxb = db.tblSaches.Where(x => x.NXB == id).ToList();
            return View("Index", nxb);
        }
        public ActionResult Details(int id)
        {
            tblSach de = db.tblSaches.FirstOrDefault(x => x.MaSach == id);

            List<tblSach> DSsp=db.tblSaches.Where(x=> x.LoaiSach==de.LoaiSach && x.MaSach != de.MaSach).ToList();
            ViewBag.SanPham = DSsp;
            return View(de);
        }
        public ActionResult TimKiemTheoTen(string keyword)
        {
            List<tblSach> ten = db.tblSaches.Where(x => x.TenSach.ToLower().Contains(keyword.ToLower())).ToList();
            return View("Index", ten);
        }

        public ActionResult TimKiemNangCao(FormCollection collection)
        {
            List<tblSach> list = new List<tblSach>();
            var price = collection["price"];
            int chude = Convert.ToInt32(collection["Chude"]); //Convert là sure phải check vào chọn
            int manxb= Convert.ToInt32(collection["NhaXB"]);

            decimal min = -1;
            decimal max = -1;
            switch (price)
            {
                case "0":
                    min = 0;
                    max = 60000;
                    list = db.tblSaches.Where(x=>x.GiaBan >= min && x.GiaBan < max).ToList();
                    break;
                case "1":
                    min = 60000;
                    max = 120000;
                    list = db.tblSaches.Where(x => x.GiaBan >= min && x.GiaBan < max).ToList();
                    break;
                case "2":
                    min = 120000;
                    
                    list = db.tblSaches.Where(x => x.GiaBan >= min).ToList();
                    break;              
            }
            list = list.FindAll(x => x.LoaiSach == chude && x.NXB==manxb);
            return View("Index", list);
        }
        public ActionResult _TimKiemNangCao()
        {
            ViewBag.ListChuDe = new SelectList(db.tblLoaiSaches.ToList(), "MaLoai", "TenLoai");
            ViewBag.ListNXB = new SelectList(db.tblNXBs.ToList(), "MaNXB", "TenNXB");
            return PartialView();
        }
        //[HttpGet]
        //public ActionResult Login()
        //{
        //    return View();
        //}
        //[HttpPost]
        //public ActionResult Login(string username, string pass)
        //{
        //    var kh = db.tblKhachHangs
        //                .FirstOrDefault(x => x.TenDangNhap == username && x.MatKhau == pass);

        //    if (kh != null)
        //    {
        //        Session["Username"] = kh.TenDangNhap;
        //        Session["HoTen"] = kh.TenKH;

        //        return RedirectToAction("Index", "Home");
        //    }
            
        //    ViewBag.Loi = "Sai tên đăng nhập hoặc mật khẩu";
        //    return View();
            
                
        //}
        //[HttpGet]
        //public ActionResult Register()
        //{
        //    return View();
        //}
        //[HttpPost]
        //public ActionResult Register(string hoten, string tendangnhap, string matkhau, string matkhaunhaplai,
        //                             string email, string diachi, string dienthoai)
        //{
        //    // 1. Kiểm tra dữ liệu nhập vào
        //    if (matkhau != matkhaunhaplai)
        //    {
        //        ViewBag.Error = "Mật khẩu nhập lại không khớp!";
        //        return View();
        //    }

        //    if (db.tblKhachHangs.Any(k => k.TenDangNhap == tendangnhap))
        //    {
        //        ViewBag.Error = "Tên đăng nhập đã tồn tại!";
        //        return View();
        //    }

        //    if (db.tblKhachHangs.Any(k => k.Email == email))
        //    {
        //        ViewBag.Error = "Email đã được sử dụng!";
        //        return View();
        //    }

        //    // 2. Tạo đối tượng khách hàng mới
        //    var kh = new tblKhachHang
        //    {
        //        TenKH = hoten,
        //        TenDangNhap = tendangnhap,
        //        MatKhau = matkhau,  // sau này nên mã hóa
        //        Email = email,
        //        DiaChi = diachi,
        //        DienThoai = dienthoai
        //    };

        //    // 3. Lưu vào database
        //    db.tblKhachHangs.Add(kh);
        //    db.SaveChanges();

        //    return RedirectToAction("Login","Home");
        //}

        //public ActionResult Logout()
        //{
        //    Session.Clear();

        //    return RedirectToAction("Login");
        //}
    }
}