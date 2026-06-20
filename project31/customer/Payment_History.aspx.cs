using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31.customer
{
    public partial class Payment_History : System.Web.UI.Page
    {
       
        protected void Page_Load(object sender, EventArgs e)
        {
            // Security check
            if (Session["custid"] == null)
            {
                Response.Redirect("login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                BindPaymentHistory();
            }
        }

        private void BindPaymentHistory()
        {
            try
            {
                main cls = new main();
                if (Session["custid"] != null)
                {
                    string custid = Session["custid"].ToString();
                    DataTable dt = cls.GetPaymentHistory(custid);

                    if (dt != null && dt.Rows.Count > 0)
                    {
                        RepeaterPayment.DataSource = dt;
                        RepeaterPayment.DataBind();
                    }
                }
            }
            catch (Exception ex)
            {
                // Log the error or show a message
                Response.Write("Error: " + ex.Message);
            }
        }
    }
}
