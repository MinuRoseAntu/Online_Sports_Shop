using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31
{
    public partial class receive : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                main cls = new main();

                Repeater1.DataSource = cls.getcustreturn();
                Repeater1.DataBind();
            }
        }
        protected void btnrecieve_Click(object sender, EventArgs e)
        {
            Button bt = new Button();
            bt = (Button)sender;

            main cls = new main();
            cls.recievereturn(bt.CommandName);
            Repeater1.DataSource = cls.getcustreturn();
            Repeater1.DataBind();
        }
    }
    }
