using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31.customer
{
    public partial class login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
        }
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            main m1 = new main();
            DataTable dt = new DataTable();
            dt = m1.login(txtEmail.Text, txtPassword.Text);
            if (dt.Rows.Count > 0)
            {
                Session["cname"] = txtEmail.Text;
                Session["custid"] = dt.Rows[0]["custid"].ToString();
                Session["fullname"] = dt.Rows[0]["fullname"].ToString();
                Response.Redirect("home_cust2.aspx");
            }
            else
            {
                lblMessage.Text = "Invalid Username or Password";
            }

        }
    
    }
}