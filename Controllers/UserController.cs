using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using ThuyTrang_B9.Models;

namespace ThuyTrang_B9.Controllers
{
    public class UserController : Controller
    {
        QLSachEntities db = new QLSachEntities();
        public ActionResult Login()
        {
            return View();
        }
        public ActionResult LoginOnSubmit(FormCollection collection)
        {
            var email = collection["Email"];
            var password=collection["MatKhau"];

            tblKhachHang kh = db.tblKhachHangs.FirstOrDefault(x => x.Email == email && x.MatKhau == password);
            if (kh == null)
            {
                ViewBag.Error = "Thông tin không đúng!";
                return View("Login");
            }
            else
            {
                Session["User"] = kh;
                return RedirectToAction("Index", "Home");

            }
        }

    }
}