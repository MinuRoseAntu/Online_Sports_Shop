using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Globalization;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31
{
    public partial class damagedprot : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string dam = Request.QueryString["rid2"].ToString();
            main m1 = new main();
            DataTable Dt = new DataTable();
            Dt = m1.getdamDetails(dam);
            if (Dt.Rows.Count > 0)
            {
                Session["pid2"] = Dt.Rows[0]["pid"].ToString();
                Session["date1"] = Dt.Rows[0]["currentdate"].ToString();
                Label1.Text = Dt.Rows[0]["pname"].ToString();
                Label2.Text = Dt.Rows[0]["quantity"].ToString();
                Label3.Text = Dt.Rows[0]["reason"].ToString();
                Label4.Text = Dt.Rows[0]["currentdate"].ToString();
                Label5.Text = Dt.Rows[0]["rid"].ToString();

            }
        }

             protected void Button1_Click(object sender, EventArgs e)
        {
            string dam = Request.QueryString["rid2"].ToString();
            main m1 = new main();
            DateTime date1 = Convert.ToDateTime(Session["date1"]);
           
            m1.insertdamprot(Session["pid2"].ToString(), Label2.Text, Label3.Text, date1, Label5.Text);
            m1.updatedam(Session["pid2"].ToString());
            m1.updatereason(dam);
            Response.Redirect("returnreasonreport.aspx");


                
        }
    }
}