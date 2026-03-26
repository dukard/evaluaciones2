using intra_library;
using System;
using System.Collections.Generic;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace evaluaciones2.aspx
{
    public partial class evaluar : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack)
            {
                try
                {
                    if (cmd.Value == "nuevo") nuevo();
                }
                catch (Exception er)
                {
                    Response.Write(er.ToString());
                }
            }
            else
            {
                //Response.Write("<center><font color='white'>" + Request.QueryString["idjefeinmediato"] + "  " + Request.QueryString["noempleado1"] + "  " + Request.QueryString["idcolaborador"] + "  " + Request.QueryString["noempleado2"] + "</font></center>");
                if ((Request.QueryString["idjefeinmediato"] != null) || (Request.QueryString["idjefeinmediato"] != "") || (Request.QueryString["noempleado1"] != null) || (Request.QueryString["noempleado1"] != "") || (Request.QueryString["idcolaborador"] != null) || (Request.QueryString["idcolaborador"] != "") || (Request.QueryString["noempleado2"] != null) || (Request.QueryString["noempleado2"] != ""))
                {
                    idjefeinmediato.Value = Request.QueryString["idjefeinmediato"];
                    noempleado1.Value = Request.QueryString["noempleado1"];
                    idcolaborador.Value = Request.QueryString["idcolaborador"];
                    noempleado2.Value = Request.QueryString["noempleado2"];
                    marca.Value = Request.QueryString["marca2"];
                    agencia.Value = Request.QueryString["agencia2"];
                    nombreji.Value = Request.QueryString["nombreji"];
                    nombrecolab.Value = Request.QueryString["nombrecolab"];
                }
            }
        }


        protected void nuevo()
        {
            try
            {
                funciones obj = new funciones();
                float suma = 0;
                int i, minute, hour, day, month, year;
                string cad = "", ps = "", cs = "", rs = "", fecha, hora;
                string[] pedazos, pedazosp, pedazosc,uno,dos;
                pedazosp = Regex.Split(pes.Value, "\\%\\&");
                pedazosc = Regex.Split(ces.Value, "\\%\\&");
                pedazos = Regex.Split(respuestas.Value, "\\&\\%");

                for (i = 0; i < 20; i++)
                {
                    if (i < pedazos.Length)
                    {
                        ps += "'" + pedazosp[i] + "',";
                        cs += "'" + pedazosc[i] + "',";
                        rs += "'" + pedazos[i] + "',";
                        uno= Regex.Split(pedazos[i].ToString(), "\\&\\#");
                        dos= Regex.Split(uno[0], "\\:");
                        suma+=int.Parse(dos[2].ToString());

                    }
                    else
                    {
                        ps += "'',";
                        cs += "'',";
                        rs += "'',";
                    }

                }

                minute = DateTime.Now.Minute;
                hour = DateTime.Now.Hour;
                day = DateTime.Now.Day;
                month = DateTime.Now.Month;
                year = int.Parse(DateTime.Now.ToString("yyyy"));
                fecha = adecuar(day) + "/" + adecuar(month) + "/" + year;
                hora = adecuar(hour) + ":" + adecuar(minute);
                cad = idjefeinmediato.Value + "," + noempleado1.Value + "," + idcolaborador.Value + "," + noempleado2.Value + "," + ps + cs + rs + "'" + tcompromisos.Text.Trim() + "','" + fecha + "','" + hora + "','" + (suma/pedazos.Length).ToString("##.##") + "','" + marca.Value + "','" + agencia.Value + "','" + nombreji.Value + "','" + nombrecolab.Value + "'";

                if (obj.conexion("mod", "insert into Tevaluaciones2 values(" + cad + ")"))
                {
                    if (obj.conexion("mod", "update Evalcolaborador set evaluado='Si' where id=" + idcolaborador.Value))
                    {
                        obj = null;
                        Response.Redirect("gracias.aspx", false);
                    }
                }
                else
                {
                    Response.Write(obj.error);
                }
            }
            catch (Exception er)
            {
                Response.Write(er.ToString());
            }
        }

        private String adecuar(int valor)
        {
            if (valor.ToString().Length < 2) return "0" + valor.ToString();
            else return valor.ToString();
        }







    }
}