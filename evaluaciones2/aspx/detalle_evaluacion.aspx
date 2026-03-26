<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="detalle_evaluacion.aspx.cs" Inherits="evaluaciones2.aspx.detalle_evaluacion" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <style>

        html{
            font-size:20px;
        }
        
        body::-webkit-scrollbar {
            width: 10px;
        }

        body::-webkit-scrollbar-thumb {
            background-color: rgba(0,119,255,0.7);
            border-radius: 5px;
        }

        body::-webkit-scrollbar-thumb:hover {
            background-color: rgba(0,0,0,0.3);
        }

    </style>
    <title></title>
    <script type="text/javascript" src="../js/jquery.min.js"></script>
    <script type="text/javascript">

        var x;
        x = $(document);
        x.ready(def_eventos);

        function def_eventos() {
            
            
            
        }




    </script>
</head>
<body>
    <form id="form1" runat="server">
        
            <center><asp:Panel ID="pan1" runat="server"></asp:Panel></center>
        
    </form>
</body>
</html>
