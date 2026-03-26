using System;
using System.Web.UI;
using System.Data;
using System.Data.SqlClient;
using intra_library;
using System.Web.Security;

namespace evaluaciones2
{
    public partial class index : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //
        }

        protected void b1_Click(object sender, EventArgs e)
        {
            DataTable dt1;

            funciones obj = new funciones();
            try
            {
                if (obj.conexion("cons", "select * from Evaljefeinmediato where login='" + tblogin.Text.Trim() + "' and password='" + tbpass.Text.Trim() + "'"))
                {
                    if (obj.dt.Rows.Count < 1)
                    {
                        Response.Write("<center>Sin Datos</center>");
                        obj.dt.Dispose();
                        obj.dt = null;
                        obj = null;
                    }
                    else
                    {
                        dt1 = obj.dt.Copy();
                        obj.dt.Dispose();
                        FormsAuthentication.RedirectFromLoginPage(tblogin.Text.Trim(), false);
                        //if (obj.ident == 1) Response.Redirect("~/aspx/" + obj.url);
                        //else if (obj.url == "reporte.aspx") Response.Redirect("~/aspx/" + obj.url);
                        //else if (obj.url == "manualjuntas.aspx") Response.Redirect("~/html/manualjuntas/html/manualjuntas.html");
                        Response.Redirect("~/aspx/JImanager.aspx?ident=" + dt1.Rows[0][0] + "&marc=" + dt1.Rows[0][1] + "&agen=" + dt1.Rows[0][2] + "&noempleado=" + dt1.Rows[0][3] + "&nombre=" + dt1.Rows[0][4] + "&puesto=" + dt1.Rows[0][5] + "&dpto=" + dt1.Rows[0][6]);
                        //Response.Redirect("~/aspx/menu4.html");
                    }
                }
                else
                {
                    Response.Write("<center>" + obj.error + "</center>");
                    obj.error = null;
                    obj = null;
                }
            }
            catch (Exception er)
            {
                Response.Write(er.ToString());
                obj = null;
            }
        }










    }
}