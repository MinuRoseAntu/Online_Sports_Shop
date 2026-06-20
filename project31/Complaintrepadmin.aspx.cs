using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31
{
    public partial class Complaintrepadmin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                main m = new main();
                // DataBind using the new complaint fetch method
                Repeater1.DataSource = m.getComplaints();
                Repeater1.DataBind();
            }
        }
    }
}