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
    public partial class ATarifOnerileri : System.Web.UI.Page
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
                SqlCommand sqlCommand = new SqlCommand("DELETE FROM Tbl_Tarifler WHERE TarifId=@p1", bgl.Baglanti());
                sqlCommand.Parameters.AddWithValue("@p1", id);
                sqlCommand.ExecuteNonQuery();
                bgl.Baglanti().Close();
            }

            // Onaylanmamış Yorumlar
            SqlCommand cmd = new SqlCommand("SELECT * FROM Tbl_Tarifler WHERE TarifDurum = 0", bgl.Baglanti());
            SqlDataReader rd = cmd.ExecuteReader();
            DataList1.DataSource = rd;
            DataList1.DataBind();

            bgl.Baglanti().Close();

            // Onaylanmış Yorumlar
            SqlCommand cmd2 = new SqlCommand("SELECT * FROM Tbl_Tarifler WHERE TarifDurum = 1", bgl.Baglanti());
            SqlDataReader rd2 = cmd2.ExecuteReader();
            DataList2.DataSource = rd2;
            DataList2.DataBind();

            bgl.Baglanti().Close();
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