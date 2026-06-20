using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31.customer
{
    public partial class viewproduct : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            main m1 = new main();
            string scid = Request.QueryString["scid"].ToString();
            DataList1.DataSource = m1.viewproduct1(scid);
            DataList1.DataBind();
        }
        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            main m1 = new main();
            String pidd = ((LinkButton)(sender)).CommandArgument.ToString();
            Response.Redirect("singleproduct.aspx?pid=" + pidd);
        }
    }
}