using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31.customer
{
    public partial class deliveryrepcust : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                main cls = new main();
                Repeater1.DataSource = cls.getdeliveryreportcust(Session["custid"].ToString());
                Repeater1.DataBind();
            }
        }
    }
}