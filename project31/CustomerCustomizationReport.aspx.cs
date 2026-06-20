using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31.customer
{
    public partial class CustomerCustomizationReport : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // കസ്റ്റമർ ലോഗിൻ ചെയ്തിട്ടില്ലെങ്കിൽ ലോഗിൻ പേജിലേക്ക് വിടുന്നു
            if (Session["custid"] == null)
            {
                Response.Redirect("../login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                string customerId = Session["custid"].ToString();
                main cls = new main();

                // ഈ കസ്റ്റമറുടെ കസ്റ്റമൈസേഷൻ ഡാറ്റ മാത്രം എടുത്ത് ബൈൻഡ് ചെയ്യുന്നു
                RepeaterCustomer.DataSource = cls.getCustomizationByCustomer(customerId);
                RepeaterCustomer.DataBind();
            }
        }
    }
}