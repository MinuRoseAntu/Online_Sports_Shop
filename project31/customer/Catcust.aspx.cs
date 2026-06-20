using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31.customer
{
    public partial class Catcust : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            main cls = new main();
            String dpid = Request.QueryString["dpid"].ToString();

            DataList1.DataSource = cls.getcatitem(dpid);
            DataList1.DataBind();

        }

        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            String did = ((LinkButton)(sender)).CommandArgument.ToString();
            // Session["cid"] = b;
            Response.Redirect("procust.aspx?did=" + did);
        }


    }
}
