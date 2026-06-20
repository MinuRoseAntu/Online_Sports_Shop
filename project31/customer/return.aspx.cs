using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31.customer
{
    public partial class _return : System.Web.UI.Page
    {
        main cls = new main();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["custid"] == null)
            {
                Response.Redirect("../login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                BindData();
            }
        }

        private void BindData()
        {
            // Fetch delivered products
            DataTable dt = cls.getcustdelivery(Session["custid"].ToString());
            Repeater1.DataSource = dt;
            Repeater1.DataBind();
        }

        // THIS IS YOUR CLICK LOGIC
        protected void btnInitiateReturn(object sender, CommandEventArgs e)
        {
            string productName = e.CommandName.ToString();
            string orderId = e.CommandArgument.ToString();
            Response.Redirect("retreason1.aspx?pname=" + Server.UrlEncode(productName) + "&oid=" + orderId);
        }
    }
}