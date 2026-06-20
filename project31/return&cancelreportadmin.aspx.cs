using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace project31
{
    public partial class return_cancelreportadmin : System.Web.UI.Page
    {
        main cls = new main();

        protected void Page_Load(object sender, EventArgs e)
        {
            //    if (!IsPostBack)
            //    {
            //        // Optionally load today's returns by default
            //        RepeaterReturns.DataSource = m.getReturnsAll();
            //        RepeaterReturns.DataBind();
            //    }
        }

        //protected void btnFilter_Click(object sender, EventArgs e)
        //{
        //    string sDate = txtStart.Text;
        //    string eDate = txtEnd.Text;

        //    if (!string.IsNullOrEmpty(sDate) && !string.IsNullOrEmpty(eDate))
        //    {
        //        // Filters by the 'currentdate' column in your retreason table
        //        RepeaterReturns.DataSource = cls.getReturnsByDateRange(sDate, eDate);
        //        RepeaterReturns.DataBind();
        //    }
        //}

    }
}