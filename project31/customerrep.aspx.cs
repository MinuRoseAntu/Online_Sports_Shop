using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31
{
    public partial class customerrep : System.Web.UI.Page
    {
        //protected void Page_Load(object sender, EventArgs e);
        //{
        //    if (!IsPostBack)
        //    {

        //        Loadorders();   // Page load aayal dropdown fill cheyyanam

        //    }
        //}
        //private void Loadorders()
        //{
        //    try
        //    {
        //        main m = new main();
        //        DropDownList1.DataSource = m.getCustomerreport();
        //        DropDownList1.DataTextField = "fullname";
        //        DropDownList1.DataValueField = "custid";
        //        DropDownList1.DataBind();

        //        DropDownList1.Items.Insert(0, "--Select Customer--");
        //    }
        //    catch (Exception ex)
        //    {
        //        Response.Write("Error: " + ex.Message);
        //    }
        //}

        //protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
        //{
        //    if (DropDownList1.SelectedIndex > 0) // Ignore default "--Select Customer--"
        //    {
        //        try
        //        {
        //            // Create mainclass object
        //            main m = new main();

        //            // Call a method that returns all bookings for this customer
        //            DataTable dt = m.getcustdetailsadmin(DropDownList1.SelectedValue); // method already exists in mainclass

        //            if (dt.Rows.Count > 0)
        //            {
        //                Repeater1.DataSource = dt;
        //                Repeater1.DataBind();
        //            }
        //            else
        //            {
        //                Repeater1.DataSource = null;
        //                Repeater1.DataBind();
        //                Response.Write("<b>No customer found.</b>");
        //            }
        //        }
        //        catch (Exception ex)
        //        {
        //            Response.Write("Error: " + ex.Message);
        //        }
        //    }

        //    else
        //    {
        //        Repeater1.DataSource = null;
        //        Repeater1.DataBind();
        //    }
            
        //}

        //protected void btn_delivery_Click(object sender, EventArgs e)
        //{
        //    Button bt = new Button();
        //    bt = (Button)sender;
        //    main cls = new main();
        //    DataTable Dt = new DataTable();
        //    cls.updatedeliverystatus(bt.CommandName);
        //    main m2 = new main();
        //    Repeater1.DataSource = m2.getcustdetailsadmin(DropDownList1.SelectedValue);
        //    Repeater1.DataBind();

        //}

    }
}