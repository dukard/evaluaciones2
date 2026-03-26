<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="evaluar.aspx.cs" Inherits="evaluaciones2.aspx.evaluar" ValidateRequest="false" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <style>


html, body {
    width:100%;
    height: 100vh;
    padding: 0;
    margin: 0;
    overflow: hidden;
}

.apuntar{
    cursor:pointer;
}

.ces{
    font-size:20px;
}

body {
  background-image:url("../img/plantilla02.png");
  font-family:arial,sans-serif;
}

.slider {    
    width:100%;
    height: 100vh;    
    overflow: hidden;
}

.caja{
    width:100%;
    height:50px;    
    overflow: auto;        
}

.caja::-webkit-scrollbar {
  width: 7px;
  height: 7px;
}
.caja::-webkit-scrollbar-thumb {
  background-color: rgba(0,39,84,0.6);
  border-radius: 5px;
}

.caja::-webkit-scrollbar-thumb:hover{
  background-color: rgba(0,0,0,0.3);
}

.topboton{
    /*background-color:#00FF00;*/
    width:100px;
    line-height: 40px;
    height:40px;
    margin-top: 5px;
    color: #FFFFFF;
    font-size:larger;
    background-image:url("../img/wally9.png");
    background-position:center;
    background-repeat: no-repeat;
    background-size:cover;
  text-align:center;  
}


.slides {
    width:100%;
    height: calc(100vh - 60px);    
  display: flex;  
  overflow-x: auto;
  scroll-snap-type: x mandatory;  
  scroll-behavior: smooth;
  -webkit-overflow-scrolling: touch;
}

.slides > div {
  scroll-snap-align: start;
  flex-shrink: 0;
  width:100%;
  height: calc(100vh - 60px);
  margin-right: 50px;  
  transform-origin: center center;
  transform: scale(1);
  transition: transform 0.5s;
  position: relative;
  display: flex;  
}

.contenido{
  background-color:rgba(0,0,0,0.2);
  width:99%;  
  height: calc(100vh - 80px);
  padding: 10px;
  border-radius: 10px;
  text-align: justify;
  text-justify: inter-word;
  color: #FFFFFF;
}

.contenido td{
  font-size:x-large ;
  color: #FFFFFF;
}

.leyenda{
  border-collapse:separate;
  border:solid white 1px;
  border-radius:6px;
  margin-right: 10px;
}

.leyenda td{
  font-size:large;
  color: #FFFFFF;  
}

.seleccion td{
  color:#000000;
  border:solid white 1px;
  border-radius:6px; 
  width:110px;
  text-align: center;
}

.seleccion td div:hover{
  color: #FFFFFF;
  background-color:rgba(0,0,0,0.5);
  cursor: pointer;
}

.slides::-webkit-scrollbar {
  width: 7px;
  height: 7px;
}

.slides::-webkit-scrollbar-thumb {
  background-color: rgba(0,39,84,0.6);
  border-radius: 5px;
}

.slides::-webkit-scrollbar-thumb:hover{
  background-color: rgba(0,0,0,0.3);
}

td > a { 
  text-decoration: none;
  display: inline-block;
}

/* Don't need button navigation */
@supports (scroll-snap-type) {
  .caja > a {
    display: none;
  }
}

.resp1{  
  background-color:#fafcba;
}

.resp2{
  background-color: #98cee0;
}

.resp3{
  background-color: #f9e3f2;
}

.resp4{
  background-color: #98ba7a;
}


#tcompromisos{
    width:80%;
    height: 40vh;
    color:#FFFFFF;
    font-family:Arial;
    font-size:xx-large;
    background-color: rgba(0,0,0,0.5);
    resize:none;
    border-radius: 5px;
    border:none;
}

#tcompromisos::-webkit-scrollbar {
  width: 10px;
  height: 10px;
}
#tcompromisos::-webkit-scrollbar-thumb {
  background-color: rgba(26,163,182,0.6);
  border-radius: 5px;
}

#tcompromisos::-webkit-scrollbar-thumb:hover{
  background-color: rgba(255,255,255,0.7);
  cursor:pointer;
}

</style>
    <title></title>
    <script type="text/javascript" src="../js/jquery-1.11.3.min.js"></script>
