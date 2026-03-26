using System;
using System.Collections.Generic;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using intra_library;
using System.IO;
using System.Diagnostics.Eventing.Reader;

namespace evaluaciones2.aspx
{
    public partial class colaboradoresevaluados : System.Web.UI.Page
    {
        DataTable dt1;
        funciones obj;
        string error;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack)
            {
                try
                {
                    /*if (cmd.Value == "editar") editar();
                    if (cmd.Value == "borrar") borrar();
                    if (cmd.Value == "filtrar")
                    {

                    }*/

                    llena_datos();
                }
                catch (Exception er)
                {
                    Response.Write(er.ToString());
                }
            }
            else
            {
                //Response.Write("<center><font color='white'>" + Request.QueryString["ident"] + "  " + Request.QueryString["marc"] + "  " + Request.QueryString["agen"] + "  " + Request.QueryString["noempleado"] + "</font></center>");
                if ((Request.QueryString["ident"] != null) || (Request.QueryString["ident"] != "") || (Request.QueryString["marc"] != null) || (Request.QueryString["marc"] != "") || (Request.QueryString["agen"] != null) || (Request.QueryString["agen"] != "") || (Request.QueryString["noempleado"] != null) || (Request.QueryString["noempleado"] != ""))
                {
                    iduser.Value = Request.QueryString["ident"];
                    marca.Value = Request.QueryString["marc"];
                    agencia.Value = Request.QueryString["agen"];
                    noempleado.Value = Request.QueryString["noempleado"];
                }

                if ((Request.QueryString["nombre"] != null) || (Request.QueryString["nombre"] != "") || (Request.QueryString["puesto"] != null) || (Request.QueryString["puesto"] != "") || (Request.QueryString["dpto"] != null) || (Request.QueryString["dpto"] != ""))
                {
                    //string cadi = "<center><font color='white'><h3>Nombre: " + Request.QueryString["nombre"] + "<br/>Puesto: " + Request.QueryString["puesto"] + "<br/>Departamento: " + Request.QueryString["dpto"] + "</h3></font></center>";
                    string cadi = "<table border='0' style='padding:0px;color:#FFFFFF;font-size: 16px;'>";
                    cadi += "<tr><td>Nombre:</td>";
                    cadi += "<td>&nbsp;&nbsp;&nbsp;" + Request.QueryString["nombre"] + "</td></tr>";
                    cadi += "<tr><td>Puesto:</td>";
                    cadi += "<td>&nbsp;&nbsp;&nbsp;" + Request.QueryString["puesto"] + "</td></tr>";
                    cadi += "<tr><td>Departamento:</td>";
                    cadi += "<td>&nbsp;&nbsp;&nbsp;" + Request.QueryString["dpto"] + "</td></tr>";
                    cadi += "</table>";
                    titulo.Text = cadi;
                }

                llena_datos();
            }

        }


        protected void llena_datos()
        {
            obj = new funciones();
            try
            {
                if (show_facebook())
                {
                    gv.DataSource = dt1;
                    obj.dt.Dispose();
                    gv.DataBind();
                    obj = null;
                }
                else
                {
                    if (error == "Sin Datos")
                    {
                        pan3.Visible = false;
                        //Response.Write("<br/><br/><br/><center><input id='boton' type='button' value='Nuevo' onclick='nuevo();' /></center>");
                        obj = null;
                    }
                    else
                    {
                        Response.Write(error);
                        obj.dt.Dispose();
                        obj = null;
                    }
                }
            }
            catch (Exception er)
            {
                Response.Write(er.ToString());
                obj = null;
            }
        }

        protected void data_enlace(object sender, GridViewRowEventArgs e)
        {
            try
            {
                if (e.Row.DataItemIndex > -1)
                {
                    if (e.Row.DataItemIndex == 0)
                    {
                        gv.HeaderRow.Cells[0].Text = "Id";
                        gv.HeaderRow.Cells[0].HorizontalAlign = HorizontalAlign.Left;
                        gv.HeaderRow.Cells[1].Text = "Marca";
                        gv.HeaderRow.Cells[1].HorizontalAlign = HorizontalAlign.Left;
                        gv.HeaderRow.Cells[2].Text = "Agencia";
                        gv.HeaderRow.Cells[2].HorizontalAlign = HorizontalAlign.Left;
                        gv.HeaderRow.Cells[3].Text = "# Empleado";
                        gv.HeaderRow.Cells[3].HorizontalAlign = HorizontalAlign.Left;
                        gv.HeaderRow.Cells[4].Text = "Nombre";
                        gv.HeaderRow.Cells[4].HorizontalAlign = HorizontalAlign.Left;
                        gv.HeaderRow.Cells[5].Text = "Puesto";
                        gv.HeaderRow.Cells[5].HorizontalAlign = HorizontalAlign.Left;
                        gv.HeaderRow.Cells[6].Text = "Departamento";
                        gv.HeaderRow.Cells[6].HorizontalAlign = HorizontalAlign.Left;
                        gv.HeaderRow.Cells[7].Text = "Jefe Inmediato";
                        gv.HeaderRow.Cells[7].HorizontalAlign = HorizontalAlign.Left;
                        gv.HeaderRow.Cells[8].Text = "";
                        gv.HeaderRow.Cells[8].HorizontalAlign = HorizontalAlign.Left;
                        /*gv.HeaderRow.Cells[8].Text = "Evaluado";
                        gv.HeaderRow.Cells[8].HorizontalAlign = HorizontalAlign.Left;*/

                        /*System.Web.UI.WebControls.TableCell celda = new System.Web.UI.WebControls.TableCell();
                        celda.Controls.Add(new LiteralControl("Boton"));
                        gv.HeaderRow.Cells.Add(celda);*/
                    }

                    Panel div = new Panel();
                    String ids = e.Row.Cells[0].Text.ToString();
                    div.ID = "nek0_" + ids;
                    div.Controls.Add(new LiteralControl(ids));
                    e.Row.Cells[0].Text = "";
                    e.Row.Cells[0].Controls.Add(div);
                    div = null;

                    div = new Panel();
                    div.ID = "nek1_" + ids;
                    div.Controls.Add(new LiteralControl(e.Row.Cells[1].Text.Trim()));
                    e.Row.Cells[1].Text = "";
                    e.Row.Cells[1].Controls.Add(div);
                    div = null;

                    div = new Panel();
                    div.ID = "nek2_" + ids;
                    div.Controls.Add(new LiteralControl(e.Row.Cells[2].Text.Trim()));
                    e.Row.Cells[2].Text = "";
                    e.Row.Cells[2].Controls.Add(div);
                    div = null;

                    div = new Panel();
                    div.ID = "nek3_" + ids;
                    div.Controls.Add(new LiteralControl(e.Row.Cells[3].Text.Trim()));
                    e.Row.Cells[3].Text = "";
                    e.Row.Cells[3].Controls.Add(div);
                    div = null;

                    div = new Panel();
                    div.ID = "nek4_" + ids;
                    div.Controls.Add(new LiteralControl(e.Row.Cells[4].Text.Trim()));
                    e.Row.Cells[4].Text = "";
                    e.Row.Cells[4].Controls.Add(div);
                    div = null;

                    div = new Panel();
                    div.ID = "nek5_" + ids;
                    div.Controls.Add(new LiteralControl(e.Row.Cells[5].Text.Trim()));
                    e.Row.Cells[5].Text = "";
                    e.Row.Cells[5].Controls.Add(div);
                    div = null;

                    div = new Panel();
                    div.ID = "nek6_" + ids;
                    div.Controls.Add(new LiteralControl(e.Row.Cells[6].Text.Trim()));
                    e.Row.Cells[6].Text = "";
                    e.Row.Cells[6].Controls.Add(div);
                    div = null;

                    div = new Panel();
                    div.ID = "nek7_" + ids;
                    div.Controls.Add(new LiteralControl(e.Row.Cells[7].Text.Trim()));
                    e.Row.Cells[7].Text = "";
                    e.Row.Cells[7].Controls.Add(div);
                    div = null;

                    div = new Panel();
                    div.ID = "nek8_" + ids;
                    div.Controls.Add(new LiteralControl(""));
                    e.Row.Cells[8].Text = "";
                    e.Row.Cells[8].Controls.Add(div);
                    div = null;


                }
            }
            catch (Exception er)
            {
                Response.Write(er.ToString());
            }
        }



        private bool show_facebook()
        {
            try
            {
                if (obj.conexion("cons", "select * from Evalcolaborador where jefeinmediato=" + noempleado.Value + " and evaluado='Si'"))
                {
                    if (obj.dt.Rows.Count < 1)
                    {
                        error = "Sin Datos";
                        obj.dt.Dispose();
                        return false;
                    }
                    else
                    {
                        dt1 = obj.dt.Copy();
                        obj.dt.Dispose();
                        return true;
                    }
                }
                else
                {
                    error = obj.error;
                    obj.dt.Dispose();
                    return false;
                }
            }
            catch (Exception er)
            {
                error = er.ToString();
                return false;
            }
        }






    }
}