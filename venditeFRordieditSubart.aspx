<%@ Import Namespace="System.Data.Common" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SQLClient" %>
<%@ Page Language="VB" Debug="true" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<script runat="server">
    Sub Page_Load(ByVal Sender As Object, ByVal E As EventArgs)
        Dim IDc As Long = Request.QueryString("IDc")
        Dim IDord As Long = Request.QueryString("IDord")
        Dim elesrc As String = Request.QueryString("elesrc")
        Dim codsrc As String = Request.QueryString("codsrc")
        Dim nocodsrc As String = Request.QueryString("nocodsrc")
        
        If ("" & Session("IDAz")) = "" Then
            Response.Redirect("redirect.aspx?target=top&link=menusag.aspx")
        End If
        Dim IDAz As Long = Session("IDAz")
        Dim IDmagaAdd As Long = Request.QueryString("IDmagaAdd")
        If IDmagaAdd > 0 Then
            'LBxx.Text = IDmagaAdd
            If Not nocodsrc = "on" Then
                Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                    Dim sqlcomm As New SqlCommand
                    sqlcomm.Connection = sqlconnection
                    sqlcomm.CommandText = ("UPDATE Merce SET Merce.IDOrdine = @MyData1,Merce.IDCliente= @MyData2,Merce.Posizione= 1 WHERE (((Merce.IDmagazzino)=" & IDmagaAdd & "));")
                    sqlcomm.Parameters.AddWithValue("@MyData1", CLng(IDord))
                    sqlcomm.Parameters.AddWithValue("@MyData2", CLng(IDc))
                    sqlconnection.Open()
                    sqlcomm.ExecuteNonQuery()
                    sqlconnection.Close()
                    sqlconnection.Dispose()
                    'Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("vendite.aspx?IDc=" & IDc & "&retIDord=" & IDord), "&", "~"), "?", "|"))
                End Using
            Else
                Dim addqta As Integer = Request.QueryString("addqta")
                Dim t As Integer = 1
                
                Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                    Dim sqlcomm As New SqlCommand
                    Dim IDmagasng As Long
                    Dim reader As SqlDataReader
                    sqlcomm.Connection = sqlconnection
                    Do While (t < addqta + 1)
                        sqlcomm.CommandText = ("SELECT MIN(IDmagazzino) AS IDmagazzino FROM Merce WHERE (Merce.IDAz = " & IDAz & ") AND (Posizione = 0) OR (Posizione IS NULL) GROUP BY IDElemento HAVING (IDElemento = " & IDmagaAdd & ")")
                        sqlconnection.Open()
                        reader = sqlcomm.ExecuteReader()
                        reader.Read()
                        IDmagasng = reader("IDmagazzino")
                        reader.Close()
                        sqlconnection.Close()
                        sqlcomm.CommandText = ("UPDATE Merce SET Merce.IDOrdine = " & CLng(IDord) & ",Merce.IDCliente= " & CLng(IDc) & ",Merce.Posizione= 1 WHERE (((Merce.IDmagazzino)=" & IDmagasng & "));")
                        'sqlcomm.Parameters.AddWithValue("@MyData1", CLng(IDord))
                        'sqlcomm.Parameters.AddWithValue("@MyData2", CLng(IDc))
                        sqlconnection.Open()
                        sqlcomm.ExecuteNonQuery()
                        sqlconnection.Close()
                        t = t + 1
                    Loop
                    sqlconnection.Dispose()
                End Using
                
                'LBxx.Text = addqta
            End If

        End If
        Dim queryString As String
        If Not nocodsrc = "on" Then
            If Not (elesrc & codsrc) = "" Then
                If codsrc = "" Or Not IsNumeric(codsrc) Then
                  
                    queryString = "SELECT Elementi.ARTcodice, Merce.IDmagazzino, Merce.Codice, Merce.ELEMENTO, Marca.Marca, Merce.Importo FROM Marca RIGHT OUTER JOIN Elementi ON Marca.IDMarca = Elementi.IDMarca RIGHT OUTER JOIN Merce ON Elementi.IDELEMENTO = Merce.IDElemento WHERE (Merce.IDOrdine = 0 OR Merce.IDOrdine IS NULL) AND (Elementi.NoCod = 0 OR Elementi.NoCod IS NULL) AND (Merce.IDAz = " & IDaz & ") AND (Merce.ELEMENTO LIKE '%" & elesrc & "%') OR (Merce.IDOrdine = 0 OR Merce.IDOrdine IS NULL) AND (Elementi.NoCod = 0 OR Elementi.NoCod IS NULL) AND (Merce.IDAz = " & IDaz & ") AND (Elementi.ARTcodice LIKE '%" & elesrc & "%')"
                    'LBxx.Text = queryString
                Else
                    queryString = "SELECT Elementi.ARTcodice, Merce.IDmagazzino, Merce.Codice, Merce.ELEMENTO, Marca.Marca, Merce.Importo FROM Marca RIGHT OUTER JOIN Elementi ON Marca.IDMarca = Elementi.IDMarca RIGHT OUTER JOIN Merce ON Elementi.IDELEMENTO = Merce.IDElemento WHERE (Merce.IDOrdine = 0 OR Merce.IDOrdine IS NULL) AND (Elementi.NoCod = 0 OR Elementi.NoCod IS NULL) AND (Merce.IDAz = " & IDaz & ") AND (Merce.Codice = " & codsrc & ")"
                    
                End If
                Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                    Dim command As New SqlCommand(queryString, connection)
                    connection.Open()
                    Dim reader As SqlDataReader = command.ExecuteReader()
                    catlist.DataSource = reader
                    catlist.DataBind()
                End Using
            End If
        Else
            queryString = "SELECT Merce.TIPO, Merce.ELEMENTO, Marca.Marca, COUNT(Merce.IDmagazzino) AS qta, Elementi.ARTcodice, 0 as Codice,AVG(Merce.Importo) AS importo, Elementi.IDELEMENTO as IDmagazzino FROM Marca RIGHT OUTER JOIN Elementi ON Marca.IDMarca = Elementi.IDMarca RIGHT OUTER JOIN Merce ON Elementi.IDELEMENTO = Merce.IDElemento WHERE ((Merce.IDOrdine = 0) OR (Merce.IDOrdine IS NULL)) AND (Elementi.NoCod = 1) AND (Merce.IDAz = " & IDaz & ") GROUP BY Merce.TIPO, Merce.ELEMENTO, Marca.Marca, Elementi.ARTcodice, Elementi.IDELEMENTO HAVING (Merce.ELEMENTO LIKE '%" & elesrc & "%')"
            'LBxx.Text = queryString
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                catlistnocod.DataSource = reader
                catlistnocod.DataBind()
            End Using
        End If
    End Sub
