using System;
using System.Web.UI;
using System.Web.Security;

namespace Yemek
{
    public partial class Logout : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Oturumu sonlandır
            try {
                Session.Remove("admin");
                Session.Clear();
                Session.Abandon();
                // Eğer Forms auth kullanılıyorsa sign out
                try { FormsAuthentication.SignOut(); } catch { }
                // Tarayıcıdaki oturum çerezi varsa temizle
                if (Request.Cookies["ASP.NET_SessionId"] != null)
                {
                    var c = new System.Web.HttpCookie("ASP.NET_SessionId") { Expires = DateTime.Now.AddDays(-1) };
                    Response.Cookies.Add(c);
                }
            }
            catch { }

            // Giriş sayfasına yönlendir
            Response.Redirect("Login.aspx");
        }
    }
}
