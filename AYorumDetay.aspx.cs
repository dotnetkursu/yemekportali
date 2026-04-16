using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Yemek
{
    public partial class AYorumDetay : System.Web.UI.Page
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

            id = Request.QueryString["id"];
            id = Request.QueryString["id"];
            if (Page.IsPostBack == false)
            {
                SqlCommand cmd = new SqlCommand("SELECT * FROM Tbl_Yorumlar WHERE YorumId = @p1", bgl.Baglanti());
                cmd.Parameters.AddWithValue("@p1", id);
                SqlDataReader reader = cmd.ExecuteReader();

                while (reader.Read())
                {
                    lblYorumAdSoyad.Text = reader["YorumAdSoyad"].ToString();
                    lblYorumMail.Text = reader["YorumMail"].ToString();
                    lblYorumIcerik.Text = reader["YorumIcerik"].ToString();
                    CheckBoxOnay.Checked = Convert.ToBoolean(reader["YorumOnay"]);
                    lblYorumTarih.Text = reader["YorumTarih"].ToString();
                }
                bgl.Baglanti().Close();
            }

        }

        protected void btnOnayla_Click(object sender, EventArgs e)
        {
            SqlCommand cmdupdate = new SqlCommand("UPDATE Tbl_Yorumlar SET YorumOnay = @p1 WHERE YorumId = @p2", bgl.Baglanti());
            cmdupdate.Parameters.AddWithValue("@p1", CheckBoxOnay.Checked);
            cmdupdate.Parameters.AddWithValue("@p2", id);
            cmdupdate.ExecuteNonQuery();
            bgl.Baglanti().Close();
            Response.Redirect("AYorumlar.aspx");
        }
    }
}