<script type="text/javascript">

        var x;
        x = $(document);
        x.ready(def_eventos);

        var lasrespuestas= [
            ['', ''],
            ['', ''],
            ['', ''],
            ['', ''],
            ['', ''],
            ['', ''],
            ['', ''],
            ['', ''],
            ['', ''],
            ['', ''],
            ['', '']
        ];
        

        function def_eventos() {
            $(".respuesta").click(memory);
            $("#benviar").click(enviar);
            $(".apuntar").click(memory2);
            $(".indiceback").click(function () { window.location.href = '#slide-0'; });
        }

        function memory(){
          var ids=$(this).attr("id");
          var pactual=parseInt(ids.substring(1,ids.indexOf(":")));
          lasrespuestas[(pactual-1)][0]=ids;
          lasrespuestas[(pactual-1)][1]=$(this).text();
          let pedazos=ids.split(":");
          unselect(pedazos[0]);
          $("#" + pedazos[0] + "_" + pedazos[1]).attr("style","background-color: rgba(0,0,0,0.7);border:solid black 2px;");
          window.location.href = '#slide-' + (pactual+1);
    }


    function memory2() {
        var ids = $(this).attr("id");
        var letra = ids.substring(0, 1);
        var pactual = parseInt(ids.substring(1));

        if (letra == "a") window.location.href = '#slide-' + (pactual - 1);
        else if (letra == "s") window.location.href = '#slide-' + (pactual + 1);
    }


        function unselect(pregunta){
            $("#" + pregunta + "_r1").attr("style","background-color:#fafcba;");
            $("#" + pregunta + "_r2").attr("style","background-color:#98cee0;");
            $("#" + pregunta + "_r3").attr("style","background-color:#f9e3f2");
            $("#" + pregunta + "_r4").attr("style","background-color:#98ba7a");
        }

        function enviar() {
            var i,cad="",pes="",ces="";

            $(".pes").each(function () {
                pes += $(this).text() + "%&";
            });

            pes = pes.substring(0, (pes.length - 2));
            $("#pes").val(pes);

            $(".ces").each(function () {
                ces += $(this).text() + "%&";
            });

            ces = ces.substring(0, (ces.length - 2));
            $("#ces").val(ces);

            for (i = 0; i < 11; i++) {

                if (lasrespuestas[i][0] == "") {
                    alert("Falta de Responder la Pregunta: " + (i + 1));
                    window.location.href = '#slide-' + (i + 1);
                    return;
                }
                else {
                    cad += lasrespuestas[i][0] + "&#" + lasrespuestas[i][1] + "&%";
                }
            }

            cad = cad.substring(0, (cad.length - 2));            
            $("#respuestas").val(cad);
            $("#cmd").val("nuevo");
            document.forms[0].submit();
        }


