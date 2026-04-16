using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace Yemek
{
    public partial class Yemekler : System.Web.UI.Page
    {
        SqlSinifi bgl = new SqlSinifi();

        string kategoriid;

        protected void Page_Load(object sender, EventArgs e)
        {
            kategoriid = Request.QueryString["KategoriId"] ?? "1";

            var conn = bgl.Baglanti();
            try
            {
                // Kategori adını çek
                SqlCommand cmdKat = new SqlCommand("SELECT KategoriAd FROM Tbl_Kategoriler WHERE KategoriId=@p1", conn);
                cmdKat.Parameters.AddWithValue("@p1", kategoriid);
                object katAd = cmdKat.ExecuteScalar();
                if (katAd != null && lblKategori != null)
                {
                    lblKategori.Text = katAd.ToString();
                }

                // Yemekleri getir
                SqlCommand komut = new SqlCommand("SELECT * FROM Tbl_Yemekler WHERE KategoriId=@p1", conn);
                komut.Parameters.AddWithValue("@p1", kategoriid);
                SqlDataReader oku = komut.ExecuteReader();
                DataList2.DataSource = oku;
                DataList2.DataBind();
                oku.Close();
            }
            finally
            {
                conn.Close();
            }

        }
    }
}