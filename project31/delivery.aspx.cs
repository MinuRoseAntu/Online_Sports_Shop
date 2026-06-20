using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31
{
    public partial class viewbooking : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {

                main cls = new main();

                Repeater1.DataSource = cls.getbookdelivery();
                Repeater1.DataBind();
            }
        }

              protected void btn_delivery_Click(object sender, EventArgs e)
        {
            Button bt = new Button();
            bt = (Button)sender;

            main cls = new main();
            cls.deliveryorder(bt.CommandName);
            Repeater1.DataSource = cls.getbookdelivery();
            Repeater1.DataBind();

        }
    }
    }
