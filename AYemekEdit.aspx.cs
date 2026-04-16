using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Yemek
{
    public partial class YemekEdit : System.Web.UI.Page
    {
        private static readonly SqlSinifi bgl = new SqlSinifi();

        string id = string.Empty;
        protected void Page_Load(object sender, EventArgs e)
        {
            // Basit erişim kontrolü: yönetici oturumu yoksa giriş sayfasına yönlendir
            if (Session["admin"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            id = Request.QueryString["id"];
            if (Page.IsPostBack == false)
            {
                SqlCommand cmd = new SqlCommand("SELECT * FROM Tbl_Yemekler WHERE YemekId = @p1", bgl.Baglanti());
                cmd.Parameters.AddWithValue("@p1", id);
                SqlDataReader reader = cmd.ExecuteReader();

                while (reader.Read())
                {
                    lblYemekAd.Text = reader[1].ToString();
                    txtYemekAd.Text = reader[1].ToString();
                    txtYemekMalzeme.Text = reader[2].ToString();
                    txtYemekTarif.Text = reader[3].ToString();
                }
                bgl.Baglanti().Close();
            }
        }

        protected void btnYemekGuncelle_Click(object sender, EventArgs e)
        {
            if (FileUpload1.HasFile)
            {
                string path = Server.MapPath("/Uploads/");
                FileUpload1.SaveAs(path + FileUpload1.FileName);
            }

            SqlCommand cmdupdate = new SqlCommand("UPDATE Tbl_Yemekler SET YemekAd = @p1, YemekMalzeme = @p2, YemekTarif = @p3, YemekResmi = @p4 WHERE YemekId = @p5", bgl.Baglanti());
            cmdupdate.Parameters.AddWithValue("@p1", txtYemekAd.Text);
            cmdupdate.Parameters.AddWithValue("@p2", txtYemekMalzeme.Text);
            cmdupdate.Parameters.AddWithValue("@p3", txtYemekTarif.Text);
            cmdupdate.Parameters.AddWithValue("@p4", FileUpload1.FileName);
            cmdupdate.Parameters.AddWithValue("@p5", id);
            cmdupdate.ExecuteNonQuery();
            bgl.Baglanti().Close();
            Response.Redirect("AYemekler.aspx");
        }
    }
}