</script>
</head>
<body>
    <form id="form1" runat="server">
        <asp:HiddenField ID="cmd" runat="server" />
        <asp:HiddenField ID="pes" runat="server" />
        <asp:HiddenField ID="ces" runat="server" />
        <asp:HiddenField ID="respuestas" runat="server" />
        <asp:HiddenField ID="idjefeinmediato" runat="server" />
        <asp:HiddenField ID="noempleado1" runat="server" />
        <asp:HiddenField ID="idcolaborador" runat="server" />
        <asp:HiddenField ID="noempleado2" runat="server" />
        <asp:HiddenField ID="marca" runat="server" />
        <asp:HiddenField ID="agencia" runat="server" />
        <asp:HiddenField ID="nombreji" runat="server" />
        <asp:HiddenField ID="nombrecolab" runat="server" />

        
        <div class="slider">
        <div class="caja">          
          <table border="0" cellpadding="0" cellspacing="0" width="100%">
            <tr>
              <td><a href="#slide-0"><div class="topboton">NOTAS</div></a></td>
              <td><a href="#slide-1"><div class="topboton">1</div></a></td>
              <td><a href="#slide-2"><div class="topboton">2</div></a></td>
              <td><a href="#slide-3"><div class="topboton">3</div></a></td>
              <td><a href="#slide-4"><div class="topboton">4</div></a></td>
              <td><a href="#slide-5"><div class="topboton">5</div></a></td>
              <td><a href="#slide-6"><div class="topboton">6</div></a></td>
              <td><a href="#slide-7"><div class="topboton">7</div></a></td>
              <td><a href="#slide-8"><div class="topboton">8</div></a></td>
              <td><a href="#slide-9"><div class="topboton">9</div></a></td>
              <td><a href="#slide-10"><div class="topboton">10</div></a></td>
              <td><a href="#slide-11"><div class="topboton">11</div></a></td>
              <td><a href="#slide-12"><div class="topboton">FINAL</div></a></td>
            </tr>
          </table>              
        </div>
        
      
        <div class="slides">
          <div id="slide-0">
            <div class="contenido">
                <table width="100%" border="0">
                    <tr>
                        <td><h3>I.  Contribución Individual</h3></td>
                        <td width="10%" align="right" valign="top"><img id="s0" class="apuntar" width="40" height="50" src="../img/flecha_r.png" /></td>
                    </tr>
                </table>
                <h3>Lea cuidadosamente los criterios de desempeño que encontrará a continuación y determine el nivel de desempeño que el colaborador ha demostrado en cada uno.</h3>
            </div>
          </div>
          <div id="slide-1">
            <div class="contenido">
              
              
              <table style="background-color: rgba(0,0,0,0.1);border-radius:6px;" width="100%" cellspacing="0" border="0">
                <tr>
                  <td style="background-color: rgba(0,0,0,0.5);border-top-left-radius: 5px;border-bottom-left-radius: 5px;padding:10px;" rowspan="2" valign="middle">1</td>                 
                  <td style="background-color: rgba(0,0,0,0.1);" width="220" align="right">Aspecto a evaluar:&nbsp;</td>
                  <td class="pes">Puntualidad</td>
                  <td rowspan="2" valign="middle">
                    <table class="leyenda" width="450" border="0">
                      <tr>
                        <td style="color:#000000"  bgcolor="#fafcba" align="center">Deficiente</td>
                        <td style="color:#000000"  bgcolor="#98cee0" align="center">Regular</td>
                        <td style="color:#000000"  bgcolor="#f9e3f2" align="center">Bueno</td>
                        <td style="color:#000000"  bgcolor="#98ba7a" align="center">Excelente</td>
                      </tr>
                      <tr>
                        <td align="center">0 - 49.99</td>
                        <td align="center">50 - 74.99</td>
                        <td align="center">75 - 89.99</td>
                        <td align="center">90 - 100</td>
                      </tr>
                    </table>
                  </td>
                    <td rowspan="2" valign="middle">
                        <table border="0" cellpadding="8">
                            <tr>
                                <td valign="middle">
                                    <img id="a1" class="apuntar" width="40" height="50" src="../img/flecha_l.png" /></td>
                                <td valign="middle">
                                    <img style="cursor: pointer;" class="indiceback" height="50" src="../img/reload.png" /></td>
                                <td valign="middle">
                                    <img id="s1" class="apuntar" width="40" height="50" src="../img/flecha_r.png" /></td>
                            </tr>
                        </table>
                   </td>
                </tr>
                <tr>                  
                  <td style="background-color: rgba(0,0,0,0.1);" align="right">Descripción:&nbsp;</td>
                  <td style="padding-right: 5px;" class="ces">Demuestra compromiso al cumplir con los horarios establecidos de trabajo.</td>                  
                </tr>                
              </table>

              <center>
              <table class="seleccion" style="margin-top:150px" border="0" cellspacing="20">
                <tr>
                  <td id="p1_r1" class="resp1"><div id="p1:r1:50" class="respuesta">Deficiente</div></td>
                  <td id="p1_r2" class="resp2"><div id="p1:r2:75" class="respuesta">Regular</div></td>
                  <td id="p1_r3" class="resp3"><div id="p1:r3:90" class="respuesta">Bueno</div></td>
                  <td id="p1_r4" class="resp4"><div id="p1:r4:100" class="respuesta">Excelente</div></td>
                </tr>                
              </table>
              </center>

              
            </div>
          </div>
          <div id="slide-2">
            <div class="contenido">


              <table style="background-color: rgba(0,0,0,0.1);border-radius:6px;" width="100%" cellspacing="0" border="0">
                <tr>       
                  <td style="background-color: rgba(0,0,0,0.5);border-top-left-radius: 5px;border-bottom-left-radius: 5px;padding:10px;" rowspan="2" valign="middle">2</td>          
                  <td style="background-color: rgba(0,0,0,0.1);" width="220" align="right">Aspecto a evaluar:&nbsp;</td>
                  <td class="pes">Responsabilidad</td>
                  <td rowspan="2" valign="middle">
                    <table class="leyenda" width="450" border="0">
                      <tr>
                        <td style="color:#000000"  bgcolor="#fafcba" align="center">Deficiente</td>
                        <td style="color:#000000"  bgcolor="#98cee0" align="center">Regular</td>
                        <td style="color:#000000"  bgcolor="#f9e3f2" align="center">Bueno</td>
                        <td style="color:#000000"  bgcolor="#98ba7a" align="center">Excelente</td>
                      </tr>
                      <tr>
                        <td align="center">0 - 49.99</td>
                        <td align="center">50 - 74.99</td>
                        <td align="center">75 - 89.99</td>
                        <td align="center">90 - 100</td>
                      </tr>
                    </table>
                  </td>
                    <td rowspan="2" valign="middle">
                        <table border="0" cellpadding="8">
                            <tr>
                                <td valign="middle">
                                    <img id="a2" class="apuntar" width="40" height="50" src="../img/flecha_l.png" /></td>
                                <td valign="middle">
                                    <img style="cursor: pointer;" class="indiceback" height="50" src="../img/reload.png" /></td>
                                <td valign="middle">
                                    <img id="s2" class="apuntar" width="40" height="50" src="../img/flecha_r.png" /></td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr>                  
                  <td style="background-color: rgba(0,0,0,0.1);" align="right">Descripción:&nbsp;</td>
                  <td style="padding-right: 5px;" class="ces">Capacidad para sentir como propios los objetivos de la organización y cumplir con las obligaciones personales, profesionales y organizacionales, teniendo conciencia del rol dentro de la cadena de valor y poniendo, el compromiso con las tareas, por encima de los propios intereses.</td>                  
                </tr>                
              </table>

              <center>
              <table class="seleccion" style="margin-top:150px" border="0" cellspacing="20">
                <tr>
                  <td id="p2_r1" class="resp1"><div id="p2:r1:50" class="respuesta">Deficiente</div></td>
                  <td id="p2_r2" class="resp2"><div id="p2:r2:75" class="respuesta">Regular</div></td>
                  <td id="p2_r3" class="resp3"><div id="p2:r3:90" class="respuesta">Bueno</div></td>
                  <td id="p2_r4" class="resp4"><div id="p2:r4:100" class="respuesta">Excelente</div></td>
                </tr>                
              </table>
              </center>
              

            </div>
          </div>
          <div id="slide-3">
            <div class="contenido">
              

              <table style="background-color: rgba(0,0,0,0.1);border-radius:6px;" width="100%" cellspacing="0" border="0">
                <tr>      
                  <td style="background-color: rgba(0,0,0,0.5);border-top-left-radius: 5px;border-bottom-left-radius: 5px;padding:10px;" rowspan="2" valign="middle">3</td>           
                  <td style="background-color: rgba(0,0,0,0.1);" width="220" align="right">Aspecto a evaluar:&nbsp;</td>
                  <td class="pes">Organización</td>
                  <td rowspan="2" valign="middle">
                    <table class="leyenda" width="450" border="0">
                      <tr>
                        <td style="color:#000000"  bgcolor="#fafcba" align="center">Deficiente</td>
                        <td style="color:#000000"  bgcolor="#98cee0" align="center">Regular</td>
                        <td style="color:#000000"  bgcolor="#f9e3f2" align="center">Bueno</td>
                        <td style="color:#000000"  bgcolor="#98ba7a" align="center">Excelente</td>
                      </tr>
                      <tr>
                        <td align="center">0 - 49.99</td>
                        <td align="center">50 - 74.99</td>
                        <td align="center">75 - 89.99</td>
                        <td align="center">90 - 100</td>
                      </tr>
                    </table>
                  </td>
                    <td rowspan="2" valign="middle">
                        <table border="0" cellpadding="8">
                            <tr>
                                <td valign="middle">
                                    <img id="a3" class="apuntar" width="40" height="50" src="../img/flecha_l.png" /></td>
                                <td valign="middle">
                                    <img style="cursor: pointer;" class="indiceback" height="50" src="../img/reload.png" /></td>
                                <td valign="middle">
                                    <img id="s3" class="apuntar" width="40" height="50" src="../img/flecha_r.png" /></td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr>                  
                  <td style="background-color: rgba(0,0,0,0.1);" align="right">Descripción:&nbsp;</td>
                  <td style="padding-right: 5px;" class="ces">Posee el hábito que le permite  mantener las áreas de trabajo limpias, priorizar las tareas y administrar bien el tiempo.</td>                  
                </tr>                
              </table>

              <center>
              <table class="seleccion" style="margin-top:150px" border="0" cellspacing="20">
                <tr>
                  <td id="p3_r1" class="resp1"><div id="p3:r1:50" class="respuesta">Deficiente</div></td>
                  <td id="p3_r2" class="resp2"><div id="p3:r2:75" class="respuesta">Regular</div></td>
                  <td id="p3_r3" class="resp3"><div id="p3:r3:90" class="respuesta">Bueno</div></td>
                  <td id="p3_r4" class="resp4"><div id="p3:r4:100" class="respuesta">Excelente</div></td>
                </tr>                
              </table>
            </center>
              
              
            </div>
          </div>
          <div id="slide-4">
            <div class="contenido">
              

              <table style="background-color: rgba(0,0,0,0.1);border-radius:6px;" width="100%" cellspacing="0" border="0">
                <tr> 
                  <td style="background-color: rgba(0,0,0,0.5);border-top-left-radius: 5px;border-bottom-left-radius: 5px;padding:10px;" rowspan="2" valign="middle">4</td>                
                  <td style="background-color: rgba(0,0,0,0.1);" width="220" align="right">Aspecto a evaluar:&nbsp;</td>
                  <td class="pes">Calidad</td>
                  <td rowspan="2" valign="middle">
                    <table class="leyenda" width="450" border="0">
                      <tr>
                        <td style="color:#000000"  bgcolor="#fafcba" align="center">Deficiente</td>
                        <td style="color:#000000"  bgcolor="#98cee0" align="center">Regular</td>
                        <td style="color:#000000"  bgcolor="#f9e3f2" align="center">Bueno</td>
                        <td style="color:#000000"  bgcolor="#98ba7a" align="center">Excelente</td>
                      </tr>
                      <tr>
                        <td align="center">0 - 49.99</td>
                        <td align="center">50 - 74.99</td>
                        <td align="center">75 - 89.99</td>
                        <td align="center">90 - 100</td>
                      </tr>
                    </table>
                  </td>
                    <td rowspan="2" valign="middle">
                        <table border="0" cellpadding="8">
                            <tr>
                                <td valign="middle">
                                    <img id="a4" class="apuntar" width="40" height="50" src="../img/flecha_l.png" /></td>
                                <td valign="middle">
                                    <img style="cursor: pointer;" class="indiceback" height="50" src="../img/reload.png" /></td>
                                <td valign="middle">
                                    <img id="s4" class="apuntar" width="40" height="50" src="../img/flecha_r.png" /></td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr>                  
                  <td style="background-color: rgba(0,0,0,0.1);" align="right">Descripción:&nbsp;</td>
                  <td style="padding-right: 5px;" class="ces">Posee conocimientos y destrezas que le permiten ejercer sus tareas de la mejor manera buscando siempre la excelencia.</td>                  
                </tr>                
              </table>

              <center>
              <table class="seleccion" style="margin-top:150px" border="0" cellspacing="20">
                <tr>
                  <td id="p4_r1" class="resp1"><div id="p4:r1:50" class="respuesta">Deficiente</div></td>
                  <td id="p4_r2" class="resp2"><div id="p4:r2:75" class="respuesta">Regular</div></td>
                  <td id="p4_r3" class="resp3"><div id="p4:r3:90" class="respuesta">Bueno</div></td>
                  <td id="p4_r4" class="resp4"><div id="p4:r4:100" class="respuesta">Excelente</div></td>
                </tr>                
              </table>
            </center>
              
              
            </div>
          </div>
          <div id="slide-5">
            <div class="contenido">
              

              <table style="background-color: rgba(0,0,0,0.1);border-radius:6px;" width="100%" cellspacing="0" border="0">
                <tr> 
                  <td style="background-color: rgba(0,0,0,0.5);border-top-left-radius: 5px;border-bottom-left-radius: 5px;padding:10px;" rowspan="2" valign="middle">5</td>                
                  <td style="background-color: rgba(0,0,0,0.1);" width="220" align="right">Aspecto a evaluar:&nbsp;</td>
                  <td class="pes">Trabajo en equipo</td>
                  <td rowspan="2" valign="middle">
                    <table class="leyenda" width="450" border="0">
                      <tr>
                        <td style="color:#000000"  bgcolor="#fafcba" align="center">Deficiente</td>
                        <td style="color:#000000"  bgcolor="#98cee0" align="center">Regular</td>
                        <td style="color:#000000"  bgcolor="#f9e3f2" align="center">Bueno</td>
                        <td style="color:#000000"  bgcolor="#98ba7a" align="center">Excelente</td>
                      </tr>
                      <tr>
                        <td align="center">0 - 49.99</td>
                        <td align="center">50 - 74.99</td>
                        <td align="center">75 - 89.99</td>
                        <td align="center">90 - 100</td>
                      </tr>
                    </table>
                  </td>
                    <td rowspan="2" valign="middle">
                        <table border="0" cellpadding="8">
                            <tr>
                                <td valign="middle">
                                    <img id="a5" class="apuntar" width="40" height="50" src="../img/flecha_l.png" /></td>
                                <td valign="middle">
                                    <img style="cursor: pointer;" class="indiceback" height="50" src="../img/reload.png" /></td>
                                <td valign="middle">
                                    <img id="s5" class="apuntar" width="40" height="50" src="../img/flecha_r.png" /></td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr>                  
                  <td style="background-color: rgba(0,0,0,0.1);" align="right">Descripción:&nbsp;</td>
                  <td style="padding-right: 5px;" class="ces">Capacidad de trabajar en colaboración y cooperación con grupos multidisciplinarios, con otras áreas de la organización u organismos externos con los que deba interactuar. Implica tener expectativas positivas respecto de los demás, y comprensión interpersonal.</td>                  
                </tr>                
              </table>

              <center>
              <table class="seleccion" style="margin-top:150px" border="0" cellspacing="20">
                <tr>
                  <td id="p5_r1" class="resp1"><div id="p5:r1:50" class="respuesta">Deficiente</div></td>
                  <td id="p5_r2" class="resp2"><div id="p5:r2:75" class="respuesta">Regular</div></td>
                  <td id="p5_r3" class="resp3"><div id="p5:r3:90" class="respuesta">Bueno</div></td>
                  <td id="p5_r4" class="resp4"><div id="p5:r4:100" class="respuesta">Excelente</div></td>
                </tr>                
              </table>
            </center>
              
              
            </div>
          </div>
          <div id="slide-6">
            <div class="contenido">
              

              <table style="background-color: rgba(0,0,0,0.1);border-radius:6px;" width="100%" cellspacing="0" border="0">
                <tr> 
                  <td style="background-color: rgba(0,0,0,0.5);border-top-left-radius: 5px;border-bottom-left-radius: 5px;padding:10px;" rowspan="2" valign="middle">6</td>                
                  <td style="background-color: rgba(0,0,0,0.1);" width="220" align="right">Aspecto a evaluar:&nbsp;</td>
                  <td class="pes">Apego a normas</td>
                  <td rowspan="2" valign="middle">
                    <table class="leyenda" width="450" border="0">
                      <tr>
                        <td style="color:#000000"  bgcolor="#fafcba" align="center">Deficiente</td>
                        <td style="color:#000000"  bgcolor="#98cee0" align="center">Regular</td>
                        <td style="color:#000000"  bgcolor="#f9e3f2" align="center">Bueno</td>
                        <td style="color:#000000"  bgcolor="#98ba7a" align="center">Excelente</td>
                      </tr>
                      <tr>
                        <td align="center">0 - 49.99</td>
                        <td align="center">50 - 74.99</td>
                        <td align="center">75 - 89.99</td>
                        <td align="center">90 - 100</td>
                      </tr>
                    </table>
                  </td>
                    <td rowspan="2" valign="middle">
                        <table border="0" cellpadding="8">
                            <tr>
                                <td valign="middle">
                                    <img id="a6" class="apuntar" width="40" height="50" src="../img/flecha_l.png" /></td>
                                <td valign="middle">
                                    <img style="cursor: pointer;" class="indiceback" height="50" src="../img/reload.png" /></td>
                                <td valign="middle">
                                    <img id="s6" class="apuntar" width="40" height="50" src="../img/flecha_r.png" /></td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr>                  
                  <td style="background-color: rgba(0,0,0,0.1);" align="right">Descripción:&nbsp;</td>
                  <td style="padding-right: 5px;" class="ces">Se apega a políticas, se siente parte integral de la empresa y participa en su misión, visión y filosofía.</td>                  
                </tr>                
              </table>

              <center>
              <table class="seleccion" style="margin-top:150px" border="0" cellspacing="20">
                <tr>
                  <td id="p6_r1" class="resp1"><div id="p6:r1:50" class="respuesta">Deficiente</div></td>
                  <td id="p6_r2" class="resp2"><div id="p6:r2:75" class="respuesta">Regular</div></td>
                  <td id="p6_r3" class="resp3"><div id="p6:r3:90" class="respuesta">Bueno</div></td>
                  <td id="p6_r4" class="resp4"><div id="p6:r4:100" class="respuesta">Excelente</div></td>
                </tr>                
              </table>
            </center>
              
              
            </div>
          </div>
          <div id="slide-7">
            <div class="contenido">
              

              <table style="background-color: rgba(0,0,0,0.1);border-radius:6px;" width="100%" cellspacing="0" border="0">
                <tr> 
                  <td style="background-color: rgba(0,0,0,0.5);border-top-left-radius: 5px;border-bottom-left-radius: 5px;padding:10px;" rowspan="2" valign="middle">7</td>                
                  <td style="background-color: rgba(0,0,0,0.1);" width="220" align="right">Aspecto a evaluar:&nbsp;</td>
                  <td class="pes">Actitud positiva</td>
                  <td rowspan="2" valign="middle">
                    <table class="leyenda" width="450" border="0">
                      <tr>
                        <td style="color:#000000"  bgcolor="#fafcba" align="center">Deficiente</td>
                        <td style="color:#000000"  bgcolor="#98cee0" align="center">Regular</td>
                        <td style="color:#000000"  bgcolor="#f9e3f2" align="center">Bueno</td>
                        <td style="color:#000000"  bgcolor="#98ba7a" align="center">Excelente</td>
                      </tr>
                      <tr>
                        <td align="center">0 - 49.99</td>
                        <td align="center">50 - 74.99</td>
                        <td align="center">75 - 89.99</td>
                        <td align="center">90 - 100</td>
                      </tr>
                    </table>
                  </td>
                    <td rowspan="2" valign="middle">
                        <table border="0" cellpadding="8">
                            <tr>
                                <td valign="middle">
                                    <img id="a7" class="apuntar" width="40" height="50" src="../img/flecha_l.png" /></td>
                                <td valign="middle">
                                    <img style="cursor: pointer;" class="indiceback" height="50" src="../img/reload.png" /></td>
                                <td valign="middle">
                                    <img id="s7" class="apuntar" width="40" height="50" src="../img/flecha_r.png" /></td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr>                  
                  <td style="background-color: rgba(0,0,0,0.1);" align="right">Descripción:&nbsp;</td>
                  <td style="padding-right: 5px;" class="ces">"Las relaciones de trabajo con superiores, compañeros y personal de la empresa son las adecuadas. 
                    Mantiene el control emocional ante situaciones de tensión."</td>                  
                </tr>                
              </table>

              <center>
              <table class="seleccion" style="margin-top:150px" border="0" cellspacing="20">
                <tr>
                  <td id="p7_r1" class="resp1"><div id="p7:r1:50" class="respuesta">Deficiente</div></td>
                  <td id="p7_r2" class="resp2"><div id="p7:r2:75" class="respuesta">Regular</div></td>
                  <td id="p7_r3" class="resp3"><div id="p7:r3:90" class="respuesta">Bueno</div></td>
                  <td id="p7_r4" class="resp4"><div id="p7:r4:100" class="respuesta">Excelente</div></td>
                </tr>                
              </table>
            </center>
              
              
            </div>
          </div>
          <div id="slide-8">
            <div class="contenido">
              

              <table style="background-color: rgba(0,0,0,0.1);border-radius:6px;" width="100%" cellspacing="0" border="0">
                <tr> 
                  <td style="background-color: rgba(0,0,0,0.5);border-top-left-radius: 5px;border-bottom-left-radius: 5px;padding:10px;" rowspan="2" valign="middle">8</td>                
                  <td style="background-color: rgba(0,0,0,0.1);" width="220" align="right">Aspecto a evaluar:&nbsp;</td>
                  <td class="pes">Cumplimiento de tareas en tiempo y forma</td>
                  <td rowspan="2" valign="middle">
                    <table class="leyenda" width="450" border="0">
                      <tr>
                        <td style="color:#000000"  bgcolor="#fafcba" align="center">Deficiente</td>
                        <td style="color:#000000"  bgcolor="#98cee0" align="center">Regular</td>
                        <td style="color:#000000"  bgcolor="#f9e3f2" align="center">Bueno</td>
                        <td style="color:#000000"  bgcolor="#98ba7a" align="center">Excelente</td>
                      </tr>
                      <tr>
                        <td align="center">0 - 49.99</td>
                        <td align="center">50 - 74.99</td>
                        <td align="center">75 - 89.99</td>
                        <td align="center">90 - 100</td>
                      </tr>
                    </table>
                  </td>
                    <td rowspan="2" valign="middle">
                        <table border="0" cellpadding="8">
                            <tr>
                                <td valign="middle">
                                    <img id="a8" class="apuntar" width="40" height="50" src="../img/flecha_l.png" /></td>
                                <td valign="middle">
                                    <img style="cursor: pointer;" class="indiceback" height="50" src="../img/reload.png" /></td>
                                <td valign="middle">
                                    <img id="s8" class="apuntar" width="40" height="50" src="../img/flecha_r.png" /></td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr>                  
                  <td style="background-color: rgba(0,0,0,0.1);" align="right">Descripción:&nbsp;</td>
                  <td style="padding-right: 5px;" class="ces">Establece una clara responsabilidad en el desempeño de su trabajo, entiende y utiliza los procesos necesarios para realizar sus funciones en tiempo y forma.</td>                  
                </tr>                
              </table>

              <center>
              <table class="seleccion" style="margin-top:150px" border="0" cellspacing="20">
                <tr>
                  <td id="p8_r1" class="resp1"><div id="p8:r1:50" class="respuesta">Deficiente</div></td>
                  <td id="p8_r2" class="resp2"><div id="p8:r2:75" class="respuesta">Regular</div></td>
                  <td id="p8_r3" class="resp3"><div id="p8:r3:90" class="respuesta">Bueno</div></td>
                  <td id="p8_r4" class="resp4"><div id="p8:r4:100" class="respuesta">Excelente</div></td>
                </tr>                
              </table>
            </center>
              
              
            </div>
          </div>
          <div id="slide-9">
            <div class="contenido">
              

              <table style="background-color: rgba(0,0,0,0.1);border-radius:6px;" width="100%" cellspacing="0" border="0">
                <tr> 
                  <td style="background-color: rgba(0,0,0,0.5);border-top-left-radius: 5px;border-bottom-left-radius: 5px;padding:10px;" rowspan="2" valign="middle">9</td>                
                  <td style="background-color: rgba(0,0,0,0.1);" width="220" align="right">Aspecto a evaluar:&nbsp;</td>
                  <td class="pes">Disponibilidad e iniciativa</td>
                  <td rowspan="2" valign="middle">
                    <table class="leyenda" width="450" border="0">
                      <tr>
                        <td style="color:#000000"  bgcolor="#fafcba" align="center">Deficiente</td>
                        <td style="color:#000000"  bgcolor="#98cee0" align="center">Regular</td>
                        <td style="color:#000000"  bgcolor="#f9e3f2" align="center">Bueno</td>
                        <td style="color:#000000"  bgcolor="#98ba7a" align="center">Excelente</td>
                      </tr>
                      <tr>
                        <td align="center">0 - 49.99</td>
                        <td align="center">50 - 74.99</td>
                        <td align="center">75 - 89.99</td>
                        <td align="center">90 - 100</td>
                      </tr>
                    </table>
                  </td>
                    <td rowspan="2" valign="middle">
                        <table border="0" cellpadding="8">
                            <tr>
                                <td valign="middle">
                                    <img id="a9" class="apuntar" width="40" height="50" src="../img/flecha_l.png" /></td>
                                <td valign="middle">
                                    <img style="cursor: pointer;" class="indiceback" height="50" src="../img/reload.png" /></td>
                                <td valign="middle">
                                    <img id="s9" class="apuntar" width="40" height="50" src="../img/flecha_r.png" /></td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr>                  
                  <td style="background-color: rgba(0,0,0,0.1);" align="right">Descripción:&nbsp;</td>
                  <td style="padding-right: 5px;" class="ces">Toma iniciativas para enfoctrar la maejor manera de hacer las cosas, va mas allá de lo que se le diga.</td>                  
                </tr>                
              </table>

              <center>
              <table class="seleccion" style="margin-top:150px" border="0" cellspacing="20">
                <tr>
                  <td id="p9_r1" class="resp1"><div id="p9:r1:50" class="respuesta">Deficiente</div></td>
                  <td id="p9_r2" class="resp2"><div id="p9:r2:75" class="respuesta">Regular</div></td>
                  <td id="p9_r3" class="resp3"><div id="p9:r3:90" class="respuesta">Bueno</div></td>
                  <td id="p9_r4" class="resp4"><div id="p9:r4:100" class="respuesta">Excelente</div></td>
                </tr>                
              </table>
            </center>
              
              
            </div>
          </div>
          <div id="slide-10">
            <div class="contenido">
              
              
              <table style="background-color: rgba(0,0,0,0.1);border-radius:6px;" width="100%" cellspacing="0" border="0">
                <tr> 
                  <td style="background-color: rgba(0,0,0,0.5);border-top-left-radius: 5px;border-bottom-left-radius: 5px;padding:10px;" rowspan="2" valign="middle">10</td>                
                  <td style="background-color: rgba(0,0,0,0.1);" width="220" align="right">Aspecto a evaluar:&nbsp;</td>
                  <td class="pes">Productividad</td>
                  <td rowspan="2" valign="middle">
                    <table class="leyenda" width="450" border="0">
                      <tr>
                        <td style="color:#000000"  bgcolor="#fafcba" align="center">Deficiente</td>
                        <td style="color:#000000"  bgcolor="#98cee0" align="center">Regular</td>
                        <td style="color:#000000"  bgcolor="#f9e3f2" align="center">Bueno</td>
                        <td style="color:#000000"  bgcolor="#98ba7a" align="center">Excelente</td>
                      </tr>
                      <tr>
                        <td align="center">0 - 49.99</td>
                        <td align="center">50 - 74.99</td>
                        <td align="center">75 - 89.99</td>
                        <td align="center">90 - 100</td>
                      </tr>
                    </table>
                  </td>
                    <td rowspan="2" valign="middle">
                        <table border="0" cellpadding="8">
                            <tr>
                                <td valign="middle">
                                    <img id="a10" class="apuntar" width="40" height="50" src="../img/flecha_l.png" /></td>
                                <td valign="middle">
                                    <img style="cursor: pointer;" class="indiceback" height="50" src="../img/reload.png" /></td>
                                <td valign="middle">
                                    <img id="s10" class="apuntar" width="40" height="50" src="../img/flecha_r.png" /></td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr>                  
                  <td style="background-color: rgba(0,0,0,0.1);" align="right">Descripción:&nbsp;</td>
                  <td style="padding-right: 5px;" class="ces">Invierte  esfuerzo , tiempo, concentración y otros recursos  para cumplir con sus objetivos.</td>                  
                </tr>                
              </table>

              <center>
              <table class="seleccion" style="margin-top:150px" border="0" cellspacing="20">
                <tr>
                  <td id="p10_r1" class="resp1"><div id="p10:r1:50" class="respuesta">Deficiente</div></td>
                  <td id="p10_r2" class="resp2"><div id="p10:r2:75" class="respuesta">Regular</div></td>
                  <td id="p10_r3" class="resp3"><div id="p10:r3:90" class="respuesta">Bueno</div></td>
                  <td id="p10_r4" class="resp4"><div id="p10:r4:100" class="respuesta">Excelente</div></td>
                </tr>                
              </table>
            </center>
              
              
            </div>
          </div>
          <div id="slide-11">
            <div class="contenido">
              

              <table style="background-color: rgba(0,0,0,0.1);border-radius:6px;" width="100%" cellspacing="0" border="0">
                <tr> 
                  <td style="background-color: rgba(0,0,0,0.5);border-top-left-radius: 5px;border-bottom-left-radius: 5px;padding:10px;" rowspan="2" valign="middle">11</td>                
                  <td style="background-color: rgba(0,0,0,0.1);" width="220" align="right">Aspecto a evaluar:&nbsp;</td>
                  <td class="pes">Comunicación</td>
                  <td rowspan="2" valign="middle">
                    <table class="leyenda" width="450" border="0">
                      <tr>
                        <td style="color:#000000"  bgcolor="#fafcba" align="center">Deficiente</td>
                        <td style="color:#000000"  bgcolor="#98cee0" align="center">Regular</td>
                        <td style="color:#000000"  bgcolor="#f9e3f2" align="center">Bueno</td>
                        <td style="color:#000000"  bgcolor="#98ba7a" align="center">Excelente</td>
                      </tr>
                      <tr>
                        <td align="center">0 - 49.99</td>
                        <td align="center">50 - 74.99</td>
                        <td align="center">75 - 89.99</td>
                        <td align="center">90 - 100</td>
                      </tr>
                    </table>
                  </td>
                    <td rowspan="2" valign="middle">
                        <table border="0" cellpadding="8">
                            <tr>
                                <td valign="middle">
                                    <img id="a11" class="apuntar" width="40" height="50" src="../img/flecha_l.png" /></td>
                                <td valign="middle">
                                    <img style="cursor: pointer;" class="indiceback" height="50" src="../img/reload.png" /></td>
                                <td valign="middle">
                                    <img id="s11" class="apuntar" width="40" height="50" src="../img/flecha_r.png" /></td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr>                  
                  <td style="background-color: rgba(0,0,0,0.1);" align="right">Descripción:&nbsp;</td>
                  <td style="padding-right: 5px;" class="ces">Transmite información, ya sea oral o escrita a diferentes niveles de la empresa, de manera clara y abierta.</td>                  
                </tr>                
              </table>

              <center>
              <table class="seleccion" style="margin-top:150px" border="0" cellspacing="20">
                <tr>
                  <td id="p11_r1" class="resp1"><div id="p11:r1:50" class="respuesta">Deficiente</div></td>
                  <td id="p11_r2" class="resp2"><div id="p11:r2:75" class="respuesta">Regular</div></td>
                  <td id="p11_r3" class="resp3"><div id="p11:r3:90" class="respuesta">Bueno</div></td>
                  <td id="p11_r4" class="resp4"><div id="p11:r4:100" class="respuesta">Excelente</div></td>
                </tr>                
              </table>
            </center>
              
              
            </div>
          </div>
          <div id="slide-12">
            <div class="contenido">

                <center>
                <h2>Compromisos:</h2>
                <asp:TextBox ID="tcompromisos" runat="server" MaxLength="500" Rows="10" TextMode="MultiLine"></asp:TextBox>
                <br /><br /><br /><img id="benviar" src="../img/enviar.png" style="cursor:pointer;"  alt="" border="0" />
                </center>
              
            </div>
          </div>
          
        </div>
      </div>



    </form>
</body>
</html>
