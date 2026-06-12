using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace legal
{
    public partial class Gestion : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["usuario"] != null &&
                Request.Cookies["password"] != null)
            {
                Label1.Text = "Bienvenido, " +
                              Session["usuario"].ToString() + "!";

                if (!IsPostBack)
                {
                    DataTable dt = new DataTable();

                    dt.Columns.Add("Nombre");
                    dt.Columns.Add("Tipo");
                    dt.Columns.Add("Tamaño");

                    Session["archivos"] = dt;
                }
            }
            else
            {
                Response.Redirect("Ingreso.aspx");
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (FileUpload1.HasFile)
            {
                string ruta =
                    Server.MapPath("~/Archivos/") +
                    FileUpload1.FileName;

                if (System.IO.File.Exists(ruta))
                {
                    Label2.Text = "Ya existe un archivo con ese nombre.";
                    return;
                }

                FileUpload1.SaveAs(ruta);

                Label2.Text = "Archivo subido exitosamente!";

                DataTable dt = (DataTable)Session["archivos"];

                dt.Rows.Add(
                    FileUpload1.FileName,
                    FileUpload1.PostedFile.ContentType,
                    (FileUpload1.PostedFile.ContentLength / 1024.0).ToString("0.00") + " KB"
                );

                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
            else
            {
                Label2.Text = "No se ha seleccionado ningún archivo.";
            }
        }

        
        protected void Button2_Click(object sender,EventArgs e)
        {
            Session.Clear();
            Session.Abandon();

            if (Request.Cookies["password"] != null)
            {
                HttpCookie cookie =
                    new HttpCookie("password");

                cookie.Expires =
                    DateTime.Now.AddDays(-1);

                Response.Cookies.Add(cookie);
            }

            Response.Redirect("Default.aspx");
        }
    }
}