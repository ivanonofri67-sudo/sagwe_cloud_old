<%@ Import Namespace="System.Data.Common" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SQLClient" %>
<%@ Page Language="VB" Debug="true" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<script runat="server">
    Sub Page_Load(ByVal Sender As Object, ByVal E As EventArgs)
        Dim IDD As Integer = CLng("0" & Request.QueryString("IDD"))
        Dim IDFat As Integer = CLng("0" & Request.QueryString("IDFat"))
        Dim act As String = Request.QueryString("act")
        If ("" & Session("IDAz")) = "" Then
            Response.Redirect("redirect.aspx?target=top&link=menusag.aspx")
        End If
        Dim IDAz As Long = Session("IDAz")
        Dim queryString As String = ""
        HiretIDriga.Value = "&retCBnewTipo=" & Request.QueryString("retCBnewTipo") & "&retCBnewMarca=" & Request.QueryString("retCBnewMarca")
        If IsPostBack Then
            Dim Hiidriga As Long = CLng("0" & Request.Form("Hiidriga"))
            Dim Hiriga As String = Trim(Request.Form("Hiriga").ToString)
            If Len(Hiriga) > 0 Then
                If Hiidriga > 0 Then
                    If act = "tipo" Then
                        queryString = "UPDATE Tipo SET Tipo.TIPO = @MyData1 WHERE (IDTIPO =" & Hiidriga & ");"
                    End If
                    If act = "marca" Then
                        queryString = "UPDATE Marca SET Marca.Marca = @MyData1 WHERE (IDMarca =" & Hiidriga & ");"
                    End If
                Else
                    If act = "tipo" Then
                        queryString = "INSERT INTO Tipo ( Marca, IDAz ) VALUES( @MyData1," & IDAz & ")"
                    End If
                    If act = "marca" Then
                        queryString = "INSERT INTO Marca ( Marca, IDAz ) VALUES( @MyData1," & IDAz & ")"
                    End If
                End If
                Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                    Dim sqlcomm As New SqlCommand
                    sqlcomm.Connection = sqlconnection
                    sqlcomm.CommandText = (queryString)
                    sqlcomm.Parameters.AddWithValue("@MyData1", Hiriga)
                    sqlconnection.Open()
                    sqlcomm.ExecuteNonQuery()
                    sqlconnection.Close()
                    sqlconnection.Dispose()
                End Using
                If Hiidriga = 0 Then
                    Dim Mmax As Long
                    If act = "tipo" Then
                        queryString = "SELECT MAX(IDTIPO) AS Mmax FROM Tipo"
                    End If
                    If act = "marca" Then
                        queryString = "SELECT MAX(IDMarca) AS Mmax FROM Marca"
                    End If
                    Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim command As New SqlCommand(queryString, connection)
                        connection.Open()
                        Dim reader As SqlDataReader = command.ExecuteReader()
                        Try
                            While reader.Read()
                                Mmax = CLng("0" & reader("Mmax"))
                            End While
                        Finally
                            reader.Close()
                        End Try
                    End Using
                    Hiidriga = Mmax
                End If
                If act = "tipo" Then
                    HiretIDriga.Value = "&retCBnewTipo=" & Hiidriga & "&retCBnewMarca=" & Request.QueryString("retCBnewMarca")
                End If
                If act = "marca" Then
                    HiretIDriga.Value = "&retCBnewTipo=" & Request.QueryString("retCBnewTipo") & "&retCBnewMarca=" & Hiidriga
                End If
                
            
            End If
        End If
        If act = "tipo" Then
            queryString = "SELECT IDTIPO as idriga, TIPO as campo FROM Tipo WHERE (IDAz = " & IDAz & ");"
        End If
        If act = "marca" Then
            queryString = "SELECT IDMarca as idriga, Marca as campo FROM Marca WHERE (IDAz = " & IDAz & ");"
        End If
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            catlist.DataSource = reader
            catlist.DataBind()
        End Using
    End Sub
    Sub it_catlis(Sender As Object, e As RepeaterItemEventArgs)
        

        If (e.Item.ItemType = ListItemType.Item) Or (e.Item.ItemType = ListItemType.AlternatingItem) Then
            CType(e.Item.FindControl("riga"), TextBox).Text = DataBinder.Eval(e.Item.DataItem, "campo").ToString
            'CType(e.Item.FindControl("idriga"), Label).Text = DataBinder.Eval(e.Item.DataItem, "idriga")
            

        End If
    End Sub
</script>
<link href="style/sito.css" rel="stylesheet" type="text/css" />
<link href="style/south-street/jquery-ui-1.10.2.custom.css" rel="stylesheet">
<script src="Scripts/jquery-1.9.1.js" type="text/javascript"></script>
<script src="Scripts/jquery-ui-1.10.3.custom.js" type="text/javascript"></script>
<script src="Scripts/jquery.ui.datepicker-it.js" type="text/javascript"></script>

<script type="text/javascript">



</script>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div id="listarti" style="position: absolute; width: 170px; height: 205px; overflow: auto;">
    <table cellpadding="3" cellspacing="0" border="1" width="100%" style="border-style:solid; border-width:1px; border-color:black">
    <asp:Repeater ID="catlist" runat="server" OnItemDataBound="it_catlis">
    <HeaderTemplate>
        
        <tr style="font-size: small; background-color: #C0C0C0;">
            <td ><%= IIf(Request.QueryString("act") = "tipo", "Genere", "") & IIf(Request.QueryString("act") = "marca", "Marche", "")%></td>
        </tr>
    </HeaderTemplate>
        
    <ItemTemplate>
        <tr>
            <td ><asp:TextBox ID="riga" runat="server" Text="" onchange="$('#Hiriga').val(this.value)"  style="width: 100px" MaxLength="50"></asp:TextBox><input id="BTidriga" type="button" onclick="$('#Hiidriga').val(<%# DataBinder.Eval(Container.DataItem, "idriga") %>); submit()" style="width: 25px; height: 20px; vertical-align: middle;" title="Save" /></td>
        </tr>
    </ItemTemplate>

    </asp:Repeater>
        <tr>
            <td ><input id="Text1" type="text"  onchange="$('#Hiriga').val(this.value)" maxlength="50" style="width: 100px" /><input id="BTidriganew" type="button" onclick="$('#Hiidriga').val(0); submit()" style="width: 25px; height: 20px; vertical-align: middle;" title="Nuovo" value="+"/></td>
        </tr>
    <asp:HiddenField ID="Hiidriga" runat="server" />
    <asp:HiddenField ID="Hiriga" runat="server" />
    </table>
    <asp:HiddenField ID="HiretIDriga" runat="server" />
    </div>
    <div style="position: absolute; top:206px;">
        <div class="tastocartella" style="width: 80px; height: 16px; display:block;" id="TCartchiu" onclick="parent.FRinsart.location.href='forniFR2insarti.aspx?IDD=<%= Request.QueryString("IDD") %>&IDFat=<%= Request.QueryString("IDFat") %>&act=newins&actret=ret&retTXnewelemento=<%= Request.QueryString("retTXnewelemento") %>&retTXnewartcod=<%= Request.QueryString("retTXnewartcod") %>&retCHnewnocod=<%= Request.QueryString("retCHnewnocod") %>'+ $('#HiretIDriga').val(); $('#divSubedit', window.parent.document).css('display','none'); $('#divFReditblock', window.parent.document).css('display','none');">chiudi art.</div>
    </div>
    </form>
</body>
</html>
