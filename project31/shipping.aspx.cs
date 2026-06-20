using System;
using System.Collections.Generic;
using System.Linq;
using System.Security.Cryptography;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31
{
    public partial class shipping : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {

                main cls = new main();

                Repeater1.DataSource = cls.getbookshipping();
                Repeater1.DataBind();
            }
        }
        protected void btn_shipping_Click(object sender, EventArgs e)
        {
            Button bt = new Button();
            bt = (Button)sender;

            main cls = new main();
            cls.shiporder(bt.CommandName);
            Repeater1.DataSource = cls.getorderByShip();
            Repeater1.DataBind();

            Response.Redirect("delivery.aspx");

        }
    }
    }
