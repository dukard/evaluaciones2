using intra_library;
using System;
using System.Collections.Generic;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace evaluaciones2.aspx
{
    public partial class detalle_evaluacion : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //Response.Write(Request.QueryString["ideval"] + "<br/><br/>");
            if ((Request.QueryString["ideval"] != null) || (Request.QueryString["ideval"] != ""))
            {
                int i, j, k, cuenta;
                float suma = 0;
                string ideval, cad = "", paleta = "";
                string[] respuestas, valor;
                ideval = Request.QueryString["ideval"];
                funciones obj = new funciones();
                string sql = "select * from Tevaluaciones2 where idcolaborador=" + ideval;

                if (obj.conexion("cons", sql))
                {
                    if (obj.dt.Rows.Count < 1)
                    {
                        obj.dt.Dispose();
                        obj.dt = null;
                        obj = null;
                    }
                    else
                    {
                        j = 25;
                        k = 45;
                        cuenta = 0;

                        cad = "<table width='100%' style='background-color: rgba(11,136,168,0.3);' cellspacing='0' border='0'>";
                        cad += "<tr style='color:#FFFFFF;font-family:Arial;font-size:medium;background-color: rgba(0,119,255,0.5);'><td style='border-bottom-style:groove;border-bottom-width:medium;border-top-left-radius:5px;'><b>Aspecto a Evaluar</b></td><td style='border-bottom-style:groove;border-bottom-width:medium;'><b>Descripción</b></td><td style='border-bottom-style:groove;border-bottom-width:medium;'><b>Respuesta</b></td><td style='border-bottom-style:groove;border-bottom-width:medium;border-top-right-radius:5px;'><b>Puntos</b></td></tr>";

                        for (i = 5; i < 25; i++)
                        {
                            if (obj.dt.Rows[0][i].ToString().Trim() != "")
                            {
                                respuestas = Regex.Split(obj.dt.Rows[0][k].ToString(), "\\&\\#");
                                valor = Regex.Split(respuestas[0], "\\:");

                                /*switch (respuestas[1].ToString())
                                {
                                    case "Deficiente": paleta = "bgcolor='#fafcba'"; break;
                                    case "Regular": paleta = "bgcolor='#98cee0'"; break;
                                    case "Bueno": paleta = "bgcolor='#f9e3f2'"; break;
                                    case "Excelente": paleta = "bgcolor='#98ba7a'"; break;
                                    default: paleta = ""; break;
                                }*/

                                switch (respuestas[1].ToString())
                                {
                                    case "Deficiente": paleta = "background-color: rgba(250,236,186,0.7);"; break;
                                    case "Regular": paleta = "background-color: rgba(152,206,224,0.7);"; break;
                                    case "Bueno": paleta = "background-color: rgba(249,227,242,0.7);"; break;
                                    case "Excelente": paleta = "background-color: rgba(152,186,122,0.7);'"; break;
                                    default: paleta = ""; break;
                                }

                                //cad += "<tr style='color:#000000;font-family:Arial;background-color: rgba(255,255,255,0.7);'><td style='border-bottom-style:groove;border-bottom-width:thin;' width='20%'>" + obj.dt.Rows[0][i] + "</td><td style='border-bottom-style:groove;border-bottom-width:thin;'>" + obj.dt.Rows[0][j] + "</td><td style='border-bottom-style:groove;border-bottom-width:thin;' width='15%'>" + respuestas[1] + "</td><td style='border-bottom-style:groove;border-bottom-width:thin;' width='10%'>" + valor[2] + "</td></tr>";
                                //cad += "<tr style='color:#FFFFFF;font-family:Arial;'><td style='border-bottom-style:groove;border-bottom-width:thin;' width='20%'>" + obj.dt.Rows[0][i] + "</td><td style='border-bottom-style:groove;border-bottom-width:thin;'>" + obj.dt.Rows[0][j] + "</td><td " + paleta + " style='color:#000000;border-bottom-style:groove;border-bottom-width:thin;' width='15%'>" + respuestas[1] + "</td><td style='border-bottom-style:groove;border-bottom-width:thin;' width='10%'>" + valor[2] + "</td></tr>";
                                cad += "<tr style='color:#FFFFFF;font-family:Arial;'><td style='border-bottom-style:groove;border-bottom-width:thin;' width='20%'>" + obj.dt.Rows[0][i] + "</td><td style='border-bottom-style:groove;border-bottom-width:thin;'>" + obj.dt.Rows[0][j] + "</td><td style='color:#000000;border-bottom-style:groove;border-bottom-width:thin;" + paleta + "' width='18%'>" + respuestas[1] + "</td><td style='border-bottom-style:groove;border-bottom-width:thin;' width='10%'>" + valor[2] + "</td></tr>";
                                suma += int.Parse(valor[2].ToString());
                                j++;
                                k++;
                                cuenta++;
                            }
                        }

                        cad += "<tr style='color:#FFFFFF;font-family:Arial;'><td colspan='2' align='center'> *El total es el resultado del promedio de la valoraciones de los indicadores.</td><td align='right'>Total Contribución Individual:&nbsp;&nbsp;</td><td>" + (suma / cuenta).ToString("##.##") + "</td></tr>";
                        cad += "<tr><td colspan='4'><br/><br/><br/></td></tr>";
                        cad += "<tr style='color:#FFFFFF;font-family:Arial;background-color: rgba(0,73,122,0.6);'><td style='border-top-left-radius:6px;border-bottom-left-radius:6px;' align='right'>Compromisos:</td><td style='border-top-right-radius:6px;border-bottom-right-radius:6px;padding:10px;' colspan='3'>" + obj.dt.Rows[0][65] + "</td></tr>";
                        cad += "</table><br/><br/><br/><br/><br/>";
                        pan1.Controls.Add(new LiteralControl(cad));
                        obj.dt.Dispose();
                    }
                }
            }
        }




    }
}