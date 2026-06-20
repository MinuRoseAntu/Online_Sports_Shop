using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.InteropServices;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31.customer
{
    public partial class viewsubcategory : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            main m1 = new main();
            string cid = Request.QueryString["cid"].ToString();
            DataList1.DataSource = m1.viewsubcategory(cid);
            DataList1.DataBind();
        }
        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            main m1 = new main();
            String scid= ((LinkButton)(sender)).CommandArgument.ToString();
            Response.Redirect("viewproduct.aspx?scid=" + scid);
        }
    }
}