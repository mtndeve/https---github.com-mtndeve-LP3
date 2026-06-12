using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace legal
{
    public partial class Ingreso : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (Session["usuario"] != null &&
                Request.Cookies["password"] != null)
            {
                if (TextBox1.Text == Session["usuario"].ToString() &&
                    TextBox2.Text == Request.Cookies["password"].Value)
                {
                    Response.Redirect("Gestion.aspx");
                }
                else
                {
                    Label1.Text = "Usuario o contraseña incorrectos.";
                }
            }
            else
            {
                Label1.Text = "Debe registrarse antes de iniciar sesión.";
            }
        }
    }
}