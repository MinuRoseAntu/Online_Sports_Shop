using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31
{
    public partial class ManageSize : System.Web.UI.Page
    {
        main obj = new main();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                main obj = new main();
                DropDownList1.Items.Insert(0, "--Select category--");
                DropDownList1.DataSource = obj.getcategory1();
                DropDownList1.DataTextField = "cname";
                DropDownList1.DataValueField = "cid";
                DropDownList1.DataBind();

                DropDownList2.Items.Insert(0, "--Select Subcategory--");
                Repeater1.DataSource = obj.GetSize();
                Repeater1.DataBind();
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            main obj = new main();
            if (Button1.CommandName == "")
            {
                obj.InsertSize(DropDownList3.SelectedValue, TextBox1.Text, TextBox2.Text); // Passing ProductID, Size, and a default Qty
            }
            else
            {
                obj.UpdatesizeStatus(DropDownList3.SelectedValue, TextBox1.Text, TextBox2.Text,Button1.CommandName);
            }
            Repeater1.DataSource = obj.GetSize();
            Repeater1.DataBind();
        }

        protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
        {
            string cid = DropDownList1.SelectedValue;

            DropDownList2.Items.Clear();
            DropDownList2.Items.Add(new ListItem("--Select Subcategory--", "0")); // Value "0" is important

            if (cid != "--Select category--" && cid != "0")
            {
                main cl = new main();
                DataTable dt = cl.get_sub_cat1(cid);

                if (dt != null && dt.Rows.Count > 0)
                {
                    DropDownList2.DataSource = dt;
                    DropDownList2.DataTextField = "sname";
                    DropDownList2.DataValueField = "scid";
                    DropDownList2.DataBind();
                }
            }
           
        }

        protected void DropDownList2_SelectedIndexChanged(object sender, EventArgs e)
        {
            main cl = new main();
            DropDownList3.Items.Clear();
            string scid = DropDownList2.SelectedValue;
            DropDownList3.DataSource = cl.getproduct1(scid);
            DropDownList3.DataTextField = "pname";   // change to your column name
            DropDownList3.DataValueField = "pid";    // change to your column name
            DropDownList3.DataBind();

            DropDownList3.Items.Insert(0, "--Select Product--");
        }
        protected void Btn_edit_Click(object sender, EventArgs e)
        {
            Button bt = (Button)sender;
            DataTable Dt = new DataTable();
            main cls = new main();

            Dt = cls.editSizeOfProduct1(bt.CommandName);

            // Category
            DropDownList1.SelectedValue = Dt.Rows[0]["cid"].ToString();

            // Bind Subcategory dropdown
            DataTable dtSub = cls.get_sub_cat1(Dt.Rows[0]["cid"].ToString());
            DropDownList2.DataSource = dtSub;
            DropDownList2.DataTextField = "sname";
            DropDownList2.DataValueField = "scid";
            DropDownList2.DataBind();

            DropDownList2.SelectedValue = Dt.Rows[0]["scid"].ToString();

            // Bind Product dropdown
            DataTable dtProd = cls.getproduct1(Dt.Rows[0]["scid"].ToString());
            DropDownList3.DataSource = dtProd;
            DropDownList3.DataTextField = "pname";
            DropDownList3.DataValueField = "pid";
            DropDownList3.DataBind();

            // Use pid, not pname
            DropDownList3.SelectedValue = Dt.Rows[0]["pid"].ToString();

            TextBox1.Text = Dt.Rows[0]["size"].ToString();
            TextBox2.Text = Dt.Rows[0]["stockqty"].ToString();

            Button1.CommandName = Dt.Rows[0]["sizeid"].ToString();

        }
        protected void Btn_delete_Click(object sender, EventArgs e)
        {
            Button bt = new Button();
            bt = (Button)sender;
            DataTable Dt = new DataTable();
            main cls = new main();
            //Dt = cls.getDetails(bt.CommandName);
            //TextBox1.Text = Dt.Rows[0]["cname"].ToString();
           // cls.UpdatesizeStatus(bt.CommandName, "0");
            Repeater1.DataSource = cls.GetSize();
            Repeater1.DataBind();
        }
    }
}