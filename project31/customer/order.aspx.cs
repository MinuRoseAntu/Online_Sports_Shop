using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Reflection.Emit;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31.customer
{
    public partial class order : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindCartData();
            }
        }

        // Helper method to keep code clean and update totals accurately
        private void BindCartData()
        {
            main cls = new main();
            if (Session["custid"] == null) { Response.Redirect("../login.aspx"); return; }

            string customerId = Session["custid"].ToString();

            // Use the NEW join method here
            DataTable dtItems = cls.get_order_with_customization(customerId);
            Repeater1.DataSource = dtItems;
            Repeater1.DataBind();

            // Total calculation logic remains the same
            DataTable dtTotal = cls.gettotal(customerId);
            if (dtTotal.Rows.Count > 0 && dtTotal.Rows[0]["tot"] != DBNull.Value)
            {
                string totalValue = dtTotal.Rows[0]["tot"].ToString();
                Label1.Text = "₹" + totalValue;
                litTotal.Text = "₹" + totalValue;
                Session["total"] = totalValue;
            }
        }
        

        protected void btn_delete_Click(object sender, EventArgs e)
        {
            Button bt = (Button)sender;
            main cls = new main();

            // Delete and refresh
            cls.deleteorder(bt.CommandName);
            BindCartData();
        }

        // Fixes the Button1 error: Redirects to shopping
        protected void Button1_Click(object sender, EventArgs e)
        {
            Response.Redirect("viewcategory.aspx");
        }

        // Fixes the Button2 error: Stores total and proceeds to address
        protected void Button2_Click(object sender, EventArgs e)
        {
            // Remove currency symbol before storing in session if needed
            Session["total"] = litTotal.Text.Replace("₹", "").Replace("$", "");
            Response.Redirect("address.aspx");
        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            Button btn = new Button();
            btn = (Button)sender;
            Session["oid"] = btn.CommandName;
            Response.Redirect("~/customer/feedback.aspx");
        }

        //protected void Repeater1_ItemCommand(object source, RepeaterCommandEventArgs e)
        //{
        //Optional: Handle individual item commands here
        //}
    }
}
