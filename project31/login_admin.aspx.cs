using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31
{
    public partial class login_admin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Optional: Clear session on load to ensure fresh login
            if (!IsPostBack)
            {
                Session.Clear();
            }
        }

        protected void btnAdminLogin_Click(object sender, EventArgs e)
        {
            // Simple validation check
            if (string.IsNullOrEmpty(txtUsername.Text) || string.IsNullOrEmpty(txtPassword.Text))
            {
                Label1.Text = "Please provide all credentials.";
                return;
            }

            // Logic Recommendation:
            // Use your 'main' class here to check database.
            // Example:
            /*
            main cls = new main();
            if(cls.CheckAdmin(txtUsername.Text, txtPassword.Text)) {
                Session["adminid"] = txtUsername.Text;
                Response.Redirect("admin_dashboard.aspx");
            } else {
                Label1.Text = "Access Denied: Invalid Credentials.";
            }
            */

            // Temporary Hardcoded check for testing:
            if (txtUsername.Text == "admin" && txtPassword.Text == "123")
            {
                Session["adminid"] = "admin";
                Response.Redirect("admin_dashboard.aspx");
            }
            else
            {
                Label1.Text = "Authentication Failed. Try again.";
            }
        }
    }
}
        