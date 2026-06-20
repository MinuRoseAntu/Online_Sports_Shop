using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31.customer
{
    public partial class Feedbackreapeater_cust : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                BindData();
            }
        }

        private void BindData()
        {
            if (Session["custid"] != null)
            {
                main m = new main();
                Repeater1.DataSource = m.getfeedbackdetails(Session["custid"].ToString());
                Repeater1.DataBind();
            }
        }

        protected void btn_feedback_Click(object sender, EventArgs e)
        {
            Button bt = (Button)sender;
            string orderId = bt.CommandName;

            main m = new main();
            //m.cancelorder(orderId);

            //// Using script alert before redirecting
            //string script = "alert('Order Cancelled! Your money will be refunded in 48 hours'); window.location='../refund.aspx';";
            //ClientScript.RegisterStartupScript(this.GetType(), "alert", script, true);
            Response.Redirect("feedback.aspx?oid2=" + orderId);
        }
    }
    }
