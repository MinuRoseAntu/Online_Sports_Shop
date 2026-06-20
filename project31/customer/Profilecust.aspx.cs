using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31.customer
{
    public partial class Profilecust : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Verify session before loading
            if (Session["custid"] == null)
            {
                Response.Redirect("../login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                GetAthleteData();
            }
        }

        private void GetAthleteData()
        {
            if (Session["custid"] != null)
            {
                string cid = Session["custid"].ToString();
                main cls = new main();

                DataTable dt = cls.get_customer(cid);

                if (dt != null && dt.Rows.Count > 0)
                {
                    // MATCHING DATABASE COLUMNS: fullname, email, phno
                    lblCustName.Text = dt.Rows[0]["fullname"].ToString();
                    lblCustEmail.Text = dt.Rows[0]["email"].ToString();
                    lblCustPhone.Text = dt.Rows[0]["phno"].ToString();
                }
            }
            else
            {
                Response.Redirect("../login.aspx");
            }
        }
    }
}
        
        