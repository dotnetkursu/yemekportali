using System;
using System.Web;
using System.Web.UI;
using System.Text;
using System.Threading;
using System.Globalization;

namespace Yemek
{
    public partial class Login : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // İçerik kodlamasını ve kültürü UTF-8 / Türkçe olarak ayarla
            //Response.ContentEncoding = Encoding.UTF8;
            //Thread.CurrentThread.CurrentCulture = new CultureInfo("tr-TR");
            //Thread.CurrentThread.CurrentUICulture = new CultureInfo("tr-TR");

            // Eğer zaten giriş yapılmışsa AKategoriler sayfasına yönlendir
            if (Session["admin"] != null)
            {
                Response.Redirect("AKategoriler.aspx");
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string user = txtUser.Text.Trim();
            string pass = txtPass.Text.Trim();

            // Basit sabit kontrol. Gerçek projede veritabanıyla kontrol edin.
            if (user == "admin@ornek.com" && pass == "123.4")
            {
                Session["admin"] = user;
                Response.Redirect("AKategoriler.aspx");
            }
            else
            {
                lblMessage.Text = "Kullanıcı adı veya şifre hatalı.";
            }
        }
    }
}
