using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31.customer
{
    public partial class complaints : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["fullname"] != null)
            {
                txtName.Text = Session["fullname"].ToString();
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string custId = (string)Session["custid"];
            string name = txtName.Text;
            string complaint = txtComplaint.Text;
            string cdate = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss");

            // നിങ്ങളുടെ നിലവിലുള്ള മെത്തേഡ് മാറ്റമില്ലാതെ കോൾ ചെയ്യുന്നു
            main cls = new main();
            cls.insertComplaint(custId, complaint, cdate);

            // പഴയ Response.Write ഒഴിവാക്കി, പകരം ലേബലിലേക്ക് മെസ്സേജ് കാണിക്കുന്നു
            lblMessage.Text = "✓ Complaint Submitted Successfully!";

            // അലേർട്ട് ബോക്സ് കൂടി വേണമെങ്കിൽ താഴെ കാണുന്ന കോഡ് ഉപയോഗിക്കാം (Optional)
            // ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Complaint Submitted Successfully!');", true);

            txtComplaint.Text = ""; // സബ്മിറ്റ് ചെയ്ത ശേഷം ബോക്സ് ക്ലിയർ ചെയ്യാൻ
        }
    }
    }
    
