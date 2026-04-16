using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Yemek
{
    public partial class AKategoriEdit : System.Web.UI.Page
    {
        SqlSinifi bgl = new SqlSinifi();

        string id = string.Empty;
        protected void Page_Load(object sender, EventArgs e)
        {
            // Basit erişim kontrolü: yönetici oturumu yoksa giriş sayfasına yönlendir
            if (Session["admin"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            id = Request.QueryString["KategoriId"];
            if (Page.IsPostBack == false) {

                SqlCommand cmd = new SqlCommand("SELECT * FROM Tbl_Kategoriler WHERE KategoriId = @p1", bgl.Baglanti());
                cmd.Parameters.AddWithValue("@p1", id);
                SqlDataReader reader = cmd.ExecuteReader();

                while (reader.Read())
                {
                    txtKategoriAd.Text = reader[1].ToString();
                    lblKategoriAd.Text = reader[1].ToString();
                    txtKategoriAdet.Text = reader[2].ToString();
                }
                bgl.Baglanti().Close();
            }
            

        }

        protected void btnKategoriGuncelle_Click(object sender, EventArgs e)
        {
            if (FileUpload1.HasFile)
            {
                string path = Server.MapPath("/Uploads/");
                FileUpload1.SaveAs(path + FileUpload1.FileName);
            }

            SqlCommand cmdupdate = new SqlCommand("UPDATE Tbl_Kategoriler SET KategoriAd = @p1, KategoriAdet = @p2, KategoriResim = @p3 WHERE KategoriId = @p4", bgl.Baglanti());
            cmdupdate.Parameters.AddWithValue("@p1", txtKategoriAd.Text);
            cmdupdate.Parameters.AddWithValue("@p2", txtKategoriAdet.Text);
            cmdupdate.Parameters.AddWithValue("@p3", FileUpload1.FileName);
            cmdupdate.Parameters.AddWithValue("@p4", id);
            cmdupdate.ExecuteNonQuery();
            bgl.Baglanti().Close();
            Response.Redirect("AKategoriler.aspx");
        }
    }
}