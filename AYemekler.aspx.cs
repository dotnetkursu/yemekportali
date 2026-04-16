using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Yemek
{
    public partial class AYemekler : System.Web.UI.Page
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
                id = Request.QueryString["id"];
                islem = Request.QueryString["islem"];
            }

            if (islem == "sil")
            {
                SqlCommand sqlCommand = new SqlCommand("DELETE FROM Tbl_Yemekler WHERE YemekId=@p1", bgl.Baglanti());
                sqlCommand.Parameters.AddWithValue("@p1", id);
                sqlCommand.ExecuteNonQuery();
                bgl.Baglanti().Close();
            }

            // Yemekler
            SqlCommand komut2 = new SqlCommand("SELECT * FROM Tbl_Yemekler", bgl.Baglanti());
            SqlDataReader oku = komut2.ExecuteReader();
            DataList2.DataSource = oku;
            DataList2.DataBind();

            bgl.Baglanti().Close();

            // Kategoriler
            if (!IsPostBack)
            {
                KategoriGetir();
            }
        }
        void KategoriGetir()
        {

            SqlCommand cmd = new SqlCommand("SELECT KategoriId, KategoriAd FROM Tbl_Kategoriler", bgl.Baglanti());

            DropDownListKategori.DataSource = cmd.ExecuteReader();
            DropDownListKategori.DataTextField = "KategoriAd";
            DropDownListKategori.DataValueField = "KategoriID";
            DropDownListKategori.DataBind();

            bgl.Baglanti().Close();

            // 🔹 Default item
            DropDownListKategori.Items.Insert(0,
                new ListItem("Kategori Seçiniz", "0"));
        }

        protected void btnYemekEkle_Click(object sender, EventArgs e)
        {

            if (FileUpload1.HasFile)
            {
                string path = Server.MapPath("/Uploads/");
                FileUpload1.SaveAs(path + FileUpload1.FileName);
            }

            SqlCommand cmd = new SqlCommand("INSERT INTO Tbl_Yemekler (YemekAd,YemekMalzeme,YemekTarif,YemekResmi,KategoriId) VALUES (@p2,@p3,@p4,@p5,@p6)", bgl.Baglanti());
            cmd.Parameters.AddWithValue("@p2", txtYemekAd.Text);
            cmd.Parameters.AddWithValue("@p3", txtYemekMalzeme.Text);
            cmd.Parameters.AddWithValue("@p4", txtYemekTarif.Text);
            cmd.Parameters.AddWithValue("@p5", FileUpload1.FileName);
            cmd.Parameters.AddWithValue("@p6", Convert.ToInt32(DropDownListKategori.SelectedValue));
            cmd.ExecuteNonQuery();
            bgl.Baglanti().Close();

            SqlCommand cmd2 = new SqlCommand("UPDATE Tbl_Kategoriler SET KategoriAdet = KategoriAdet+1 WHERE KategoriId = @p1", bgl.Baglanti());
            cmd2.Parameters.AddWithValue("@p1", DropDownListKategori.SelectedValue);
            cmd2.ExecuteNonQuery();
            bgl.Baglanti().Close();

            Response.Redirect("AYemekler.aspx");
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