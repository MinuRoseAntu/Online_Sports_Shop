using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31
{
    public partial class vieworder : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCustomers();   // Page load aayal dropdown fill cheyyanam
            }
        }

        private void LoadCustomers()
        {
            try
            {
                main cls = new main();
                DropDownList1.DataSource = cls.getDistinctCustomers();
                DropDownList1.DataTextField = "custid";
                DropDownList1.DataValueField = "custid";
                DropDownList1.DataBind();

                DropDownList1.Items.Insert(0, "--Select Customer--");
            }
            catch (Exception ex)
            {
                Response.Write("Error: " + ex.Message);
            }
        }
        protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (DropDownList1.SelectedIndex > 0) // Ignore default "--Select Customer--"
            { 
                try
                {
                    //Create main object
                    main cls = new main();

                    //Call a method that returns all orders for this customer

                    DataTable dt = cls.getbooking(DropDownList1.SelectedValue); // method already exists in mainclass

                    if (dt.Rows.Count > 0)
                    {
                        Repeater1.DataSource = dt;
                        Repeater1.DataBind();
                    }
                    else
                    {
                        Repeater1.DataSource = null;
                        Repeater1.DataBind();
                        Response.Write("<b>No orders found for this customer.</b>");
                    }
                }
                catch (Exception ex)
                {
                    Response.Write("Error: " + ex.Message);
                }
        }

            else
            {
                Repeater1.DataSource = null;
                Repeater1.DataBind();
            }
           }
         }
        }


        
    
