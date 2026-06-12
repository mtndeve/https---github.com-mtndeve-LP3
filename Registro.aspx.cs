using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace legal
{
    public partial class Registro : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                Label1.Text = "Registro exitoso!";

                HttpCookie password=new HttpCookie("password", TextBox6.Text);
                password.Expires = DateTime.Now.AddDays(7);
                this.Response.Cookies.Add(password);

                this.Session["usuario"] = TextBox1.Text;
                Response.Redirect("Ingreso.aspx");
            }

            
        }
    }
}