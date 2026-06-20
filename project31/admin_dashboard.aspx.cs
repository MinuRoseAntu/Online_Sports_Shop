using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31
{
    public partial class admin_dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Security Check
            if (Session["adminid"] == null)
            {
                Response.Redirect("admin_login.aspx");
            }

            if (!IsPostBack)
            {
                LoadStats();
            }
        }

        private void LoadStats()
        {
            main cls = new main();

            // Fill Labels
            DataTable dtCat = cls.totalcate();
            lblCat.Text = dtCat.Rows[0]["tc"].ToString();

            DataTable dtPrd = cls.totalprd();
            lblPrd.Text = dtPrd.Rows[0]["tp"].ToString();

            DataTable dtCust = cls.totalcust();
            lblCust.Text = dtCust.Rows[0]["tcs"].ToString();

            DataTable dtOrd = cls.totOrd();
            lblSales.Text = dtOrd.Rows[0]["totOrd"].ToString();

            // Fill Recent Orders Table
            gvRecent.DataSource = cls.getRecentOrders();
            gvRecent.DataBind();
        }
    }
}
        