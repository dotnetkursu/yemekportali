using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Yemek
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        SqlSinifi bgl = new SqlSinifi();

        string yemekid;
        protected void Page_Load(object sender, EventArgs e)
        {
            yemekid = Request.QueryString["YemekId"] ?? "1";
            SqlCommand kmt = new SqlCommand("SELECT * FROM Tbl_Yemekler WHERE YemekId=@p1", bgl.Baglanti());
            kmt.Parameters.AddWithValue("@p1", yemekid);

            SqlDataReader dr = kmt.ExecuteReader();
            while (dr.Read())
            {
                lblData.Text = dr[1].ToString();
                Image1.ImageUrl = "Uploads/" + dr[4].ToString();
            }
            // Yorumlar
            SqlCommand komut2 = new SqlCommand("Select * From Tbl_Yorumlar WHERE YemekId=@p2", bgl.Baglanti());
            komut2.Parameters.AddWithValue("@p2", yemekid);
            SqlDataReader oku = komut2.ExecuteReader();
            DataList2.DataSource = oku;
            DataList2.DataBind();

            bgl.Baglanti().Close();

        }

        protected void btnYorumEkle_Click(object sender, EventArgs e)
        {
            yemekid = Request.QueryString["YemekId"];

            SqlCommand cmd = new SqlCommand("insert into Tbl_Yorumlar (YorumAdSoyad,YorumMail,YorumIcerik,YemekId,YorumTarih,YorumOnay) values (@p1,@p2,@p3,@p4,@p5,@p6)", bgl.Baglanti());
            cmd.Parameters.AddWithValue("@p1", txtYorumAdSoyad.Text);
            cmd.Parameters.AddWithValue("@p2", txtYorumMail.Text);
            cmd.Parameters.AddWithValue("@p3", txtYorumİcerik.Text);
            cmd.Parameters.AddWithValue("@p4", yemekid);
            cmd.Parameters.AddWithValue("@p5", DateTime.Now);
            cmd.Parameters.AddWithValue("@p6", 0);
            cmd.ExecuteNonQuery();
            bgl.Baglanti().Close();
            Clear();
            //Response.Write("Yorumunuz Eklendi");
        }

        void Clear()
        {
            txtYorumAdSoyad.Text = "";
            txtYorumMail.Text = "";
            txtYorumİcerik.Text = "";

        }
    }
}