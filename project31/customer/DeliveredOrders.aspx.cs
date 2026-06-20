using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31.customer
{
    public partial class DeliveredOrders : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void feedback_Click(object sender, EventArgs e)
        {
            Button btn = new Button();
            btn = (Button)sender;
            Session["oid"] = btn.CommandName;
            Response.Redirect("~/customer/feedback.aspx");

        }
    }
}