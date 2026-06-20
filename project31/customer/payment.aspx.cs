using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31.customer
{
    public partial class payment : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                if (Session["toll"] != null)
                {
                    txtTotalAmount.Text = Session["toll"].ToString();
                }
                else
                {
                    txtTotalAmount.Text = Session["total"].ToString();
                }
            }
        }

        protected void btnPay_Click(object sender, EventArgs e)
        {
           

            main cl=new main();
            cl.updatePayment(Session["custid"].ToString());
            Response.Redirect("paymentsuccess.aspx");
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("viewcategory.aspx");
        }
    }
    }