using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace project31
{
    public class Connection
    {
        protected SqlConnection sqlcon = new SqlConnection();


        public Connection()
        {
            sqlcon = new SqlConnection(ConfigurationManager.AppSettings["con"].ToString());
            sqlcon.Open();
        }
    }
}