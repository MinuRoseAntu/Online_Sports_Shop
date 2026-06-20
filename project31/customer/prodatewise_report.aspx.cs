using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31.customer
{
    public partial class prodatewise_report : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Default to showing the last 7 days of gear purchases
                txtFrom.Text = DateTime.Now.AddDays(-7).ToString("yyyy-MM-dd");
                txtTo.Text = DateTime.Now.ToString("yyyy-MM-dd");
            }
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            if (Session["custid"] == null) return;

            main cls = new main();
            DataTable dt = cls.GetProductDateReport(
                Session["custid"].ToString(),
                txtFrom.Text,
                txtTo.Text
            );

            if (dt.Rows.Count > 0)
            {
                rptProducts.DataSource = dt;
                rptProducts.DataBind();
                rptProducts.Visible = true;
                lblEmpty.Visible = false;
            }
            else
            {
                rptProducts.Visible = false;
                lblEmpty.Visible = true;
            }
        }
    }
    }
