using project31;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31
{
    public partial class datereportadmin : System.Web.UI.Page
    {
        main cls = new main();
        protected void Page_Load(object sender, EventArgs e)
        {
            // Security Check: Standard for your Admin pages
            if (Session["adminid"] == null)
            {
                Response.Redirect("admin_login.aspx");
            }

            if (!IsPostBack)
            {
                // Initial load of the Metric Cards
                LoadPerformanceStats();
            }
        }

        private void LoadPerformanceStats()
        {
            // Using your pattern of calling a function from the main class
            // Note: You must add 'GetPerformanceStats' to your main.cs
            DataTable dt = cls.GetPerformanceStats();

            if (dt != null && dt.Rows.Count > 0)
            {
                // Mapping data to the Kinetic Metric Cards
                decimal monthlyRev = dt.Rows[0]["MonthlyRev"] != DBNull.Value ? Convert.ToDecimal(dt.Rows[0]["MonthlyRev"]) : 0;

                // 1. Total Amount This Month
                lblMonthlyRevenue.Text = "₹ " + monthlyRev.ToString("N2");

                // 2. Profit Calculation (Example: 20% margin)
                decimal profit = monthlyRev * 0.20m;
                lblProfit.Text = "₹ " + profit.ToString("N2");

                // 3. Sales Percentage (Placeholder for trend logic)
                lblSalesPercent.Text = "14.2%";

                // 4. Other Order Stats (Count of orders this month)
                lblOrderPercent.Text = dt.Rows[0]["TotalOrders"].ToString() + " Units";
            }
        }



        protected void Button1_Click(object sender, EventArgs e)
        {
            string fromDate = txtFrom.Text;
            string toDate = txtTo.Text;

            if (string.IsNullOrEmpty(fromDate) || string.IsNullOrEmpty(toDate))
            {
                return; // Handle empty dates
            }

            main cls = new main();
            // 1. Fetch the filtered data
            DataTable dt = cls.getOrderDate(fromDate, toDate);

            // 2. Bind to Repeater
            Repeater1.DataSource = dt;
            Repeater1.DataBind();

            // 3. Calculate metrics based on THIS specific data
            CalculateFilteredMetrics(dt);
        }

        private void CalculateFilteredMetrics(DataTable dt)
        {
            decimal totalRevenue = 0;
            int totalOrders = dt.Rows.Count;
            int totalQty = 0;

            foreach (DataRow row in dt.Rows)
            {
                // Add up Total Amount
                if (row["total_amt"] != DBNull.Value)
                    totalRevenue += Convert.ToDecimal(row["total_amt"]);

                // Add up Quantity
                if (row["quantity"] != DBNull.Value)
                    totalQty += Convert.ToInt32(row["quantity"]);
            }

            // 1. Update Monthly Revenue Label (Displaying as Filtered Revenue)
            lblMonthlyRevenue.Text = "₹ " + totalRevenue.ToString("N2");

            // 2. Calculate Profit (Example: 20% of revenue)
            decimal profit = totalRevenue * 0.20m;
            lblProfit.Text = "₹ " + profit.ToString("N2");

            // 3. Update Order Velocity (Shows count of items in this date range)
            lblOrderPercent.Text = totalOrders.ToString() + " Orders";

            // 4. Sales Conversion (Using total quantity as a performance metric here)
            lblSalesPercent.Text = totalQty.ToString() + " Items";
        }
    }
}


