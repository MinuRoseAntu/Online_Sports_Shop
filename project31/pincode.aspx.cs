using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31
{
    public partial class pincode : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                main m2 = new main();
                Repeater1.DataSource = m2.getallpincode();
                Repeater1.DataBind();
            }
        }
        protected void Button1_Click1(object sender, EventArgs e)
        {
            main m1 = new main();
            m1.insertpincode(TextBox1.Text, TextBox2.Text, TextBox3.Text);
            Repeater1.DataSource = m1.getallpincode();
            Repeater1.DataBind();
        }
        protected void btn_delete_Click(object sender, EventArgs e)
        {
            Button bt = new Button();
            bt = (Button)sender;
            main cls = new main();
            cls.deletepincode(bt.CommandName);
            Repeater1.DataSource = cls.getallpincode();
            Repeater1.DataBind();
        }
    }
       
    }
