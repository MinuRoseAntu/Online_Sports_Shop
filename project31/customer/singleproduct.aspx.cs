using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Runtime.Remoting.Metadata.W3cXsd2001;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31.customer
{
    public partial class singleproduct : System.Web.UI.Page
    {
        main cls = new main();

        protected void Page_Load(object sender, EventArgs e)
        {
            // Stop if no Product ID is provided in the URL
            if (Request.QueryString["pid"] == null) return;

            string pid = Request.QueryString["pid"].ToString();
            Session["pid"] = pid;

            if (!IsPostBack)
            {
                // 1. Load Sizes into DropDownList1
                DataTable dtSize = cls.GetSizeOfProduct(pid);
                if (dtSize != null && dtSize.Rows.Count > 0)
                {
                    DropDownList1.DataSource = dtSize;
                    DropDownList1.DataTextField = "size";
                    DropDownList1.DataValueField = "size";
                    DropDownList1.DataBind();
                    DropDownList1.Items.Insert(0, new ListItem("--select size--", ""));
                }

                // 2. Load Product Details
                DataTable Dt = cls.editproduct(pid);
                if (Dt != null && Dt.Rows.Count > 0)
                {
                    // Set Image from Base64
                    Image1.ImageUrl = "data:image/png;base64," + Convert.ToBase64String((byte[])Dt.Rows[0]["pimage"]);

                    // Set Labels
                    Label1.Text = Dt.Rows[0]["pname"].ToString();
                    lblDesc.Text = Dt.Rows[0]["description"].ToString();

                    // Price Logic
                    decimal originalPrice = Convert.ToDecimal(Dt.Rows[0]["Pprice"]);
                    lblOriginalPrice.Text = originalPrice.ToString();

                    // Calculate 10% discount for Offer Price
                    decimal offerPrice = originalPrice * 0.90m;
                    Label3.Text = Math.Round(offerPrice).ToString();

                    // Initialize Inputs
                    TextBox4.Text = "1"; // Quantity
                    TextBox3.Text = Label3.Text; // Initial Total Amount
                }
            }
        }

        protected void btnCheckPin_Click(object sender, EventArgs e)
        {
            string pincode = txtPincode.Text.Trim();

            if (!string.IsNullOrEmpty(pincode))
            {
                DataTable dt = cls.getcustpincode(pincode);

                if (dt != null && dt.Rows.Count > 0)
                {
                    // Show the result div
                    divDeliveryResult.Style["display"] = "block";

                    // Fetch delivery data
                    string days = dt.Rows[0]["days"].ToString();
                    string charge = dt.Rows[0]["delcharge"].ToString();

                    // Update Labels
                    DateTime delDate = DateTime.Now.AddDays(Convert.ToInt32(days));
                    lblDeliveryInfo.Text = delDate.ToString("dd-MM-yyyy");
                    lblCharge.Text = "₹" + charge;

                    Session["charge2"] = Convert.ToDecimal(charge);
                    // Update Total Amount to include Shipping Charge
                    decimal offerPrice = Convert.ToDecimal(Label3.Text);
                    int quantity = int.Parse(TextBox4.Text);
                    decimal deliveryFee = Convert.ToDecimal(charge);

                    decimal finalTotal = (offerPrice * quantity) + deliveryFee;
                    TextBox3.Text = finalTotal.ToString();

                    lblexists.Text = "Pincode verified!";
                    lblexists.ForeColor = System.Drawing.Color.LightGreen;
                }
                else
                {
                    divDeliveryResult.Style["display"] = "none";
                    lblexists.Text = "Sorry, delivery not available for this area.";
                    lblexists.ForeColor = System.Drawing.Color.Red;
                }
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            // ADD TO CART
            if (Session["custid"] == null) { Response.Redirect("../login.aspx"); return; }
            if (DropDownList1.SelectedIndex == 0) { lblexists.Text = "Please select a size"; return; }

            SaveToDatabase();
            Response.Redirect("../customer/order.aspx");
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            // BUY NOW
            if (Session["custid"] == null) { Response.Redirect("../login.aspx"); return; }
            if (DropDownList1.SelectedIndex == 0) { lblexists.Text = "Please select a size"; return; }

            SaveToDatabase();

            // Store the final amount (with delivery) for the payment page
            Session["toll"] = TextBox3.Text;

            Response.Redirect("../customer/address.aspx");
        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            // 1. Validation: Ensure user is logged in
            if (Session["custid"] == null)
            {
                Response.Redirect("Session Expired please login again");
                return;
            }
            if (Session["pid"] == null)
            {
                Response.Redirect("product ID is missing");
                return;
            }


            // 2. Size Validation
            if (DropDownList1.SelectedIndex == 0)
            {
                lblexists.Text = "Please select a size before customization";
                lblexists.ForeColor = System.Drawing.Color.Red;
                return;
            }
            string odate = DateTime.Now.ToString("yyyy-MM-dd");
            string custid = Session["custid"].ToString();
            string pid = Request.QueryString["pid"].ToString();


            // 3. Save the base order to the database
            SaveToDatabase();

            // 4. Retrieve the newly created Order ID (oid) to pass to customization
            string uid = Session["custid"].ToString();
            DataTable dtOrder = cls.GetLastOrderId(uid);

            if (dtOrder != null && dtOrder.Rows.Count > 0)
            {
                // 'bid' is the session name we use for the Customization page
                Session["bid"] = dtOrder.Rows[0]["oid"].ToString();

                //string dpid = Session["pid"].ToString();
                //Button bt = new Button();
                //string oid = bt.CommandArgument;
                // Redirects user to customization page with the current product ID
                Response.Redirect("Customization1.aspx");
            }
        }



        private void SaveToDatabase()
        {
            // Safety check for session
            if (Session["pid"] == null || Session["custid"] == null) return;

            string pid = Session["pid"].ToString();
            string uid = Session["custid"].ToString();
            string pname = Label1.Text;
            string qty = TextBox4.Text;
            string price = Label3.Text;     // Unit Price
            decimal charge = Convert.ToDecimal(Session["charge2"]);
            decimal tot = Convert.ToDecimal(TextBox3.Text);
            decimal total = tot + charge;
            string total2 = Convert.ToString(total);
            // Total including delivery
            string size = DropDownList1.SelectedValue;
            string cdate = DateTime.Now.ToString("yyyy-MM-dd");
            Session["protot"] = Convert.ToDecimal(total2);
            // Assuming your main class method is insertord
            //cls.insertorder(uid, pid, cdate, pname, size, qty, price, total);
            Session["oid5"] = cls.insertorder(uid, pid, cdate, pname, size, qty, price, total2.ToString());
        }
    }
}