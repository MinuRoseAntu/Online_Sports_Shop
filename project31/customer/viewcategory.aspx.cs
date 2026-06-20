using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31.customer
{
    public partial class viewcategory : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack)
            {
                main m1 = new main();
                DataList1.DataSource = m1.getcategory1();
                DataList1.DataBind();
            }
           
        }

        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            String cid = ((LinkButton)(sender)).CommandArgument.ToString();

            Response.Redirect("viewsubcategory.aspx?cid=" + cid);
        }
    }
}