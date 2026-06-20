using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31
{
    public partial class AdminCustomization : System.Web.UI.Page
    {
        main cls = new main();
        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {

                main cls = new main();

                Repeater1.DataSource = cls.getcustomadmin();
                Repeater1.DataBind();
            }
        }

        protected void btn_approved_Click(object sender, EventArgs e)
        {
            Button bt = new Button();
            bt = (Button)sender;

            main cls = new main();
            cls.custmorder31(bt.CommandArgument);
            Repeater1.DataSource = cls.getcustomadmin();
            Repeater1.DataBind();

            Response.Redirect("shipping.aspx");

        }

        protected void btn_reject_Click(object sender, EventArgs e)
        {
            Button bt = new Button();
            bt = (Button)sender;

            main cls = new main();
            cls.custmorder(bt.CommandName);
            Repeater1.DataSource = cls.getorderBycustm();
            Repeater1.DataBind();

            Response.Redirect("customizationrefund.aspx");

        }


    }
}
    