</script>
<link href="style/sito.css" rel="stylesheet" type="text/css" />
<script src="Scripts/jquery-1.9.1.js" type="text/javascript"></script>

<script type="text/javascript">
    $(function () {
        IDmagaAdd = getUrlVar("IDmagaAdd");
        if (IDmagaAdd > 0) {
            //alert(IDmagaAdd);
            top.FRarti.location.href = 'venditeFRarti.aspx?IDc=' + getUrlVar("IDc") + '&IDord=' + getUrlVar("IDord");
        };

    });

    function getUrlVar( param_name ) {   
        param_name = param_name.replace(/[\[]/,"\\\[").replace(/[\]]/,"\\\]");   
        var regex = new RegExp( "[\\?&]"+param_name+"=([^&#]*)" );   
        var rMatch = regex.exec( window.location.href );   
        if( rMatch == null ) {   
            return "";   
        } else {   
            return rMatch[1];   
        };
    };
</script>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body style="background-color: #FFFFFF;">
    <form id="form1" method="POST" runat="server">
    <%If Not Request.QueryString("nocodsrc") = "on" Then%>
    <div id="TBsicod">
    <table cellpadding="3" cellspacing="0" border="1" width="100%" style="border-style:solid; border-width:1px; border-color:black">
    <asp:Repeater ID="catlist" runat="server">
    <HeaderTemplate>
       <tr style="font-size: small; background-color: #C0C0C0;">
            <td width="10" >Codice</td>
            <td width="60" >Articolo</td>
            <td >Elemento</td>
            <td width="60" >costo</td>
        </tr>
    </HeaderTemplate>
    <ItemTemplate>
       <tr class="gridaav" style="font-size: small; cursor: pointer; " onclick="location.href='venditeFRordieditSubart.aspx?IDc=<% =Request.QueryString("IDc")%>&IDord=<% =Request.QueryString("IDord")%>&elesrc=<% =Request.QueryString("elesrc")%>&codsrc=<% =Request.QueryString("codsrc")%>&nocodsrc=<% =Request.QueryString("nocodsrc")%>&IDmagaAdd=<%# DataBinder.Eval(Container.DataItem, "IDmagazzino")%>'">
            <td width="10" ><%# DataBinder.Eval(Container.DataItem, "Codice")%></td>
            <td width="60" ><%# DataBinder.Eval(Container.DataItem, "ARTcodice")%></td>
            <td ><%# DataBinder.Eval(Container.DataItem, "ELEMENTO")%></td>
            <td width="60" style="text-align: right"><%# DataBinder.Eval(Container.DataItem, "Importo")%></td>
        </tr>
  
    </ItemTemplate>
        

    </asp:Repeater>
    </table>
    
    
    </div>
    <%Else%>
    <div id="TBnocod">
    <table cellpadding="3" cellspacing="0" border="1" width="100%" style="border-style:solid; border-width:1px; border-color:black">
    <asp:Repeater ID="catlistnocod" runat="server">
    <HeaderTemplate>
       <tr style="font-size: small; background-color: #C0C0C0;">
            <td width="10" >Q.tà</td>
            <td width="10" >Add</td>
            <td width="60" >Articolo</td>
            <td >Elemento</td>
            <td width="60" >costo</td>
        </tr>
    </HeaderTemplate>
    <ItemTemplate>
       <tr class="gridaav" style="font-size: small; cursor: pointer; " >
            <td width="10" ><%# DataBinder.Eval(Container.DataItem, "qta")%></td>
            <td width="10" nowrap="nowrap"><input id="IP<%# DataBinder.Eval(Container.DataItem, "IDmagazzino")%>" onblur="if ($(this).val()><%# DataBinder.Eval(Container.DataItem, "qta")%>){$(this).val(<%# DataBinder.Eval(Container.DataItem, "qta")%>)};" type="text" maxlength="3" style="font-size: x-small; width: 10px;" value="0" >
            <input id="Button1" type="button" value="Add" onclick="location.href='venditeFRordieditSubart.aspx?IDc=<% =Request.QueryString("IDc")%>&IDord=<% =Request.QueryString("IDord")%>&elesrc=<% =Request.QueryString("elesrc")%>&codsrc=<% =Request.QueryString("codsrc")%>&nocodsrc=<% =Request.QueryString("nocodsrc")%>&addqta=' + $('#IP<%# DataBinder.Eval(Container.DataItem, "IDmagazzino")%>').val() + '&IDmagaAdd=<%# DataBinder.Eval(Container.DataItem, "IDmagazzino")%>'" style="cursor: pointer; font-size: 10px; font-family: Arial; width: 40; height: 15" /></td>
           
            <td width="60" ><%# DataBinder.Eval(Container.DataItem, "ARTcodice")%></td>
            <td ><%# DataBinder.Eval(Container.DataItem, "ELEMENTO")%></td>
            <td width="60" style="text-align: right"><%# String.Format("{0:N}", DataBinder.Eval(Container.DataItem, "Importo"))%></td>
        </tr>
  
    </ItemTemplate>
        

    </asp:Repeater>
    </table>
    
    <asp:Label id="LBxx" Text='' Runat="server"/>
    </div>
    <%End If%>
    </form>
    </body>
</html>
