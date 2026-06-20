using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31
{
    public partial class CustomerFeedReport : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["custid"] == null)
            {
                Response.Redirect("login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                BindHistoryLog();
            }
        }

        private void BindHistoryLog()
        {
            main cls = new main();
            string activeUser = Session["custid"].ToString();

            // Populates completed data telemetry down to frontend
            RepeaterHistory.DataSource = cls.getCustomerFeedbackReport(activeUser);
            RepeaterHistory.DataBind();
        }
    }
    }
