using System;
using System.Collections.Generic;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace evaluaciones2.aspx
{
    public partial class JImanager : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //Response.Write("<font color='white'>" + Request.QueryString["ident"] + "  " + Request.QueryString["marc"] + "  " + Request.QueryString["agen"] + "  " + Request.QueryString["noempleado"] + "</font>");
            if ((Request.QueryString["ident"] != null) || (Request.QueryString["ident"] != "") || (Request.QueryString["marc"] != null) || (Request.QueryString["marc"] != "") || (Request.QueryString["agen"] != null) || (Request.QueryString["agen"] != "") || (Request.QueryString["noempleado"] != null) || (Request.QueryString["noempleado"] != ""))
            {
                iduser.Value = Request.QueryString["ident"];
                marca.Value = Request.QueryString["marc"];
                agencia.Value = Request.QueryString["agen"];
                noempleado.Value = Request.QueryString["noempleado"];
            }

            if ((Request.QueryString["nombre"] != null) || (Request.QueryString["nombre"] != "") || (Request.QueryString["puesto"] != null) || (Request.QueryString["puesto"] != "") || (Request.QueryString["dpto"] != null) || (Request.QueryString["dpto"] != ""))
            {
                nombre.Value = Request.QueryString["nombre"];
                puesto.Value = Request.QueryString["puesto"];
                dpto.Value = Request.QueryString["dpto"];
            }
        }







    }
}