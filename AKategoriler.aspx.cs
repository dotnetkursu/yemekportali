using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Yemek
{
    public partial class AKategoriler : System.Web.UI.Page
    {
        SqlSinifi bgl = new SqlSinifi();

        string id = "";
        string islem = "";
        protected void Page_Load(object sender, EventArgs e)
        {

            // Basit erişim kontrolü: yönetici oturumu yoksa giriş sayfasına yönlendir
            if (Session["admin"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (ImageButton1.Visible == true)
            {
                ImageButton2.Visible = false;
                Panel2.Visible = false;
            }
            if (ImageButton2.Visible == true)
            {
                ImageButton1.Visible = false;
                Panel2.Visible = true;
            }
            if (ImageButton3.Visible == true)
            {
                ImageButton4.Visible = false;
                Panel4.Visible = false;
            }
            if (ImageButton4.Visible == true)
            {
                ImageButton3.Visible = false;
                Panel4.Visible = true;
            }

            if (!IsPostBack)
            {
                id = Request.QueryString["KategoriId"];
                islem = Request.QueryString["islem"];
            }

            if (islem == "sil")
            {
                SqlCommand sqlCommand = new SqlCommand("DELETE FROM Tbl_Kategoriler WHERE KategoriId=@p1", bgl.Baglanti());
                sqlCommand.Parameters.AddWithValue("@p1", id);
                sqlCommand.ExecuteNonQuery();
                bgl.Baglanti().Close();
            }

            // Kategoriler
            SqlCommand komut2 = new SqlCommand("SELECT * FROM Tbl_Kategoriler", bgl.Baglanti());
            SqlDataReader oku = komut2.ExecuteReader();
            DataList2.DataSource = oku;
            DataList2.DataBind();

            bgl.Baglanti().Close();

        }

        protected void btnKategoriEkle_Click(object sender, EventArgs e)
        {

            if (FileUpload1.HasFile)
            {
                string path = Server.MapPath("/Uploads/");
                FileUpload1.SaveAs(path + FileUpload1.FileName);
            }

            SqlCommand cmd = new SqlCommand("INSERT INTO Tbl_Kategoriler (KategoriAd,KategoriAdet,KategoriResim) VALUES (@p3,@p4,@p5)", bgl.Baglanti());
            cmd.Parameters.AddWithValue("@p3", txtKategoriAd.Text);
            cmd.Parameters.AddWithValue("@p4", 2);
            cmd.Parameters.AddWithValue("@p5", FileUpload1.FileName);
            cmd.ExecuteNonQuery();
            bgl.Baglanti().Close();
            Response.Redirect("AKategoriler.aspx");
        }

        protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
        {
            Panel2.Visible = true;
            ImageButton1.Visible = false;
            ImageButton2.Visible = true;
        }

        protected void ImageButton2_Click(object sender, ImageClickEventArgs e)
        {
            Panel2.Visible = false;
            ImageButton2.Visible = false;
            ImageButton1.Visible = true;
        }

        protected void ImageButton3_Click(object sender, ImageClickEventArgs e)
        {
            Panel4.Visible = true;
            ImageButton3.Visible = false;
            ImageButton4.Visible = true;
        }
        protected void ImageButton4_Click(object sender, ImageClickEventArgs e)
        {
            Panel4.Visible = false;
            ImageButton4.Visible = false;
            ImageButton3.Visible = true;
        }
    }
}