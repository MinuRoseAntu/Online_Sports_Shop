using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31.customer
{
    public partial class Order_history : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["custid"] == null)
            {
                Response.Redirect("login.aspx");
            }
            if (!IsPostBack)
            {
                main cls = new main();
                //string hid = (string)Session["hid"];
                string custid = (string)Session["custid"];
                if (!IsPostBack)
                {
                    Repeater1.DataSource = cls.OrdHist(custid);
                    Repeater1.DataBind();
                }


            }
        }
    }
    }
