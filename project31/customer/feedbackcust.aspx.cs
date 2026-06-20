using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31.customer
{
    public partial class feedbackcust : System.Web.UI.Page
    {
      
             protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindData();
            }
        }
        

        private void BindData()
        {
            main cls = new main();

            if (Session["custid"] != null)
            {
                Repeater1.DataSource = cls.getfeed(Session["custid"].ToString());
                Repeater1.DataBind();
            }
        }

        protected void Repeater1_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            string oid = e.CommandArgument.ToString();
            string custid = Session["custid"].ToString();

            main cls = new main();

            if (e.CommandName == "Delete")
            {
                cls.deletefb(oid, custid);
                BindData();
            }
            else if (e.CommandName == "Edit")
            {
                lblOid.Text = oid;
                ViewState["oid"] = oid;
                pnlEdit.Visible = true;
            }
            else if (e.CommandName == "Add")
            {
                Response.Redirect("feedback.aspx?oid=" + oid);
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (ViewState["oid"] != null)
            {
                string oid = ViewState["oid"].ToString();
                string custid = Session["custid"].ToString();

                main cls = new main();

                cls.editfb(oid, custid, txtComment.Text);

                pnlEdit.Visible = false;
                txtComment.Text = "";

                BindData();
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            pnlEdit.Visible = false;
            txtComment.Text = "";
        }
    }
}
