using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31.customer
{
    public partial class deliveryreportcust : System.Web.UI.Page
    {
        main cls = new main();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["custid"] == null)
            {
                Response.Redirect("../login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                BindDeliveryReport();
            }
        }

        private void BindDeliveryReport()
        {
            // ലോഗിൻ ചെയ്ത യൂസറുടെ കസ്റ്റമർ ID പാസ്സ് ചെയ്യുന്നു
            DataTable dt = cls.getcustdeliveryrep(Session["custid"].ToString());

            if (dt != null && dt.Rows.Count > 0)
            {
                RepeaterReport.DataSource = dt;
                RepeaterReport.DataBind();
                phEmpty.Visible = false;
            }
            else
            {
                phEmpty.Visible = true;
            }
        }
    }
}