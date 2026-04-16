using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace Yemek
{
    public partial class TarifOner : System.Web.UI.Page
    {
        SqlSinifi bgl = new SqlSinifi();
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void btnTarifOner_Click(object sender, EventArgs e)
        {
            SqlCommand cmd = new SqlCommand("insert into Tbl_Tarifler (TarifAd,TarifMalzeme,TarifYapilis,TarifResim,TarifSahip,TarifSahipMail,TarifDurum) values (@p1,@p2,@p3,@p4,@p5,@p6,@p7)", bgl.Baglanti());
            cmd.Parameters.AddWithValue("@p1", txtTarifAd.Text);
            cmd.Parameters.AddWithValue("@p2", txtMalzemeler.Text);
            cmd.Parameters.AddWithValue("@p3", txtYapilis.Text);
            cmd.Parameters.AddWithValue("@p4", FileUploadResim.FileName);
            cmd.Parameters.AddWithValue("@p5", txtTarifOneren.Text);
            cmd.Parameters.AddWithValue("@p6", txtMailAdresi.Text);
            cmd.Parameters.AddWithValue("@p7", 0);
            cmd.ExecuteNonQuery();
            bgl.Baglanti().Close();
            Clear();
            Response.Write("Tarifiniz Alınmış");
        }

        void Clear()
        {
            txtTarifAd.Text= "";
            txtMalzemeler.Text="";
            txtYapilis.Text="";
            txtTarifOneren.Text="";
            txtMailAdresi.Text="";

        }
    }
}