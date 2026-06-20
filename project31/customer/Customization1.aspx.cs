using System;
using System.Collections.Generic;
using System.Data;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Reflection.Emit;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31.customer
{
    public partial class Customization1 : System.Web.UI.Page
    {
        main cls = new main();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (!IsPostBack)
                {
                    if (Request.QueryString["dpid"] != null)
                    {
                        string pid = Request.QueryString["pid"].ToString();
                        string oid = Request.QueryString["oid"].ToString();
                        //Session["oid4"] = Request.QueryString["oid"].ToString();
                        DataTable dt = cls.get_models(pid);
                        RepeaterModels.DataSource = dt;
                        RepeaterModels.DataBind();
                    }
                }
            }
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            if (Request.QueryString["pid"] != null)
            {
                Response.Redirect("singleproduct.aspx?pid=" + Request.QueryString["pid"]);
            }
            else
            {
                Response.Redirect("product.aspx");
            }
        }

        protected void btnConfirm_Click(object sender, EventArgs e)
        {
            try
            {
                byte[] imgByte = null;

                // Image upload
                if (FileUploadLogo.HasFile)
                {
                    imgByte = FileUploadLogo.FileBytes;
                }

                // Session check
                if (Session["bid"] == null)
                {
                    Response.Write("<script>alert('Session expired. Please try again.');</script>");
                    return;
                }

               //string oid = Session["bid"].ToString();

                // Get values from controls
                string color = txtColor.Text;

                int totalCharge = 0;
                if (!string.IsNullOrEmpty(txtPrice.Text))
                {
                    totalCharge = Convert.ToInt32(txtPrice.Text);
                }

                int quantity = 1;
                if (!string.IsNullOrEmpty(TextBox3.Text))
                {
                    quantity = Convert.ToInt32(TextBox3.Text);
                }

                // ✅ FIX: Get missing values
                string modelid = HiddenModelId.Value;   // from hidden field
                string name = txtName.Text;
                string num = txtNumber.Text;
                string colour = txtColor.Text;
                // If you don't have size textbox, set default
                //string size = "M";  // or create dropdown later

                // Save to database
                main m1 = new main();
                //byte[] imgByte = null;
                HttpPostedFile File = FileUploadLogo.PostedFile;
                if (File.ContentLength > 0)
                {
                    imgByte = new Byte[File.ContentLength];
                    File.InputStream.Read(imgByte, 0, File.ContentLength);
                }
                string oid = Session["oid5"].ToString();
                cls.insert_customization( name, num, imgByte, colour,oid);
                decimal tot = Convert.ToDecimal(txtPrice.Text);
               decimal charge= Convert.ToDecimal(Session["protot"]);
                decimal finaltot = charge + tot;
                Session["toll"] = finaltot;

                Response.Redirect("payment.aspx?pid=" + Request.QueryString["pid"]);
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
            }
        }

        protected void btnaddcart_Click(object sender, EventArgs e)
        {
            try
            {
                byte[] imgByte = null;

                // Image upload
                if (FileUploadLogo.HasFile)
                {
                    imgByte = FileUploadLogo.FileBytes;
                }

                // Session check
                if (Session["bid"] == null)
                {
                    Response.Write("<script>alert('Session expired. Please try again.');</script>");
                    return;
                }

                //string oid = Session["bid"].ToString();

                // Get values from controls
                string color = txtColor.Text;

                int totalCharge = 0;
                if (!string.IsNullOrEmpty(txtPrice.Text))
                {
                    totalCharge = Convert.ToInt32(txtPrice.Text);
                }

                int quantity = 1;
                if (!string.IsNullOrEmpty(TextBox3.Text))
                {
                    quantity = Convert.ToInt32(TextBox3.Text);
                }

                // ✅ FIX: Get missing values
                string modelid = HiddenModelId.Value;   // from hidden field
                string name = txtName.Text;
                string num = txtNumber.Text;
                string colour = txtColor.Text;
                // If you don't have size textbox, set default
                //string size = "M";  // or create dropdown later

                // Save to database
                main m1 = new main();
                //byte[] imgByte = null;
                HttpPostedFile File = FileUploadLogo.PostedFile;
                if (File.ContentLength > 0)
                {
                    imgByte = new Byte[File.ContentLength];
                    File.InputStream.Read(imgByte, 0, File.ContentLength);
                }
                string oid = Session["oid5"].ToString();
                cls.insert_customization(name, num, imgByte, colour, oid);

                Response.Redirect("order.aspx?pid=" + Request.QueryString["pid"]);
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
            }
        }


    }
}