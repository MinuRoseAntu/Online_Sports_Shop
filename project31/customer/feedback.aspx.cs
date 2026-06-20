using System;
using System.Collections.Generic;
using System.Linq;
using System.Security.Cryptography;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace project31.customer
{
    public partial class feedback : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["oid"] != null)
                {
                    Session["oid"] = Request.QueryString["oid"].ToString();
                }
                else
                {
                    Response.Redirect("feedbackcust.aspx");
                }
            }
        }

        protected void SubmitFeedback(object sender, EventArgs e)
        {
            try
            {
                string oid = Session["oid"].ToString();
                string custid = Session["custid"].ToString();

                string name = txtName.Value;
                string feedbackText = txtFeedback.Value;
                string ratingValue = Request.Form["rating"];
                string currentdate = DateTime.Now.ToString("yyyy-MM-dd");

                main m = new main();

                m.insertfeedback(
                    oid,
                    custid,
                    name,
                    feedbackText,
                    ratingValue,
                    currentdate);

                Response.Write("<script>alert('Thank you for your feedback!');window.location='feedbackcust.aspx';</script>");
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('" + ex.Message.Replace("'", "") + "');</script>");
            }
        }
    }
}