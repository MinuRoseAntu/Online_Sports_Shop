using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31.customer
{
    public partial class categorydatewise_report : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Optional: Set default dates (e.g., current month)
                txtFrom.Text = DateTime.Now.AddMonths(-1).ToString("yyyy-MM-dd");
                txtTo.Text = DateTime.Now.ToString("yyyy-MM-dd");
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            if (Session["custid"] == null) return;

            main cls = new main();
            DataTable dt = cls.GetDatewiseReport(
                Session["custid"].ToString(),
                txtFrom.Text,
                txtTo.Text
            );

            if (dt.Rows.Count > 0)
            {
                rptReport.DataSource = dt;
                rptReport.DataBind();
                rptReport.Visible = true;
                lblNoData.Visible = false;
            }
            else
            {
                rptReport.Visible = false;
                lblNoData.Visible = true;
            }
        }
    }
    }
