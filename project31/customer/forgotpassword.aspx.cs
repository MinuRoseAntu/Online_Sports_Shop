using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31.customer
{
    public partial class forgotpassword : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                
            }
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            try
            {
                main m1 = new main();

               
                m1.updatepassword1(txtUsername.Text, txtNewPassword.Text);

                Response.Redirect("login.aspx");
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error updating password: " + ex.Message;
            }
        }
    }
}