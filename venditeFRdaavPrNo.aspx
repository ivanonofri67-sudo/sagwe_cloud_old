
<%@ Import Namespace="System.Data.Common" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SQLClient" %>
<%@ Page Language="VB" Debug="true" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<script runat="server">
    Sub Page_Load(ByVal Sender As Object, ByVal E As EventArgs)
        Dim IDc As Long = Request.QueryString("IDc")
        Dim IDsel As Long = Request.QueryString("IDsel")
        Dim vis As Integer = CInt("0" & Request.QueryString("vis"))
        Dim opesel As Integer = Request.QueryString("opesel")
        If ("" & Session("IDAz")) = "" Then
            Response.Redirect("redirect.aspx?target=top&link=menusag.aspx")
        End If
        Dim IDAz As Long = Session("IDAz")
        Dim queryString As String
        'Dim IDfina As Long
        Dim TXvalidate As Boolean = True
        
        Dim IDFatadd As Long = CLng("0" & Request.QueryString("IDFatadd"))
        If IDFatadd > 0 Then
            queryString = "SELECT IDDaAv, IDFat1 FROM RelFat WHERE (IDDaAv = " & IDsel & ") AND (IDFat1 = " & IDFatadd & ")"
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                Try
                    While reader.Read()
                        TXvalidate = False
                    End While
                Finally
                    reader.Close()
                End Try
            End Using
            Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim sqlcomm As New SqlCommand
                sqlcomm.Connection = sqlconnection
                sqlcomm.CommandText = ("INSERT INTO RelFat ( IDDaAv, IDFat1, IDAz ) VALUES(@MyData1, @MyData2, " & IDAz & ");")
                sqlcomm.Parameters.AddWithValue("@MyData1", IDsel)
                sqlcomm.Parameters.AddWithValue("@MyData2", IDFatadd)
                sqlconnection.Open()
                sqlcomm.ExecuteNonQuery()
                sqlconnection.Close()
                sqlconnection.Dispose()
            End Using
        End If
        Dim IDFatdel As Long = CLng("0" & Request.QueryString("IDFatdel"))
        If IDFatdel > 0 Then
            Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim sqlcomm As New SqlCommand
                sqlcomm.Connection = sqlconnection
                sqlcomm.CommandText = ("DELETE FROM RelFat WHERE (((RelFat.IDRelFat) = @MyData1));")
                sqlcomm.Parameters.AddWithValue("@MyData1", IDFatdel)
                sqlconnection.Open()
                sqlcomm.ExecuteNonQuery()
                sqlconnection.Close()
                sqlconnection.Dispose()
            End Using
        End If
        
        
        If vis = 1 Then
            'queryString = "SELECT FatClie1.IDFat, SUM((ISNULL(FatClie2.Qta, 0) * ISNULL(FatClie2.Prezzo, 0)) * (100 + ISNULL(FatClie2.Iva, 0)) / 100) AS Importo, FatClie1.Numero, FatClie1.Data,  { fn IFNULL(derivedtbl_1.IDDaAv, 0) } AS IDDaAv FROM FatClie1 LEFT OUTER JOIN (SELECT IDFat1, IDDaAv, IDRelFat FROM RelFat WHERE (IDDaAv = " & IDsel & ")) AS derivedtbl_1 ON FatClie1.IDFat = derivedtbl_1.IDFat1 LEFT OUTER JOIN FatClie2 ON FatClie1.IDFat = FatClie2.IDFat WHERE (FatClie1.IDCliente = " & IDc & ") GROUP BY FatClie1.IDFat, FatClie1.Numero, FatClie1.Data, derivedtbl_1.IDDaAv ORDER BY FatClie1.Numero DESC"
            queryString = "SELECT FatClie1.IDFat, SUM((ISNULL(FatClie2.Qta, 0) * ISNULL(FatClie2.Prezzo, 0)) * (100 + ISNULL(FatClie2.Iva, 0)) / 100) AS Importo, FatClie1.Numero, FatClie1.Data,  { fn IFNULL(derivedtbl_1.IDDaAv, 0) } AS IDDaAv FROM FatClie1 LEFT OUTER JOIN (SELECT IDFat1, IDDaAv, IDRelFat FROM RelFat ) AS derivedtbl_1 ON FatClie1.IDFat = derivedtbl_1.IDFat1 LEFT OUTER JOIN FatClie2 ON FatClie1.IDFat = FatClie2.IDFat WHERE (FatClie1.IDCliente = " & IDc & ") GROUP BY FatClie1.IDFat, FatClie1.Numero, FatClie1.Data, derivedtbl_1.IDDaAv ORDER BY FatClie1.Numero DESC"
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                RPreport1.DataSource = reader
                RPreport1.DataBind()
            End Using
        
            queryString = "SELECT FatClie1.IDFat, SUM((ISNULL(FatClie2.Qta, 0) * ISNULL(FatClie2.Prezzo, 0)) * (100 + ISNULL(FatClie2.Iva, 0)) / 100) AS Importo, FatClie1.Numero, FatClie1.Data, derivedtbl_1.IDRelFat FROM FatClie1 LEFT OUTER JOIN (SELECT IDFat1, IDDaAv, IDRelFat FROM RelFat WHERE (IDDaAv = " & IDsel & ")) AS derivedtbl_1 ON FatClie1.IDFat = derivedtbl_1.IDFat1 LEFT OUTER JOIN FatClie2 ON FatClie1.IDFat = FatClie2.IDFat WHERE (FatClie1.IDCliente = " & IDc & ") AND (derivedtbl_1.IDDaAv = " & IDsel & ") GROUP BY FatClie1.IDFat, FatClie1.Numero, FatClie1.Data, derivedtbl_1.IDDaAv, derivedtbl_1.IDRelFat ORDER BY FatClie1.Numero DESC"
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                RPreport2.DataSource = reader
                RPreport2.DataBind()
            End Using
        Else
            queryString = "SELECT FatClie1.IDFat, SUM((ISNULL(FatClie2.Qta, 0) * ISNULL(FatClie2.Prezzo, 0)) * (100 + ISNULL(FatClie2.Iva, 0)) / 100) AS Importo, FatClie1.Numero, FatClie1.Data, derivedtbl_1.IDRelFat FROM FatClie1 LEFT OUTER JOIN (SELECT IDFat1, IDDaAv, IDRelFat FROM RelFat WHERE (IDDaAv = " & IDsel & ")) AS derivedtbl_1 ON FatClie1.IDFat = derivedtbl_1.IDFat1 LEFT OUTER JOIN FatClie2 ON FatClie1.IDFat = FatClie2.IDFat WHERE (FatClie1.IDCliente = " & IDc & ") AND (derivedtbl_1.IDDaAv = " & IDsel & ") GROUP BY FatClie1.IDFat, FatClie1.Numero, FatClie1.Data, derivedtbl_1.IDDaAv, derivedtbl_1.IDRelFat ORDER BY FatClie1.Numero DESC"
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                RPreport3.DataSource = reader
                RPreport3.DataBind()
            End Using
        End If
        
    End Sub
    
    
    
    
    Sub it_RPreport1(Sender As Object, e As RepeaterItemEventArgs)
        If (e.Item.ItemType = ListItemType.Item) Or (e.Item.ItemType = ListItemType.AlternatingItem) Then
            Dim xxnum As String
            If Session("tipovistafat") = 0 Then
                xxnum = DataBinder.Eval(e.Item.DataItem, "Numero")
            Else
                xxnum = CInt(Right(DataBinder.Eval(e.Item.DataItem, "Numero"), 4)) & "/" & Year(DataBinder.Eval(e.Item.DataItem, "Data"))
            End If
            CType(e.Item.FindControl("Lbdesfat1"), Label).Text = "Ft. : " & xxnum & " - " & DataBinder.Eval(e.Item.DataItem, "Data").toShortDateString() & " - € " & String.Format("{0:N}", DataBinder.Eval(e.Item.DataItem, "Importo"))
            
           
        End If
        
    End Sub
    Sub it_RPreport2(Sender As Object, e As RepeaterItemEventArgs)
        If (e.Item.ItemType = ListItemType.Item) Or (e.Item.ItemType = ListItemType.AlternatingItem) Then
            Dim xxnum As String
            If Session("tipovistafat") = 0 Then
                xxnum = DataBinder.Eval(e.Item.DataItem, "Numero")
            Else
                xxnum = CInt(Right(DataBinder.Eval(e.Item.DataItem, "Numero"), 4)) & "/" & Year(DataBinder.Eval(e.Item.DataItem, "Data"))
            End If
            CType(e.Item.FindControl("Lbdesfat2"), Label).Text = "Ft. : " & xxnum & " - " & DataBinder.Eval(e.Item.DataItem, "Data").toShortDateString() & " - € " & String.Format("{0:N}", DataBinder.Eval(e.Item.DataItem, "Importo"))

         
           
        End If
        
    End Sub
    Sub it_RPreport3(Sender As Object, e As RepeaterItemEventArgs)
        If (e.Item.ItemType = ListItemType.Item) Or (e.Item.ItemType = ListItemType.AlternatingItem) Then
            Dim xxnum As String
            If Session("tipovistafat") = 0 Then
                xxnum = DataBinder.Eval(e.Item.DataItem, "Numero")
            Else
                xxnum = CInt(Right(DataBinder.Eval(e.Item.DataItem, "Numero"), 4)) & "/" & Year(DataBinder.Eval(e.Item.DataItem, "Data"))
            End If
            CType(e.Item.FindControl("Lbdesfat3"), Label).Text = "Ft. : " & xxnum & " - " & DataBinder.Eval(e.Item.DataItem, "Data").toShortDateString() & " - € " & String.Format("{0:N}", DataBinder.Eval(e.Item.DataItem, "Importo"))

         
           
        End If
        
    End Sub
    Function DateForSQL(data As Date) As String
        DateForSQL = Year(data) & Right("00" & Month(data), 2) & Right("00" & Day(data), 2)
    End Function
