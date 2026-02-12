<%@ Import Namespace="System.Data.Common" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SQLClient" %>
<%@ Page Language="VB" Debug="true" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<script runat="server">
    Sub Page_Load(ByVal Sender As Object, ByVal E As EventArgs)
        Dim IDfina As Long = CLng("0" & Request.QueryString("IDfina"))
        Dim IDF As Long = CLng("0" & Request.QueryString("IDF"))
        If ("" & Session("IDAz")) = "" Then
            Response.Redirect("redirect.aspx?target=top&link=menusag.aspx")
        End If
        Dim IDAz As Long = Session("IDAz")
        Dim queryString As String
        If IsPostBack Then

            Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim sqlcomm As New SqlCommand
                sqlcomm.Connection = sqlconnection
                sqlcomm.CommandText = ("UPDATE Finanziamenti SET Finanziamenti.Rate= @MyData1, Finanziamenti.Operazione= @MyData2, Finanziamenti.Note= @MyData3 WHERE (((Finanziamenti.IDFinanziamento)=" & IDfina & "));")
                sqlcomm.Parameters.AddWithValue("@MyData1", CInt("0" & Request.Form("TXrate")))
                sqlcomm.Parameters.AddWithValue("@MyData2", CInt("0" & Request.Form("CBstato")))
                sqlcomm.Parameters.AddWithValue("@MyData3", Trim(Replace(Request.Form("TXnote"), "'", "''")).ToString)
                sqlconnection.Open()
                sqlcomm.ExecuteNonQuery()
                sqlconnection.Close()
                sqlconnection.Dispose()
            End Using
            Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("fina.aspx?IDF=" & IDF & "&scrtp=" & Request.QueryString("scrtp")), "&", "~"), "?", "|"))
        End If
        If IDfina > 0 Then
            queryString = "SELECT Finanziamenti.IDFinanziamento, Finanziamenti.Data, { fn IFNULL(Finanziamenti.Importo, 0) } AS Importo, Finanziamenti.Note, { fn IFNULL(Finanziamenti.Rate, 0) } AS Rate, { fn IFNULL(Finanziamenti.Operazione, 0) } AS Operazione,Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.Rivendi FROM Finanziamenti LEFT OUTER JOIN Anagrafico ON Finanziamenti.IDCliente = Anagrafico.IDClienti WHERE (Finanziamenti.IDFinanziamento = " & IDfina & ") "
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                Try
                    While reader.Read()
                        Lbintersa.Text = Left(reader("Cognome").ToString & " " & reader("nome").ToString & reader("rivendi").ToString, 22)
                        Lbdatafina.Text = reader("Data").toShortDateString()
                        TXrate.Text = CInt("0" & reader("Rate"))
                        TXnote.Text = reader("Note").ToString
                        Lbimpo.Text = String.Format("{0:N}", reader("Importo"))
                        CBstato.SelectedValue = CInt("0" & reader("Operazione"))
                    End While
                Finally
                    reader.Close()
                End Try
            End Using

        End If
        
        
        
    End Sub
</script>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<link href="style/sito.css" rel="stylesheet" type="text/css" />
<script src="Scripts/jquery-1.9.1.js" type="text/javascript"></script>

<body bgcolor="#ffffff">
    <form id="form1" runat="server">

    <div style="background-color: #FFFFFF; width: 775px; height: 195px;">
    <%If CLng("0" & Request.QueryString("IDfina")) > 0 Then%>
        <div class="DVTXimpu" style="top:0px; left:0px; width:455px; height:20px;" >Data finanziamento : <div class="DVTXimpusub" style="top:0px; left:150px;">
            <asp:Label ID="Lbdatafina" runat="server" Text="12/12/12"></asp:Label></div></div>
        <div class="DVTXimpu" style="top:20px; left:0px; width:455px; height:20px;" >Intestatario : <div class="DVTXimpusub" style="top:0px; left:150px;">
            <asp:Label ID="Lbintersa" runat="server" Text="intesta"></asp:Label></div></div>
        <div class="DVTXimpu" style="top:40px; left:0px; width:455px; height:20px;" >Importo : <div class="DVTXimpusub" style="top:0px; left:150px;">
            <asp:Label ID="Lbimpo" runat="server" Text="0,00"></asp:Label></div></div>

        <div class="DVTXimpu" style="top:60px; left:0px; width:455px; height:20px;" >Stato&nbsp;<div class="DVTXimpusub" style="top:0px; left:90px;">
        <asp:DropDownList ID="CBstato" runat="server"  AppendDataBoundItems="True">
        <asp:ListItem Text="Richiesto" Value="0"></asp:ListItem>
        <asp:ListItem Text="Pagato" Value="1"></asp:ListItem>
        <asp:ListItem Text="Respinto" Value="2"></asp:ListItem>
        </asp:DropDownList></div></div>

        <div class="DVTXimpu" style="top:80px; left:0px; width:455px;" >n° Rate<div class="DVTXimpusub" style="left:90px;"><asp:TextBox ID="TXrate" runat="server" Text="0" MaxLength="3" Width="20"></asp:TextBox></div></div>
        <div class="DVTXimpu" style="top:100px; left:0px; width:455px; height: 60px;" >Note<div class="DVTXimpusub" style="left:90px;">
	        <asp:TextBox id="TXnote" TextMode="multiline"  style="font-family: Arial; font-size: 1em; background-color:#99FFCC" Rows="3" Columns="50" runat="server"/>
        </div></div>
        <div class="DVTXimpu" style="top:160px; left:0px; width:455px;" ><div class="tastocartella" style="left:350px; top:0px;" onclick="submit()">Salva</div></div>

    <%End If%>
    </div>
    </form>
</body>
</html>
