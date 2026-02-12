<%@ Import Namespace="System.Data.Common" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SQLClient" %>
<%@ Page Language="VB" Debug="true" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<script runat="server">
    Sub Page_Load(ByVal Sender As Object, ByVal E As EventArgs)
        Dim IDD As Integer = Request.QueryString("IDD")
        Dim IDFat As Long = Request.QueryString("IDFat")
        If ("" & Session("IDAz")) = "" Then
            Response.Redirect("redirect.aspx?target=top&link=menusag.aspx")
        End If
        Dim IDAz As Long = Session("IDAz")
        If IDD > 0 Then
            Dim queryString As String
            queryString = "SELECT Banca2.Data, Null AS NumeroFat, Banca2.Descrizione, 0 AS Dare, Banca2.Importo AS Avere, Banca2.IDBanca2 AS IDMastro, Banca2.IDDitta, Banca2.Operazione, Banca2.DataEmissione, Banca2.Numero,Banca2.Estratto,Banca2.Mark,Banca.Banca "
            queryString = queryString & "FROM Banca2 INNER JOIN Banca ON Banca2.IDBanca = Banca.IDBanca WHERE (((Banca2.IDDitta)=" & IDD & ")) "
            queryString = queryString & "UNION SELECT Mastro.Data, Null AS Expr1, Mastro.Descrizione, Mastro.Dare, Mastro.Avere, Mastro.IDMastro, Mastro.IDDitta, Mastro.Operazione, Null AS DataEmissione, Null AS Numero,1 as Estratto,Mastro.Mark, Null AS Expr1 "
            queryString = queryString & "FROM Mastro WHERE (((Mastro.IDDitta)=" & IDD & ")) "
            queryString = queryString & "UNION SELECT MIN(CesDitte.Data) AS FirstOfData, NULL AS Expr1, MIN(CesDitte.Descrizione) AS FirstOfDescrizione, 0 AS Expr2, SUM(DaAv.Avere) "
            queryString = queryString & "AS SumOfAvere, CesDitte.IDCesDit, CesDitte.IDDitta AS FirstOfIDDitta, 6 AS Operazione, NULL AS DataEmissione, NULL AS Numero, "
            queryString = queryString & "1 AS Estratto, CesDitte.Mark AS Mark , Null AS Expr1 FROM DaAv INNER JOIN CesDitte ON DaAv.IDCesDit = CesDitte.IDCesDit GROUP BY CesDitte.IDCesDit, CesDitte.IDDitta, CesDitte.Mark "
            queryString = queryString & "UNION SELECT Protesti.Data, Null AS Expr1, Protesti.Descrizione, Sum(DaAv.Avere) AS Imp, 0 AS Avere, Protesti.IDProt, Protesti.IDDitta, 12 AS Operazione, Null AS DataEmissione, Null AS Numero, 1 AS Estratto, Protesti.Mark, Null AS Expr1 "
            queryString = queryString & "FROM Protesti INNER JOIN DaAv ON Protesti.IDProt = DaAv.IDProt WHERE (((Protesti.IDDitta)=" & IDD & ")) "
            queryString = queryString & "GROUP BY Protesti.Data, Protesti.Descrizione, Protesti.IDProt, Protesti.IDDitta, Protesti.Mark"
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                catlist.DataSource = reader
                catlist.DataBind()
            End Using
        End If
    
    End Sub
    Sub it_RPforni(Sender As Object, e As RepeaterItemEventArgs)
        If (e.Item.ItemType = ListItemType.Item) Or (e.Item.ItemType = ListItemType.AlternatingItem) Then
            Dim deflinea As String = DataBinder.Eval(e.Item.DataItem, "Operazione").ToString
            Select Case deflinea
                Case "0"
                    deflinea = "Fatt.n°" & DataBinder.Eval(e.Item.DataItem, "NumeroFat").ToString
                Case "1"
                    deflinea = "Ass.n°" & DataBinder.Eval(e.Item.DataItem, "Numero").ToString & " (" & DataBinder.Eval(e.Item.DataItem, "DataEmissione").toShortDateString() & ")"
                Case "2"
                    deflinea = "RiBa" & " (" & DataBinder.Eval(e.Item.DataItem, "DataEmissione").toShortDateString() & ")"
                Case "3"
                    deflinea = "Bonifico "
                Case "6"
                    deflinea = "Cessioni "
                Case "7"
                    deflinea = "Contanti "
                Case "8"
                    deflinea = "Dare/Avere "
                Case "12"
                    deflinea = "Cess.Prot. "
            End Select
            CType(e.Item.FindControl("LbDescri"), Label).Text = deflinea

            CType(e.Item.FindControl("LbData"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Data").toShortDateString()

            CType(e.Item.FindControl("LbDare"), Label).Text = String.Format("{0:N}", DataBinder.Eval(e.Item.DataItem, "Dare"))
            CType(e.Item.FindControl("LbAvere"), Label).Text = String.Format("{0:N}", DataBinder.Eval(e.Item.DataItem, "Avere"))
            CType(e.Item.FindControl("LbBanca"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Banca").ToString
            Dim vestratto As Integer = CInt("0" & DataBinder.Eval(e.Item.DataItem, "Estratto"))
            If vestratto = 1 Then
                CType(e.Item.FindControl("Lbesito"), Label).Text = "Pag"
                CType(e.Item.FindControl("Lbesito"), Label).BackColor = Drawing.Color.Green
            Else
                CType(e.Item.FindControl("Lbesito"), Label).Text = "N/P"
                CType(e.Item.FindControl("Lbesito"), Label).BackColor = Drawing.Color.Red
            End If

        End If
    End Sub
</script>
<link href="style/sito.css" rel="stylesheet" type="text/css" />

<script src="Scripts/jquery-1.9.1.js" type="text/javascript"></script>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div id="listarti" style="position: absolute; width: 457px; height: 180px; overflow: auto;">
    <table cellpadding="3" cellspacing="0" border="1" width="100%" style="border-style:solid; border-width:1px; border-color:black; background-color: #FFFFFF;">
    <asp:Repeater ID="catlist" runat="server" OnItemDataBound="it_RPforni">
    <HeaderTemplate>
       <tr style="font-size: small; background-color: #C0C0C0;">
            <td width="10" >Data</td>
            <td >Descrizione</td>
            <td width="45" >Dare</td>
            <td width="45" >Avere</td>
            <td width="45" >Banca</td>
            <td width="10" >Esito</td>
        </tr>
    </HeaderTemplate>
    <ItemTemplate>
       <tr class="gridaav" style="font-size: small; " >
            <td width="10" ><asp:Label id="LbData" Text='' Runat="server"/></td>
            <td ><asp:Label id="LbDescri" Text='' Runat="server"/></td>
            <td width="45" style="text-align: right"><asp:Label id="LbDare" Text='' Runat="server"/></td>
            <td width="45" style="text-align: right"><asp:Label id="LbAvere" Text='' Runat="server"/></td>
            <td width="45" style="text-align: right"><asp:Label id="LbBanca" Text='' Runat="server"/></td>
            <td width="10" style="text-align: right"><asp:Label id="Lbesito" Text='' Runat="server" ForeColor="White" /></td>
        </tr>
    </ItemTemplate>
        

    </asp:Repeater>

    </table>
    
    
    </div>
    </form>
</body>
</html>
