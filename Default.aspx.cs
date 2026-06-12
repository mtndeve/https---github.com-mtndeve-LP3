using System;
using System.Collections.Generic;
using System.Linq;
using System.Reflection.Emit;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace legal
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["usuario"] != null &&
                Request.Cookies["password"] != null)
            {
                HyperLink6.Visible = true;

                HyperLink4.Visible = false;
                HyperLink5.Visible = false;
            }
            else
            {
                HyperLink6.Visible = false;
                HyperLink4.Visible = true;
                HyperLink5.Visible = true;
            }
        }
    }
}