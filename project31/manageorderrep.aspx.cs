using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace project31
{
    public partial class manageorderrep : System.Web.UI.Page
    {
      

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)

            {
                main m = new main();

                Repeater1.DataSource = m.getbookingadmin();

                Repeater1.DataBind();

            }
        }
    }
}