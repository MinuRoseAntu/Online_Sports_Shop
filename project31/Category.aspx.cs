using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31
{
    public partial class Category : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                main cls= new main();
                Repeater1.DataSource = cls.getcategory1();
                Repeater1.DataBind();
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            main m1 = new main();
            byte[] imgByte = null;
            HttpPostedFile File = FileUpload1.PostedFile;
            if (File.ContentLength > 0)
            {
                imgByte = new Byte[File.ContentLength];
                File.InputStream.Read(imgByte, 0, File.ContentLength);
            }
            if (Button1.CommandName == "")
            {
                m1.insertcat(TextBox1.Text, imgByte);
            }
            else
            {
                m1.updatecategory(TextBox1.Text, imgByte, Button1.CommandName);
            }
            Repeater1.DataSource = m1.getcategory1();
            Repeater1.DataBind();
        }
        protected void Btn_edit_Click(object sender, EventArgs e)
        {
            Button bt = new Button();
            bt = (Button)sender;
            DataTable Dt = new DataTable();
            main cls = new main();
            Dt = cls.getDetails(bt.CommandName);
            TextBox1.Text = Dt.Rows[0]["cname"].ToString();
            Button1.CommandName = Dt.Rows[0]["cid"].ToString();

        }

        protected void Btn_delete_Click(object sender, EventArgs e)
        {
            Button bt = new Button();
            bt = (Button)sender;
            DataTable Dt = new DataTable();
            main cls = new main();
            //Dt = cls.getDetails(bt.CommandName);
            //TextBox1.Text = Dt.Rows[0]["cname"].ToString();
            cls.UpdateCatStatus(bt.CommandName, "0");
        }


    }
}
