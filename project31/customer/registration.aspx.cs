using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31.customer
{
    public partial class registration : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            main m1 = new main();
            m1.insertCustomer1(txtFullName.Text, txtEmail.Text, txtMobile.Text, txtPassword.Text);
            Response.Redirect("../customer/login.aspx");
        }
    }
    }
