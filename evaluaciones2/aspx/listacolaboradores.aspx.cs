using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text.RegularExpressions;
using System.Data;
using System.Data.SqlClient;
using intra_library;
using System.IO;
using System.Diagnostics.Eventing.Reader;

namespace evaluaciones2.aspx
{
    public partial class listacolaboradores : System.Web.UI.Page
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

                    }

                    if (!laberror.Visible)
                    {
                        cmd.Value = "";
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
                    nombreji.Value = Request.QueryString["nombre"];
                }

                if ((Request.QueryString["nombre"] != null) || (Request.QueryString["nombre"] != "") || (Request.QueryString["puesto"] != null) || (Request.QueryString["puesto"] != "") || (Request.QueryString["dpto"] != null) || (Request.QueryString["dpto"] != ""))
                {
                    //string cadi = "<center><font color='white'><h3>Nombre: " + Request.QueryString["nombre"] + "<br/>Puesto: " + Request.QueryString["puesto"] + "<br/>Departamento: " + Request.QueryString["dpto"] + "</h3></font></center>";
                    string cadi = "<table border='0' style='padding:0px;color:#FFFFFF;font-size: 16px;'>";
                    cadi += "<tr><td>Nombre:</td>";
                    cadi += "<td>&nbsp;&nbsp;&nbsp;" + nombreji.Value + "</td></tr>";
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
                        Response.Write("<br/><br/><br/><center><input id='boton' type='button' value='Nuevo' onclick='nuevo();' /></center>");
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

        /*protected void editar()
        {
            obj = new funciones();
            try
            {
                laberror.Visible = false;
                if (!editar_facebook(int.Parse(ids.Value), ddl1.Text, ddl2.Text, t1.Text.Trim(), t2.Text.Trim(), t3.Text.Trim()))
                {
                    Response.Write(error);
                }

                pan3.Visible = true;
                obj = null;
            }
            catch (Exception er)
            {
                Response.Write(er.ToString());
                obj = null;
            }
        }

        protected void borrar()
        {
            obj = new funciones();
            try
            {
                laberror.Visible = false;
                if (!borrar_facebook(int.Parse(ids.Value)))
                {
                    Response.Write(error);
                }

                pan3.Visible = true;
                obj = null;

            }
            catch (Exception er)
            {
                Response.Write(er.ToString());
                obj = null;
            }
        }*/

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
                        gv.HeaderRow.Cells[8].Text = "Evaluado";
                        gv.HeaderRow.Cells[8].HorizontalAlign = HorizontalAlign.Left;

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

                    string cad;
                    div = new Panel();
                    div.ID = "nek8_" + ids;
                    
                    if (e.Row.Cells[8].Text.Trim() == "No") cad = "<img id='elboton" + ids + "' name='No' width='50' height='50' src='../img/airplaneblue4.png' />";
                    else if (e.Row.Cells[8].Text.Trim() == "Si") cad = "<img id='elboton" + ids + "' name='Si' width='50' height='50' src='../img/chacado.png' />";
                    else cad = "";

                    div.Controls.Add(new LiteralControl(cad));
                    e.Row.Cells[8].Text = "";
                    e.Row.Cells[8].Controls.Add(div);
                    div = null;

                    /*string cad;
                    div = new Panel();
                    div.ID = "nek8_" + ids;

                    if() cad = "<img width='50' height='50' src='../img/airplaneblue4.png' />";
                    else cad = "<img width='50' height='50' src='../img/airplaneblue4.png' />";
                    
                    div.Controls.Add(new LiteralControl(cad));
                    System.Web.UI.WebControls.TableCell celda2 = new System.Web.UI.WebControls.TableCell();
                    celda2.Controls.Add(div);
                    e.Row.Cells.Add(celda2);
                    div = null;*/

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
                if (obj.conexion("cons", "select * from Evalcolaborador where jefeinmediato=" + noempleado.Value))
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

        /*private bool editar_facebook(int ids, String entradasalida, String depto, String repuve, String placa, String vin)
        {
            funciones obj = new funciones();
            if (obj.conexion("mod", "update Tnfc_scan set io='" + entradasalida + "', depto='" + depto + "',repuve='" + repuve + "', placa='" + placa + "', vin='" + vin + "' where id=" + ids))
            {
                return true;
            }
            else
            {
                error = "Error editar Tnfc_scan: " + obj.error;
                obj.error = null;
                return false;
            }
        }

        private bool borrar_facebook(int ids)
        {
            funciones obj = new funciones();
            if (obj.conexion("mod", "delete from Tnfc_scan where id=" + ids))
            {
                return true;
            }
            else
            {
                error = "Error borrar Tnfc_scan: " + obj.error;
                obj.error = null;
                return false;
            }
        }*/


    }

    }
