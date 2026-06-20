using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31.customer
{
    public partial class datewisecustrep : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["custid"] == null)
            {
                Response.Redirect("../login.aspx");
            }
        }

        protected void btnView_Click(object sender, EventArgs e)
        {
            string fromDate = txtFrom.Text;
            string toDate = txtTo.Text;
            string custid = Session["custid"].ToString();

            if (string.IsNullOrEmpty(fromDate) || string.IsNullOrEmpty(toDate))
            {
                // Optional: Add a client-side alert if dates are empty
                return;
            }

            main cls = new main();
            DataTable dt = cls.getCustomerOrdersByDate(custid, fromDate, toDate);

            Repeater1.DataSource = dt;
            Repeater1.DataBind();
        }
    }
}