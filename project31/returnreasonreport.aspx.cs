using System;
using System.Collections.Generic;
using System.Linq;
using System.Reflection.Emit;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31
{
    public partial class returnreasonreport : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                main m = new main();
                // DataBind using the new complaint fetch method
                Repeater1.DataSource = m.getreasondetails();
                Repeater1.DataBind();
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {

            Button bt = new Button();
            bt = (Button)sender;
            String rid = bt.CommandName;
            //string dam = Request.QueryString["rid2"].ToString();
            main m1 = new main();
          
            //DateTime date1 = Convert.ToDateTime(Session["date1"]);


          
            m1.updtretapprov(rid);
            Response.Redirect("adminRefund.aspx");

        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            Button bt = new Button();
            bt = (Button)sender;

            main cls = new main();
            String rid = bt.CommandName;
            Response.Redirect("damagedprot.aspx?rid2=" + rid);
            //cls.custmorder(bt.CommandName);
            //Repeater1.DataSource = cls.getorderBycustm();
            //Repeater1.DataBind();

            //Response.Redirect("refund.aspx");

        }
    }
}