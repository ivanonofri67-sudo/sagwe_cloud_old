<%@ Import Namespace="System.Data.Common" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SQLClient" %>
<%@ Page Language="VB" Debug="true" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<script runat="server">
    Sub Page_Load(ByVal Sender As Object, ByVal E As EventArgs)
        Dim IDB As Integer = Request.QueryString("IDB")
        Dim IDBan As Long = Request.QueryString("IDBan")
        Dim frope As Integer = Request.QueryString("frope")
        If ("" & Session("IDAz")) = "" Then
            Response.Redirect("redirect.aspx?target=top&link=menusag.aspx")
        End If
        Dim IDAz As Long = Session("IDAz")
        Dim FRTipo As Integer = CInt(Request.QueryString("FRTipo"))
        Dim piu As Long = CLng("0" & Request.QueryString("piu"))
        Dim queryString As String
        If FRTipo = 0 Then
            If piu > 0 Then
                Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                    Dim sqlcomm As New SqlCommand
                    sqlcomm.Connection = sqlconnection
                    sqlcomm.CommandText = ("UPDATE DaAv SET DaAv.IDCesBan = @MyData1 WHERE (((DaAv.IDDaAv)=" & piu & "));")
                    sqlcomm.Parameters.AddWithValue("@MyData1", IDBan)
                    sqlconnection.Open()
                    sqlcomm.ExecuteNonQuery()
                    sqlconnection.Close()
                    sqlconnection.Dispose()
                End Using
            End If
            If frope = 7 Then
                queryString = "SELECT DaAv.IDDaAv, Anagrafico.Cognome ,Anagrafico.Nome,Anagrafico.Rivendi, DaAv.Data, DaAv.operazione, DaAv.numero, DaAv.Descrizione, DaAv.Avere AS Importo, ISNULL(DaAv.[Data Scadenza],'') AS [Data Scadenza], DaAv.[Banca Appoggio], DaAv.Firmatario, DaAv.Ced "
                queryString = queryString & "FROM DaAv INNER JOIN Anagrafico ON DaAv.IDCliente = Anagrafico.IDClienti "
                queryString = queryString & "WHERE (((DaAv.Ced) Is Null Or (DaAv.Ced)='') AND ((DaAv.IDCesBan) Is Null Or (DaAv.IDCesBan)=0) AND ((DaAv.Operazione) =7) AND ((DaAv.IDCesDit) Is Null Or (DaAv.IDCesDit)=0) and (DaAv.IDAz=" & IDAz & ")) "
                queryString = queryString & "ORDER BY DaAv.[Data],Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.Rivendi;"
            ElseIf frope = 12 Or frope = 18 Then
                queryString = "SELECT DaAv.IDDaAv, Anagrafico.Cognome ,Anagrafico.Nome,Anagrafico.Rivendi, DaAv.Data, DaAv.operazione, DaAv.numero, DaAv.Descrizione, DaAv.Avere AS Importo, ISNULL(DaAv.[Data Scadenza],'') AS [Data Scadenza], DaAv.[Banca Appoggio], DaAv.Firmatario, DaAv.Ced "
                queryString = queryString & "FROM DaAv INNER JOIN Anagrafico ON DaAv.IDCliente = Anagrafico.IDClienti "
                queryString = queryString & "WHERE (((DaAv.Ced) Is Null Or (DaAv.Ced)='') AND ((DaAv.IDCesBan) Is Null Or (DaAv.IDCesBan)=0) AND ((DaAv.Operazione) =" & frope & ") AND ((DaAv.IDCesDit) Is Null Or (DaAv.IDCesDit)=0) and (DaAv.IDAz=" & IDAz & ")) "
                queryString = queryString & "ORDER BY DaAv.[Data],Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.Rivendi;"
            Else
                queryString = "SELECT DaAv.IDDaAv, Anagrafico.Cognome ,Anagrafico.Nome,Anagrafico.Rivendi, DaAv.Data, DaAv.operazione, DaAv.numero, DaAv.Descrizione, DaAv.Avere AS Importo, ISNULL(DaAv.[Data Scadenza],'') AS [Data Scadenza], DaAv.[Banca Appoggio], DaAv.Firmatario, DaAv.Ced "
                queryString = queryString & "FROM DaAv INNER JOIN Anagrafico ON DaAv.IDCliente = Anagrafico.IDClienti "
                queryString = queryString & "WHERE (((DaAv.Ced) Is Null Or (DaAv.Ced)='') AND ((DaAv.IDCesBan) Is Null Or (DaAv.IDCesBan)=0) AND ((DaAv.Operazione) Between 3 And 6) AND ((DaAv.IDCesDit) Is Null Or (DaAv.IDCesDit)=0) and (DaAv.IDAz=" & IDAz & ")) "
                queryString = queryString & "ORDER BY DaAv.[Data Scadenza],Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.Rivendi ;"
	
            End If
            CType(FindControl("Lbtitolo"), Label).Text = "Effetti disponibili in portafolio"
        Else
            If piu > 0 Then
                Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                    Dim sqlcomm As New SqlCommand
                    sqlcomm.Connection = sqlconnection
                    sqlcomm.CommandText = ("UPDATE DaAv SET DaAv.IDCesBan = 0 WHERE (((DaAv.IDDaAv)=" & piu & "));")
                    sqlconnection.Open()
                    sqlcomm.ExecuteNonQuery()
                    sqlconnection.Close()
                    sqlconnection.Dispose()
                End Using
            End If
            If frope = 7 Then
                queryString = "SELECT DaAv.IDDaAv, Anagrafico.Cognome ,Anagrafico.Nome,Anagrafico.Rivendi, DaAv.Data, DaAv.operazione, DaAv.numero, DaAv.Descrizione, DaAv.Avere AS Importo, ISNULL(DaAv.[Data Scadenza],'') AS [Data Scadenza], DaAv.[Banca Appoggio], DaAv.Firmatario, DaAv.IDCesBan "
                queryString = queryString & "FROM DaAv INNER JOIN Anagrafico ON DaAv.IDCliente = Anagrafico.IDClienti "
                queryString = queryString & "WHERE (((DaAv.IDCesBan)=" & IDBan & ") AND ((DaAv.IDCesDit)=0 Or (DaAv.IDCesDit) Is Null) AND ((DaAv.Operazione) =7) AND ((DaAv.Ced) Is Null Or (DaAv.Ced)='') and (DaAv.IDAz=" & IDAz & ")) "
                queryString = queryString & "ORDER BY DaAv.[Data],Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.Rivendi;"
	
            ElseIf frope = 12 Or frope = 18 Then
                queryString = "SELECT DaAv.IDDaAv, Anagrafico.Cognome ,Anagrafico.Nome,Anagrafico.Rivendi, DaAv.Data, DaAv.operazione, DaAv.numero, DaAv.Descrizione, DaAv.Avere AS Importo, ISNULL(DaAv.[Data Scadenza],'') AS [Data Scadenza], DaAv.[Banca Appoggio], DaAv.Firmatario, DaAv.IDCesBan "
                queryString = queryString & "FROM DaAv INNER JOIN Anagrafico ON DaAv.IDCliente = Anagrafico.IDClienti "
                queryString = queryString & "WHERE (((DaAv.IDCesBan)=" & IDBan & ") AND ((DaAv.IDCesDit)=0 Or (DaAv.IDCesDit) Is Null) AND ((DaAv.Operazione) =" & frope & ") AND ((DaAv.Ced) Is Null Or (DaAv.Ced)='') and (DaAv.IDAz=" & IDAz & ")) "
                queryString = queryString & "ORDER BY DaAv.[Data],Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.Rivendi;"
            Else
                queryString = "SELECT DaAv.IDDaAv, Anagrafico.Cognome ,Anagrafico.Nome,Anagrafico.Rivendi, DaAv.Data, DaAv.operazione, DaAv.numero, DaAv.Descrizione, DaAv.Avere AS Importo, ISNULL(DaAv.[Data Scadenza],'') AS [Data Scadenza], DaAv.[Banca Appoggio], DaAv.Firmatario, DaAv.IDCesBan "
                queryString = queryString & "FROM DaAv INNER JOIN Anagrafico ON DaAv.IDCliente = Anagrafico.IDClienti "
                queryString = queryString & "WHERE (((DaAv.IDCesBan)=" & IDBan & ") AND ((DaAv.IDCesDit)=0 Or (DaAv.IDCesDit) Is Null) AND ((DaAv.Operazione) Between 3 And 6) AND ((DaAv.Ced) Is Null Or (DaAv.Ced)='') and (DaAv.IDAz=" & IDAz & ")) "
                queryString = queryString & "ORDER BY DaAv.[Data Scadenza],Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.Rivendi ;"
            End If
            CType(FindControl("Lbtitolo"), Label).Text = "Effetti allegati all'operazione"
            
        End If
        
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                catlist.DataSource = reader
                catlist.DataBind()
  
        End Using
        

        
    End Sub
    Sub it_RPbancaSub(Sender As Object, e As RepeaterItemEventArgs)
        If (e.Item.ItemType = ListItemType.Item) Or (e.Item.ItemType = ListItemType.AlternatingItem) Then
            Dim deflinea As String = DataBinder.Eval(e.Item.DataItem, "Operazione").ToString
            Select Case deflinea
                Case "2"
                    deflinea = "Contanti"
                Case "3"
                    deflinea = "Ass.n°" & DataBinder.Eval(e.Item.DataItem, "numero").ToString
                Case "4"
                    deflinea = "Eff.n°" & DataBinder.Eval(e.Item.DataItem, "numero").ToString
                Case "5"
                    deflinea = "Cambiali"
                Case "6"
                    deflinea = "Tratte"
                Case "7"
                    deflinea = "Pos"
                Case "12"
                    deflinea = "Ri.Ba."
                Case "18"
                    deflinea = "Bonifico"

            End Select
            CType(e.Item.FindControl("LbDescri"), Label).Text = deflinea
            CType(e.Item.FindControl("LbData"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Data").toShortDateString()
            CType(e.Item.FindControl("Lbimpo"), Label).Text = String.Format("{0:N}", DataBinder.Eval(e.Item.DataItem, "Importo"))

            CType(e.Item.FindControl("LBsubcli"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Cognome").ToString & " " & DataBinder.Eval(e.Item.DataItem, "Nome").ToString & DataBinder.Eval(e.Item.DataItem, "rivendi").ToString
            CType(e.Item.FindControl("LBsubfirma"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Firmatario").ToString
            CType(e.Item.FindControl("LBsubdescri"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
            CType(e.Item.FindControl("LBsubbanapp"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Banca Appoggio").ToString
            CType(e.Item.FindControl("LBscad"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Data Scadenza").toShortDateString()
                
        End If
        
    End Sub
</script>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<link href="style/sito.css" rel="stylesheet" type="text/css" />
<script src="Scripts/jquery-1.9.1.js" type="text/javascript"></script>

<script type="text/javascript">
    IDmagaAdd = 0;
    submem = '';
    totimpo = 0;
    $(function () {
        piu = getUrlVar("piu");
        if (piu > 0) {
            FRTipo = getUrlVar("FRTipo");
            IDBan = getUrlVar("IDBan");
            IDB = getUrlVar("IDB");
            frope = getUrlVar("frope");
            if (FRTipo > 0) {
                parent.FRsub1.location.href = 'bancaFReditSub.aspx?IDBan=' + IDBan + '&IDB=' + IDB + '&frope=' + frope + '&FRTipo=0'
            } else {
                parent.FRsub2.location.href = 'bancaFReditSub.aspx?IDBan=' + IDBan + '&IDB=' + IDB + '&frope=' + frope + '&FRTipo=1'
            }
        }
    });
    function expsub(iidd) {
        if (submem != iidd) {
            $('#' + submem).css('display', 'none');
        };
        $('#' + iidd).css('display', 'block');
        submem = iidd;
    };

    function getUrlVar(param_name) {
        param_name = param_name.replace(/[\[]/, "\\\[").replace(/[\]]/, "\\\]");
        var regex = new RegExp("[\\?&]" + param_name + "=([^&#]*)");
        var rMatch = regex.exec(window.location.href);
        if (rMatch == null) {
            return "";
        } else {
            return rMatch[1];
        }
    }
</script>
<body style="background-color: #FFFFFF">
    <form id="form1" runat="server">
    <div style="position:absolute; top:0px; left:0px; width: 320px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;"><asp:Label id="Lbtitolo" Text='' Runat="server"/></div>
    <div style="position: absolute; top:20px; width: 270px; height: 130px;">
    <table cellpadding="3" cellspacing="0" border="1" width="100%" style="border-style:solid; border-width:1px; border-color:black">
    <asp:Repeater ID="catlist" runat="server" OnItemDataBound="it_RPbancaSub">
    <ItemTemplate>
       <tr class="gridaav" style="font-size: small; cursor: pointer;" onclick="expsub('sub<%# DataBinder.Eval(Container.DataItem, "IDDaAv") %>')" >
            <td ><asp:Label id="Lbdescri" Text='' Runat="server"/></td>
            <td width="60"><asp:Label id="Lbdata" Text='' Runat="server"/></td>
            <td width="60" style="text-align: right"><asp:Label id="Lbimpo" Text='' Runat="server"/></td>
            <td width="20">
            <%If Request.QueryString("FRTipo") = "0" Then%>
            <div class="tastocartella" style="width: 15px; height: 15px;" onclick="location.href='bancaFReditSub.aspx?IDB=<%= Request.QueryString("IDB") %>&IDBan=<%= Request.QueryString("IDBan") %>&FRTipo=0&frope=<%= Request.QueryString("frope") %>&piu=<%# DataBinder.Eval(Container.DataItem, "IDDaAv") %>';">+</div>
            <%Else%>
            <div class="tastocartella" style="width: 15px; height: 15px;" onclick="location.href='bancaFReditSub.aspx?IDB=<%= Request.QueryString("IDB") %>&IDBan=<%= Request.QueryString("IDBan") %>&FRTipo=1&frope=<%= Request.QueryString("frope") %>&piu=<%# DataBinder.Eval(Container.DataItem, "IDDaAv") %>';">-</div>
            <%End If%>
            </td>
        </tr>
        <tr id="sub<%# DataBinder.Eval(Container.DataItem, "IDDaAv") %>" style="display:none;">
        <td colspan="4">
        <table style="font-size: x-small; background-color: #C0C0C0; border-style:solid; border-width:1px; border-color:black" border="1" width="100%">
            <tr>
                <td><asp:Label id="LBsubcli" Text='' Runat="server"/></td>
                <td><asp:Label id="LBsubfirma" Text='' Runat="server"/></td>
            </tr>
            <tr>
                <td><asp:Label id="LBsubdescri" Text='' Runat="server"/></td>
                <td><asp:Label id="LBsubbanapp" Text='' Runat="server"/></td>
            </tr>
            <tr>
                <td>Scad.<asp:Label id="LBscad" Text='' Runat="server"/></td>

            </tr>
        </table>
        </td>
        </tr>
        <script type="text/javascript">totimpo = totimpo + <%# Trim(Replace(DataBinder.Eval(Container.DataItem, "Importo"), ",", ".")).ToString %></script>
    </ItemTemplate>
        

    </asp:Repeater>

      <tr>
            <td style="text-align: right" colspan="2">Totale</td>
            <td style="text-align: right"><div id="totimpo">0,00</div></td>
            <td width="20"></td>
        </tr>
    </table>
    
    
    </div>
    </form>
    <script type="text/javascript">$("#totimpo").html(totimpo.toFixed(2))</script>
</body>
</html>
