using System;
using System.Collections.Generic;
using System.Deployment.Internal;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using ThuyTrang_B9.Models;

namespace ThuyTrang_B9.Controllers
{
    public class CartController : Controller
    {
        // GET: Cart
        QLSachEntities db = new QLSachEntities();

        public ActionResult Index()
        {
            Cart cart; //Khởi tạo cart
            if (Session["Cart"] == null) //Kiểm tra Session["Cart"] là cái để lưu giỏ hàng
            {
                cart = new Cart(); //Nếu chưa có thì thêm mới dô
            }
            else
            {
                cart = (Cart)Session["Cart"]; //Nếu đã có thì thêm vào Phiên giỏ hàng
            }
            return View(cart);
        }
        public ActionResult AddToCart(int id)
        {
            if (Session["User"] == null) //Kiểm tra xem đã đăng nhập chưa - qua cái Session đã lưu
            {
                return RedirectToAction("Login", "User");
            }
            Cart cart; //Khởi tạo cart
            if (Session["Cart"] == null) //Kiểm tra Session["Cart"] là cái để lưu giỏ hàng
            {
                cart = new Cart(); //Nếu chưa có thì thêm mới dô
            }
            else
            {
                cart = (Cart)Session["Cart"]; //Nếu đã có thì thêm vào Phiên giỏ hàng
            }
            int ketqua = cart.Them(id); //Tạo biến kết quả để xem đã Thêm mã sản phẩm dô chưa
            if (ketqua == -1)
            {
                ViewBag.Error = "Lỗi! Không thêm được";
            }
            else
            {
                Session["Cart"] = cart; //ketqua = 1 => đã lưu vào và gán cái cart vào phiên
            }
            return RedirectToAction("Index", "Home");
        }
        public ActionResult UpdateSl(int id,int type) //type 0: giảm, 1 : tăng
        {
            Cart cart; //Khởi tạo cart
            if (Session["Cart"] == null) //Kiểm tra Session["Cart"] là cái để lưu giỏ hàng
            {
                cart = new Cart(); //Nếu chưa có thì thêm mới dô
            }
            else
            {
                cart = (Cart)Session["Cart"]; //Nếu đã có thì thêm vào Phiên giỏ hàng
            }
            int ketqua = -1;
            if (type == 0)
            {
                ketqua = cart.Giam(id);
            }
            else
            {
                ketqua=cart.Them(id);
            }
            if (ketqua == -1)
            {
                ViewBag.Error = "Lỗi! Không thêm được";
            }
            else
            {
                Session["Cart"] = cart; //ketqua = 1 => đã lưu vào và gán cái cart vào phiên
            }
            return RedirectToAction("Index", "Cart");
        }
        public ActionResult Xoa(int id) //type 0: giảm, 1 : tăng
        {
            Cart cart; //Khởi tạo cart
            if (Session["Cart"] == null) //Kiểm tra Session["Cart"] là cái để lưu giỏ hàng
            {
                cart = new Cart(); //Nếu chưa có thì thêm mới dô
            }
            else
            {
                cart = (Cart)Session["Cart"]; //Nếu đã có thì thêm vào Phiên giỏ hàng
            }
            int ketqua = cart.Xoa(id);
           
            if (ketqua == -1)
            {
                ViewBag.Error = "Lỗi! Không Xóa được";
            }
            else
            {
                Session["Cart"] = cart; //ketqua = 1 => đã lưu vào và gán cái cart vào phiên
            }
            return RedirectToAction("Index", "Cart");
        }
        public ActionResult ThanhToan()
        {
            Cart cart; //Khởi tạo cart
            if (Session["Cart"] == null) //Kiểm tra Session["Cart"] là cái để lưu giỏ hàng
            {
                cart = new Cart(); //Nếu chưa có thì thêm mới dô
            }
            else
            {
                cart = (Cart)Session["Cart"]; //Nếu đã có thì thêm vào Phiên giỏ hàng
            }
            tblKhachHang kh = (tblKhachHang)Session["User"];
            tblHoaDon hd = new tblHoaDon()
            {
                MaKH = kh.MaKH,
                MaNV = 1,
                NgayLap = DateTime.Now,
                TongTien = cart.TongThanhTien(),
                TinhTrang=1,
                DiaChiGiaoHang=kh.DiaChi,
                DaThanhToan=true
            };
            db.tblHoaDons.Add(hd); 
            db.SaveChanges();

            foreach(var sp in cart.list)
            {
                tblChiTietHoaDon ct = new tblChiTietHoaDon()
                {
                    MaHD=hd.MaHD,
                    MaSach=sp.MaSP,
                    SoLuong=sp.SoLuong,
                    GiaBan=sp.Gia
                };
                db.tblChiTietHoaDons.Add(ct);               
            }
            db.SaveChanges();
            Session["Cart"] = new Cart();
            return View("OrderSuccess");
        }
    }
}