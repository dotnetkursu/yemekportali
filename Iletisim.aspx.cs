using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Yemek
{
    public partial class Iletisim : System.Web.UI.Page
    {

        SqlSinifi bgl = new SqlSinifi();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnGonder_Click(object sender, EventArgs e)
        {

            SqlCommand cmd = new SqlCommand("insert into Tbl_Iletisim (AdSoyad,Email,Konu,Mesaj,MesajTarih) values (@p1,@p2,@p3,@p4,@p5)", bgl.Baglanti());
            cmd.Parameters.AddWithValue("@p1", txtAdSoyad.Text);
            cmd.Parameters.AddWithValue("@p2", txtMail.Text);
            cmd.Parameters.AddWithValue("@p3", txtKonu.Text);
            cmd.Parameters.AddWithValue("@p4", txtMesaj.Text);
            cmd.Parameters.AddWithValue("@p5", DateTime.Now);
            cmd.ExecuteNonQuery();
            bgl.Baglanti().Close();
            Clear();
            //Response.Write("Yorumunuz Eklendi");
        }

        void Clear()
        {
            txtAdSoyad.Text = "";
            txtMail.Text = "";
            txtKonu.Text = "";

        }
    }
}