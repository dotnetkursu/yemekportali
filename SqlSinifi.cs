using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data.SqlClient;

namespace Yemek
{
    public class SqlSinifi
    {
        public SqlConnection Baglanti() {
            //SqlConnection Baglan = new SqlConnection(@"Data Source=Lab07-07;Initial Catalog=YemekTarifiDB;Integrated Security=True");
            SqlConnection Baglan = new SqlConnection(@"Data Source=localhost;Initial Catalog=YemekTarifiDB;Integrated Security=True");
            Baglan.Open();
            return Baglan;
        }
    }
}