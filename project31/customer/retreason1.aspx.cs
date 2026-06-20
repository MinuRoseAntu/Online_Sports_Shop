using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31.customer
{
    public partial class retreason1 : System.Web.UI.Page
    {
        main cls = new main();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Retrieve product name from URL for display
                if (Request.QueryString["pname"] != null)
                {
                    txtProductName.Text = Server.UrlDecode(Request.QueryString["pname"]);
                }
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string oid = Request.QueryString["oid"];
            string pid = Request.QueryString["pid"];
            string reason = TextBox1.Text;

            // Validation: Ensure we have data
            if (string.IsNullOrEmpty(pid) || string.IsNullOrEmpty(oid) || string.IsNullOrEmpty(reason))
            {
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Missing order data or reason.');", true);
                return;
            }

            try
            {
                string cdate = DateTime.Now.ToString("yyyy-MM-dd");
                string rdate = DateTime.Now.AddDays(7).ToString("yyyy-MM-dd");
                cls.returmbycust(oid);
                // Call Main Class
                cls.insertreason(oid, pid, reason, cdate, rdate);

                // SUCCESS MESSAGE & REDIRECT
                string script = "alert('Return request submitted successfully!'); window.location='../customer/return.aspx';";
                ClientScript.RegisterStartupScript(this.GetType(), "Success", script, true);
            }
            catch (Exception ex)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "Error", "alert('Error: " + ex.Message + "');", true);
            }
        }

         
        }
    }
