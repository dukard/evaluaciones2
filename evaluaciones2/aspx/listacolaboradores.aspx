<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="listacolaboradores.aspx.cs" Inherits="evaluaciones2.aspx.listacolaboradores" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">    
    <link rel="stylesheet" href="../css/jquery-ui20.css" />
    <link rel='stylesheet' href='../css/estilon.css' />
    <style>

.tname{
    color:#FFFFFF;
    font-size:18px;
}


    ::-webkit-scrollbar {
     width: 10px;
    }

    ::-webkit-scrollbar-thumb {
     background-color: rgba(1,90,145,0.7);
     border-radius: 5px;
    }

::-webkit-scrollbar-thumb:hover {
    background-color: rgba(0,114,181,0.7);
}


    </style>
    <title></title>    
    <script type="text/javascript" src="../js/jquery-3.6.0.js"></script>
  <!--    <script type="text/javascript" src="../js/jquery.min.js"></script>   -->
    <script type="text/javascript" src="../js/filters.js"></script>
    <script type="text/javascript" src="../js/jquery-ui20.js"></script>
    <script type="text/javascript">
        var x,igual;
        x = $(document);
        x.ready(def_eventos);

        function def_eventos() {
            otravez();
            $("#gv").attr("style", "border-collapse:collapse;");
            $("[id^='gv_nek0']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:50px;");
            $("[id^='gv_nek1']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:150px;");
            $("[id^='gv_nek2']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:150px;");
            $("[id^='gv_nek3']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:100px;");
            $("[id^='gv_nek4']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:300px;");
            $("[id^='gv_nek5']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:300px;");
            $("[id^='gv_nek6']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:300px;");
            $("[id^='gv_nek7']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:120px;");
            $("[id^='gv_nek8']").attr("style", "padding: 0px 0px 0px 5px;overflow:hidden;width:70px;");           
            $("#larow").attr("style", "font-size:15px;border-right-style:groove;border-left-style:groove;border-bottom-style:groove;border-right-width:thin;border-left-width:thin;border-bottom-width:thin;border-top-style: groove;border-top-width: thin;background-color:#4581cc;color:#FFFFFF");
            $("#encab0").attr("style", "font-size:15px;background-color:#FFFFFF;color:#FFFFFF");
            $("[class^='hor']").attr("style", "font-size:15px;border-right-style:groove;border-left-style:groove;border-bottom-style:groove;border-right-width:thin;border-left-width:thin;border-bottom-width:thin;border-top-style: groove;border-top-width: thin;background-color:#FFFFFF;");
            $("[class^='hor']").hover(estilo1, estilo2);
            $("[class^='hor']").click(show_eval2);
            ////$("#pan1").attr("style", "width:" + ($("#gv").width() + 25) + "px;height:" + (screen.height - 220).toString() + "px;overflow:auto;");
            $("#pan1").attr("width", (((screen.width) * 95) / 100));
            $("#pan1").attr("height", ((screen.height * 80) / 100));
            $("#boton3").attr("value", "Cancelar");


            if (($("#cmd").val() == "") || ($("#cmd").val() == "exportar")) $("#snuevo").hide();
            else {
                switch ($("#cmd").val()) {
                    case "nuevo": $("#boton2").attr("value", "Agregar"); break;
                    case "editar": $("#boton2").attr("value", "Editar"); break;
                }
            }

            $("#box").keyup(function () {
                $.uiTableFilter($('#gv'), this.value);
            });

            $("#waiting").hide();

            /////////$("[id^='elboton']").click(show_eval);

        }


        function show_eval2() {
            var cadena, cad;

            //alert("id: " + $("#iduser").val() + "  idempleado: " + $("#noempleado").val());
            //alert("id: " + $.trim($(this).children(":eq(0)").text()) + "  idempleado: " + $.trim($(this).children(":eq(3)").text()));

            cadena = $.trim($(this).children(":eq(8)").children().html());
            cad = cadena.substring((cadena.indexOf("name=") + 6), ((cadena.indexOf("name=")) + 8));
            cadena = $.trim($(this).children(":eq(4)").children().html());

            if (cad == "Si") return;
            else {
                $("#pan3").hide();
                $("#waiting").show();
                window.location = "evaluar.aspx?idjefeinmediato=" + $("#iduser").val() + "&noempleado1=" + $("#noempleado").val() + "&idcolaborador=" + $.trim($(this).children(":eq(0)").text()) + "&noempleado2=" + $.trim($(this).children(":eq(3)").text()) + "&marca2=" + $("#marca").val() + "&agencia2=" + $("#agencia").val() + "&nombreji=" + $("#nombreji").val() + "&nombrecolab=" + cadena;
            }            
        }

        /*function show_eval() {
            alert($(this).attr("name"));
        }*/


        /*function nuevo() {
            $("#pan3").hide();
            $("#boton").hide();
            $("#snuevo").show();
            $("#boton2").attr("value", "Agregar");
            $("#t1").val("");
            $("#t2").val("");
            $("#t3").val("");
            $("#t4").val("");
            $("#t5").val("");
            $("#t6").val("");
            $("#t7").val("");
            $("#marca").val("");
            $("#agencia").val("");
        }*/

        /***********************function editar(entradasalida, depto, repuve, placa, vin) {
            $("#pan3").hide();
            $("#snuevo").show();
            $("#boton2").attr("value", "Editar");
            
            //$("#ddl1 option[value='" + entradasalida + "']").attr("selected", true);
            //$("#ddl2 option[value='" + depto + "']").attr("selected", true);

            $("#ddl1").val(entradasalida);
            $("#ddl2").val(depto);

            $("#t1").val(repuve);
            $("#t2").val(placa);
            $("#t3").val(vin);
        }

        function act_boton() {
            switch ($("#boton2").attr("value")) {
                //case "Agregar": if (chekeo(true)) { return; } $("#cmd").val("nuevo"); break;
                case "Editar": if (chekeo(false)) { return; } $("#cmd").val("editar"); break;
            }
            document.forms[0].submit();
        }**********************/

        /******************function act_boton2() {
            $("#pan3").show();
            $("#boton").show();
            $("#snuevo").hide();
        }

        function chekeo(quien) {
            if (quien) {
                if ($.trim($("#t1").val()) == "" || $.trim($("#t2").val()) == "") { alert("Algunos campos son requeridos."); return true; }
            }
            else {
                if ($.trim($("#t1").val()) == "" || $.trim($("#t2").val()) == "") { alert("Algunos campos son requeridos."); return true; }
            }

            //if (!email_val($.trim($("#t4").val()))) { alert("Correo no válido."); return true; }
            //if (chk_int($.trim($("#t3").val()))) { alert("Agencia:sólo numero entero."); return true; }
            return false;
        }

        function email_val(correo) {
            var regex = /^([a-zA-Z0-9_\.\-\+])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$/;
            return regex.test(correo);
        }

        function chk_int(valor) {
            var n, num;
            for (n = 0; n < valor.length; n++) {
                num = valor.charCodeAt(n);
                if (!((num > 47) && (num < 58))) return true;
            }

            return false;
        }***********************************/

        function otravez() {
            var i;

            i = 0;
            $("#gv tr").each(function () {
                if (i > 0) {
                    $(this).attr("id", $.trim($(this).children(":eq(0)").text()) + "_" + i);
                    $(this).attr("class", "hor" + i);
                    $(this).children(":first").attr("id", "ver" + i);
                }
                else {
                    $(this).attr("id", "encab0");
                }
                i++;
            }
            );
        }


        function estilo1() {
            $("#" + $(this).attr("id")).attr("style", "font-size:15px;font-weight: bold;border-right-style:groove;border-left-style:groove;border-bottom-style:groove;border-right-width:thin;border-left-width:thin;border-bottom-width:thin;border-top-style: groove;border-top-width: thin;background-color:#DBBCF8;cursor:pointer;");
        }

        function estilo2() { 
            actual = $(this).attr("id");
            $("#" + actual).attr("style", "font-size:15px;border-bottom-style:groove;border-bottom-width:thin;border-top-style: groove;border-top-width: thin;background-color:#FFFFFF;cursor:default;");
        }


        
    </script>
