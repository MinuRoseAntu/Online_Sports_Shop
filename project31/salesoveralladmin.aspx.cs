using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31
{
    public partial class salesoveralladmin : System.Web.UI.Page
    {
        main cls = new main();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                
                LoadOverallFinancials();
            }
        }

        private void LoadOverallFinancials()
        {
            DataTable dt = cls.GetOverallFinancials();
            if (dt != null && dt.Rows.Count > 0)
            {
                decimal totalSales = Convert.ToDecimal(dt.Rows[0]["LifetimeSales"]);

                // 1. Total Sales Label
                lblTotalSales.Text = "₹ " + totalSales.ToString("N2");

                // 2. Total Profit (using your margin logic, e.g., 20%)
                decimal totalProfit = totalSales * 0.20m;
                lblOverallProfit.Text = "₹ " + totalProfit.ToString("N2");

                // 3. Margin (Static or calculated)
                lblMargin.Text = "20.0%";
            }
        }
    }
}