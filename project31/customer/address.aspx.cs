using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31.customer
{


    public partial class address : System.Web.UI.Page
    {

        main cls = new main();

        protected void Page_Load(object sender, EventArgs e)
        {
            // Optional: Keeps validation smooth on modern ASP.NET setups
            UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
        }

        protected void txtpincode_TextChanged(object sender, EventArgs e)
        {
            // Reset messages
            lblcheck.Text = "";

            DataTable dt = cls.getcustpincode(txtpincode.Text);
            if (dt.Rows.Count > 0)
            {
                decimal deliveryCharge = Convert.ToDecimal(dt.Rows[0]["delcharge"]);
                lblcheck.Text = "Delivery Charge: ₹" + deliveryCharge;
                lblcheck.ForeColor = System.Drawing.Color.Green;

                // Save the charge in a session so we can add it safely in the final click
                Session["delivery_fee"] = deliveryCharge;
            }
            else
            {
                lblcheck.Text = "No delivery to this location.";
                lblcheck.ForeColor = System.Drawing.Color.Red;
                Session["delivery_fee"] = null;
            }
        }

        protected void btnsave_Click(object sender, EventArgs e)
        {
            // CRITICAL: Stop execution if frontend validations (Required Fields) fail
            if (!Page.IsValid)
            {
                return;
            }

            main cls = new main();
            DataTable dt = cls.getcustpincode(txtpincode.Text);

            if (dt.Rows.Count > 0)
            {
                Label1.Visible = false;


                int baseTotal = Convert.ToInt32(Session["cart_subtotal"] ?? Session["total"] ?? 0);
                int deliveryCharge = Convert.ToInt32(dt.Rows[0]["delcharge"]);

                int finalTotal = baseTotal + deliveryCharge;
                Session["total"] = finalTotal;

                Response.Redirect("payment.aspx?totalamount=" + finalTotal.ToString());
            }
            else
            {
                Label1.Visible = true;
                Label1.Text = "Delivery Not Available ❌";
                Label1.ForeColor = System.Drawing.Color.Red;
            }

        }
    }
}
        