</head>
<body>
    <form id="form1" runat="server">
    <asp:HiddenField ID="iduser" runat="server" />
    <asp:HiddenField ID="noempleado" runat="server" />
    <asp:HiddenField ID="nombreji" runat="server" />
    <asp:HiddenField ID="cmd" runat="server" />
    <asp:HiddenField ID="ids" runat="server" />
    <asp:HiddenField ID="marca" runat="server" />
    <asp:HiddenField ID="agencia" runat="server" />

<table width="100%" border="0">
<tr>
<td>
    <asp:Label ID="titulo" runat="server"></asp:Label>
</td>
<td>
 
    <center><div id="quick"><div id="caja"><input id="box" name="box" type="text" /></div></div></center>

</td>
</tr>
<tr>
<td colspan="2">  
        
        <center><img id="waiting" src="../img/giphy.gif" /></center>

        <asp:Panel ID="pan3" runat="server">
   
          <div id="lacaja">
          <center>          
          <table>
          <tr>
          <td>
          <table cellspacing="1" id="latabla" style="border-collapse:collapse;">
	      <tr id="larow">
          <th align="left" width="55">Id</th>
          <th align="left" width="155">Marca</th>
          <th align="left" width="155">Agencia</th>
          <th align="left" width="100"># Empleado</th>
          <th align="left" width="300">Nombre</th>
          <th align="left" width="300">Puesto</th>
          <th align="left" width="300">Departamento</th>
          <th align="left" width="120">Jefe Inmediato</th>
          <th align="left" width="70">Evaluado</th>
		  </tr>          </table>       
          <asp:Panel ID="pan1" runat="server">
             <asp:GridView ID="gv" runat="server" GridLines="None" onrowdatabound="data_enlace"></asp:GridView>
          </asp:Panel>
          </td>
          </tr>
          </table>           
          </center>
          </div>
          </asp:Panel>
         <asp:Panel ID="snuevo" runat="server">
             <br />
             <br />
             <br />
         <center>
         <asp:Label ID="laberror" runat="server"></asp:Label>
         <table>
         <tr>
         <td class="tname" align="right">Entrada/Salida:</td>
         <td><asp:DropDownList ID="ddl1" runat="server" AutoPostBack="false"></asp:DropDownList></td>
         </tr>         
         <tr>
         <td class="tname" align="right">Departamento:</td>
         <td><asp:DropDownList ID="ddl2" runat="server" AutoPostBack="false"></asp:DropDownList></td>
         </tr>         
         <tr>
         <td class="tname" align="right">Repuve:</td>
         <td><asp:TextBox ID="t1" runat="server" MaxLength="30" Width="300px"></asp:TextBox></td>
         </tr>
         <tr>
         <td class="tname" align="right">Placa:</td>
         <td><asp:TextBox ID="t2" runat="server" MaxLength="50" Width="300px"></asp:TextBox></td>
         </tr>
         <tr>
         <td class="tname" align="right">VIN:</td>
         <td><asp:TextBox ID="t3" runat="server" MaxLength="15" Width="300px"></asp:TextBox></td>
         </tr>                  
         </table>
         <input id="boton2" type="button" onclick="act_boton();" />
         <input id="boton3" type="button" onclick="act_boton2();" />
         </center>
         </asp:Panel>
         



</td>
</tr>
</table>


    </form>
</body>
</html>

