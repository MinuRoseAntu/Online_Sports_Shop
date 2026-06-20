using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31
{
    public partial class Product : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                main cls = new main();
                DropDownList1.DataSource = cls.get_sub_cat();
                DropDownList1.DataTextField = "sname";
                DropDownList1.DataValueField = "scid";
                DropDownList1.DataBind();

                Repeater1.DataSource = cls.getproduct();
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
                
                m1.insertproduct1(txtPname.Text, txtDesc.Text,
                DropDownList1.SelectedValue,
              txtPprice.Text, txtSprice.Text,
                 imgByte, txtBrand.Text);
            }
            else
            {
                m1.updateproduct(txtPname.Text, txtDesc.Text,
                DropDownList1.SelectedValue,
                txtPprice.Text, txtSprice.Text,
                 imgByte, txtBrand.Text,
                Button1.CommandName);

                Button1.CommandName = "";
            }

            Repeater1.DataSource = m1.getproduct31();
            Repeater1.DataBind();

           

        }
        protected void Btn_edit_Click(object sender, EventArgs e)
        {
            Button bt = new Button();
            bt = (Button)sender;
            DataTable Dt = new DataTable();
            main cls = new main();
            Dt = cls.getProd(bt.CommandName);
            if (Dt.Rows.Count > 0)
            {
                txtPname.Text = Dt.Rows[0]["pname"].ToString();
                txtDesc.Text = Dt.Rows[0]["description"].ToString();
                DropDownList1.SelectedValue = Dt.Rows[0]["scid"].ToString();
                txtPprice.Text = Dt.Rows[0]["Pprice"].ToString();
                txtSprice.Text = Dt.Rows[0]["Sprice"].ToString();
               
                //FileUpload1.ImageUrl = "data:image/png;base64," + Convert.ToBase64String((byte[])Dt.Rows[0]["pimage"], 0, ((byte[])Dt.Rows[0]["pimage"]).Length);
                txtBrand.Text = Dt.Rows[0]["brand"].ToString();
                Button1.CommandName = bt.CommandName;
            }
        }

        protected void Btn_delete_Click(object sender,EventArgs e)
        {
            Button bt = new Button();
            bt = (Button)sender;
            DataTable Dt = new DataTable();
            main cls = new main();
            //Dt = cls.getDetails(bt.CommandName);
            //TextBox1.Text = Dt.Rows[0]["cname"].ToString();
            cls.UpdateProdStatus(bt.CommandName, "0");
        }
    }
    }





