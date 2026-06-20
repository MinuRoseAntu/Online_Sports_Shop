using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31.customer
{
    public partial class samplecustmer : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            main cls = new main();
            DataList1.DataSource = cls.getcategory1();
            DataList1.DataBind();
        }
    }
}