</script>

<link href="style/sito.css" rel="stylesheet" type="text/css" />
<link href="style/south-street/jquery-ui-1.10.2.custom.css" rel="stylesheet">
<script src="Scripts/jquery-1.9.1.js" type="text/javascript"></script>
<script src="Scripts/jquery-ui-1.10.3.custom.js" type="text/javascript"></script>
<script src="Scripts/jquery.ui.datepicker-it.js" type="text/javascript"></script>

<script type="text/javascript">
    function funlocal(idfat) {
        location.href = 'venditeFRdaavPrNo.aspx?IDFatadd=' + idfat + '&vis=1&IDc=' + getUrlVar('IDc') + '&IDsel=' + getUrlVar('IDsel');
    
    }

    function TXimpconvalida(oj) {
        $(oj).val($(oj).val().replace('.', ','));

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
    };
</script>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body bgcolor="#ffffff">
    <form id="form1" runat="server">
    <%If Request.QueryString("vis") = "1" Then%>
    <div style="position: absolute; width: 300px; height: 19px; background-color:#008000;color:#ffffff; border-bottom-style: solid; border-bottom-width: 1px; border-bottom-color: #FFFFFF;">Gestione prima nota pagamento</div>
    <div class="tastocartella" style="left:350px; top:0px;" onclick="location.href = 'venditeFRdaavPrNo.aspx?vis=0&IDc=<%=request.querystring("IDc") %>&IDsel=<%=request.querystring("IDsel") %>'">Riepilogo</div>
    <div style="position: absolute; top:20px; width: 230px; height: 20px; background-color:#008000;color:#ffffff;">Riepilogo totale fatt.</div>
    <div id="Divgri1" style="position:absolute; overflow: auto; top:42px; left:0px; width: 230px; height: 134px; background-color :#ffffff;">
        <table cellpadding="3" cellspacing="0" border="1" width="100%" style="border-style:solid; border-width:1px; border-color:black">
        <asp:Repeater ID="RPreport1" runat="server" OnItemDataBound="it_RPreport1"> 
        <ItemTemplate>
            <tr id="IDf<%# DataBinder.Eval(Container.DataItem, "IDFat") %>" class="gridaav" style="font-size: small; cursor: pointer; ">
                <td ><asp:Label id="Lbdesfat1" Text='' Runat="server"/></td>
            </tr>
        
        <script type="text/javascript">
            if (<%# DataBinder.Eval(Container.DataItem, "IDDaAv") %>==<%= request.querystring("IDsel") %>) {
                $('#IDf<%# DataBinder.Eval(Container.DataItem, "IDFat") %>').css('background-color', '#33cc33');
            }else{
                if (<%# DataBinder.Eval(Container.DataItem, "IDDaAv") %>>0) {
                $('#IDf<%# DataBinder.Eval(Container.DataItem, "IDFat") %>').css('background-color', '#ff9900');
                }
                $('#IDf<%# DataBinder.Eval(Container.DataItem, "IDFat") %>').attr('onclick', 'funlocal(<%# DataBinder.Eval(Container.DataItem, "IDFat") %>);');
            };
        </script>
        
        </ItemTemplate>
        </asp:Repeater>
        </table>
    </div>
    <div style="position: absolute; top:20px; left:232px; width: 232px; height: 20px; background-color:#008000;color:#ffffff;">Fatt.legate al pagamento</div>
    <div id="Divgri2" style="position:absolute; overflow: auto; top:42px; left:232px; width: 230px; height: 134px; background-color :#ffffff;">
        <table cellpadding="3" cellspacing="0" border="1" width="100%" style="border-style:solid; border-width:1px; border-color:black">
        <asp:Repeater ID="RPreport2" runat="server" OnItemDataBound="it_RPreport2"> 
        <ItemTemplate>
            <tr id="IDf<%# DataBinder.Eval(Container.DataItem, "IDRelFat") %>" class="gridaav" style="font-size: small; cursor: pointer; " onclick=" location.href = 'venditeFRdaavPrNo.aspx?vis=1&IDFatdel=<%# DataBinder.Eval(Container.DataItem, "IDRelFat") %>&IDc=<%= request.querystring("IDc") %>&IDsel=<%= request.querystring("IDsel") %>'" >
                <td ><asp:Label id="Lbdesfat2" Text='' Runat="server"/></td>
            </tr>
        </ItemTemplate>
        </asp:Repeater>
        </table>
    </div>
    <%Else%>
    <div style="position: absolute; width: 300px; height: 19px; background-color:#008000;color:#ffffff; border-bottom-style: solid; border-bottom-width: 1px; border-bottom-color: #FFFFFF;">Riepilogo prima nota pagamento</div>
    <div class="tastocartella" style="left:350px; top:0px;" onclick="location.href = 'venditeFRdaavPrNo.aspx?vis=1&IDc=<%=request.querystring("IDc") %>&IDsel=<%=request.querystring("IDsel") %>'">Gestione</div>
    <div style="position: absolute; top:20px; width: 460px; height: 20px; background-color:#008000;color:#ffffff;">Riepilogo totale fatt.</div>
    <div id="Div2" style="position:absolute; overflow: auto; top:42px; left:0px; width: 460px; height: 134px; background-color :#ffffff;">
        <table cellpadding="3" cellspacing="0" border="1" width="100%" style="border-style:solid; border-width:1px; border-color:black">
        <asp:Repeater ID="RPreport3" runat="server" OnItemDataBound="it_RPreport3"> 
        <ItemTemplate>
            <tr id="IDf<%# DataBinder.Eval(Container.DataItem, "IDRelFat") %>" class="gridaav" style="font-size: small; cursor: pointer; " onclick=" " >
                <td ><asp:Label id="Lbdesfat3" Text='' Runat="server"/></td>
            </tr>
        </ItemTemplate>
        </asp:Repeater>
        </table>
    </div>
    <%End If%>



    </form>
</body>
</html>
