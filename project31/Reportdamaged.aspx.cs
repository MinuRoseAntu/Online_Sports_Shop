using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31
{
    public partial class Reportdamaged : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                main m = new main();
                // Binds using the new dashboard data retrieval method
                Repeater1.DataSource = m.getDamagedProducts();
                Repeater1.DataBind();
            }
        }
    }
}