<%@ Import Namespace="System.Data.Common" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SQLClient" %>
<%@ Page Language="VB" Debug="true" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<script runat="server">
    Sub Page_Load(ByVal Sender As Object, ByVal E As EventArgs)
        Dim IDc As Integer = Request.QueryString("IDc")
        Dim IDord As Long = Request.QueryString("IDord")
        If ("" & Session("IDAz")) = "" Then
            Response.Redirect("redirect.aspx?target=top&link=menusag.aspx")
        End If
        Dim IDAz As Long = Session("IDAz")
        Dim IDmagaAdd As Long = Request.QueryString("IDmagaAdd")
        If IDmagaAdd > 0 Then

            Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim sqlcomm As New SqlCommand
                sqlcomm.Connection = sqlconnection
                sqlcomm.CommandText = ("UPDATE Merce SET Merce.IDOrdine = 0,Merce.IDCliente= 0,Merce.Posizione= 0 WHERE (((Merce.IDmagazzino)=" & IDmagaAdd & "));")
                sqlconnection.Open()
                sqlcomm.ExecuteNonQuery()
                sqlconnection.Close()
                sqlconnection.Dispose()
            End Using

        End If
        If IDord > 0 Then
            Dim queryString As String
           
            queryString = "SELECT Elementi.ARTcodice, Merce.IDmagazzino, Merce.Codice, Merce.ELEMENTO, Marca.Marca, Merce.Importo FROM Marca RIGHT OUTER JOIN Elementi ON Marca.IDMarca = Elementi.IDMarca RIGHT OUTER JOIN Merce ON Elementi.IDELEMENTO = Merce.IDElemento WHERE (Merce.IDOrdine = " & IDord & ")"
       
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                catlist.DataSource = reader
                catlist.DataBind()
            End Using
        End If

       
    End Sub
</script>
<link href="style/sito.css" rel="stylesheet" type="text/css" />
<script src="Scripts/jquery-1.9.1.js" type="text/javascript"></script>

<script type="text/javascript">
    IDmagaAdd = 0;
    totcosto = 0;
</script>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>

</head>

<body style="background-color: #FFFFFF">
    <form id="form1" runat="server">
    <div style="position: absolute; width: 437px; height: 160px;">
    <table cellpadding="3" cellspacing="0" border="1" width="100%" style="border-style:solid; border-width:1px; border-color:black">
    <asp:Repeater ID="catlist" runat="server">
    <HeaderTemplate>
       <tr style="font-size: small; background-color: #C0C0C0;">
            <td width="10" >Codice</td>
            <td width="60" >Articolo</td>
            <td >Elemento</td>
            <td width="60" >Costo</td>
           
        </tr>
    </HeaderTemplate>
    <ItemTemplate>
       <tr class="gridaav" style="font-size: small; cursor: pointer; " onclick="$('#TCartiblok').css('display','block');IDmagaAdd=<%# DataBinder.Eval(Container.DataItem, "IDmagazzino")%>; $('#TTtext').html('Rientra Art:<%# DataBinder.Eval(Container.DataItem, "ARTcodice")%>')">
            <td width="10" ><%# DataBinder.Eval(Container.DataItem, "Codice")%></td>
            <td width="60" ><%# DataBinder.Eval(Container.DataItem, "ARTcodice")%></td>
            <td ><%# DataBinder.Eval(Container.DataItem, "ELEMENTO")%></td>
            <td width="60" style="text-align: right"><%# DataBinder.Eval(Container.DataItem, "Importo")%></td>
        </tr>
    <script type="text/javascript">totcosto = totcosto + <%# Trim(Replace(DataBinder.Eval(Container.DataItem, "Importo"), ",", ".")).ToString %></script>
    </ItemTemplate>
        

    </asp:Repeater>
    </table>
    
    
    </div>
    <div id="TCartiblok" style="display:none; background:#ffffff; opacity: 0.5; filter: alpha(opacity = 50); position: absolute; width: 470px; height: 400px;">
    <div style="border: 1px solid #000000; position: absolute; top:50px; left:20px; width:250px; height:45px; background-color: #FFFFFF;">
        <div id="TTtext" style="position: absolute; top:0px; left:5px; "></div>
        <div class="TTconfsino" style="top:20px; left:20px;background-color: #66FF33;" onclick="location.href='venditeFRarti.aspx?IDc=<% =Request.QueryString("IDc")%>&IDord=<% =Request.QueryString("IDord")%>&IDmagaAdd=' + IDmagaAdd;" >SI</div>
        <div class="TTconfsino" style="top:20px; right:20px;background-color: #FF3300;" onclick="$('#TCartiblok').css('display','none'); ">NO</div>
    </div>
    </div>
    <script type="text/javascript"> $('#Divtotmerce', window.parent.document).html(totcosto.toFixed(2)); 
</script>
    
    </form>
</body>
</html>
