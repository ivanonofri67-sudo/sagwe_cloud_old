<%@ Import Namespace="System.Data.Common" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SQLClient" %>
<%@ Page Language="VB" Debug="true" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<script runat="server">
    Sub Page_Load(ByVal Sender As Object, ByVal E As EventArgs)
        Dim IDele As Long = CLng("0" & Request.QueryString("idele"))
        Dim IDSel As Long = CLng("0" & Request.QueryString("IDSel"))
        Dim nocod As Boolean
        If Request.QueryString("nocod") = "True" Then
            nocod = True
        Else
            nocod = False
        End If
        If ("" & Session("IDAz")) = "" Then
            Response.Redirect("redirect.aspx?target=top&link=menusag.aspx")
        End If
        Dim IDAz As Long = Session("IDAz")
        Dim queryString As String
        If Request.QueryString("act") = "totali" Then
            Dim vinmaganoivanocod As Single = 0
            Dim vinmaganoivasicod As Single = 0
            Dim vvendutonoivanocod As Single = 0
            Dim vvendutonoivasicod As Single = 0
            Dim vinmagasiivanocod As Single = 0
            Dim vinmagasiivasicod As Single = 0
            Dim vvendutosiivanocod As Single = 0
            Dim vvendutosiivasicod As Single = 0
            queryString = "SELECT SUM(ISNULL(Merce.Importo, 0)) AS Impo, SUM(ISNULL(Merce.ivato, 0)) AS ivato FROM Merce LEFT OUTER JOIN Elementi ON Merce.IDElemento = Elementi.IDELEMENTO WHERE (Merce.IDAz = " & IDAz & ") AND (ISNULL(Merce.Posizione, 0) = 0) AND (ISNULL(Elementi.NoCod, 0) = 0)"
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                Try
                    While reader.Read()
                        vinmaganoivanocod = reader("Impo")
                        vinmagasiivanocod = reader("ivato")
                        LBTotinmaganoivanocod.Text = String.Format("{0:N}", vinmaganoivanocod)
                        LBTotinmagasiivanocod.Text = String.Format("{0:N}", vinmagasiivanocod)
                    End While
                Finally
                    reader.Close()
                End Try
            End Using
            queryString = "SELECT SUM(ISNULL(Merce.Importo, 0)) AS Impo, SUM(ISNULL(Merce.ivato, 0)) AS ivato FROM Merce LEFT OUTER JOIN Elementi ON Merce.IDElemento = Elementi.IDELEMENTO WHERE (Merce.IDAz = " & IDAz & ") AND (ISNULL(Merce.Posizione, 0) = 0) AND (ISNULL(Elementi.NoCod, 0) = 1)"
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                Try
                    While reader.Read()
                        vinmaganoivasicod = reader("Impo")
                        vinmagasiivasicod = reader("ivato")
                        LBTotinmaganoivasicod.Text = String.Format("{0:N}", vinmaganoivasicod)
                        LBTotinmagasiivasicod.Text = String.Format("{0:N}", vinmagasiivasicod)
                    End While
                Finally
                    reader.Close()
                End Try
            End Using
            queryString = "SELECT SUM(ISNULL(Merce.Importo, 0)) AS Impo, SUM(ISNULL(Merce.ivato, 0)) AS ivato FROM Merce LEFT OUTER JOIN Elementi ON Merce.IDElemento = Elementi.IDELEMENTO WHERE (Merce.IDAz = " & IDAz & ") AND (ISNULL(Merce.Posizione, 0) = 1) AND (ISNULL(Elementi.NoCod, 0) = 0)"
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                Try
                    While reader.Read()
                        vvendutonoivanocod = reader("Impo")
                        vvendutosiivanocod = reader("ivato")
                        LBTotvendutonoivanocod.Text = String.Format("{0:N}", vvendutonoivanocod)
                        LBTotvendutosiivanocod.Text = String.Format("{0:N}", vvendutosiivanocod)
                    End While
                Finally
                    reader.Close()
                End Try
            End Using
            queryString = "SELECT SUM(ISNULL(Merce.Importo, 0)) AS Impo, SUM(ISNULL(Merce.ivato, 0)) AS ivato FROM Merce LEFT OUTER JOIN Elementi ON Merce.IDElemento = Elementi.IDELEMENTO WHERE (Merce.IDAz = " & IDAz & ") AND (ISNULL(Merce.Posizione, 0) = 1) AND (ISNULL(Elementi.NoCod, 0) = 1)"
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                Try
                    While reader.Read()
                        vvendutonoivasicod = reader("Impo")
                        vvendutosiivasicod = reader("ivato")
                        LBTotvendutonoivasicod.Text = String.Format("{0:N}", vvendutonoivasicod)
                        LBTotvendutosiivasicod.Text = String.Format("{0:N}", vvendutosiivasicod)
                    End While
                Finally
                    reader.Close()
                End Try
            End Using
            'LBTotinmaganoivanocod.Text = String.Format("{0:N}", vinmaganoivanocod)
            'LBTotinmaganoivasicod.Text = String.Format("{0:N}", vinmaganoivasicod)
            LBTotinmaganoiva.Text = String.Format("{0:N}", vinmaganoivasicod + vinmaganoivanocod)
            'LBTotvendutonoivanocod.Text = String.Format("{0:N}", vvendutonoivanocod)
            'LBTotvendutonoivasicod.Text = String.Format("{0:N}", vvendutonoivasicod)
            LBTotvendutonoiva.Text = String.Format("{0:N}", vvendutonoivasicod + vvendutonoivanocod)
            LBTotnoivanocod.Text = String.Format("{0:N}", vinmaganoivanocod + vvendutonoivanocod)
            LBTotnoivasicod.Text = String.Format("{0:N}", vinmaganoivasicod + vvendutonoivasicod)
            LBTotnoiva.Text = String.Format("{0:N}", vinmaganoivasicod + vinmaganoivanocod + vvendutonoivasicod + vvendutonoivanocod)
                
            'LBTotinmagasiivanocod.Text = String.Format("{0:N}", vinmagasiivanocod)
            'LBTotinmagasiivasicod.Text = String.Format("{0:N}", vinmagasiivasicod)
            LBTotinmagasiiva.Text = String.Format("{0:N}", vinmagasiivasicod + vinmagasiivanocod)
            'LBTotvendutosiivanocod.Text = String.Format("{0:N}", vvendutosiivanocod)
            'LBTotvendutosiivasicod.Text = String.Format("{0:N}", vvendutosiivasicod)
            LBTotvendutosiiva.Text = String.Format("{0:N}", vvendutosiivasicod + vvendutosiivanocod)
            LBTotsiivanocod.Text = String.Format("{0:N}", vinmagasiivanocod + vvendutosiivanocod)
            LBTotsiivasicod.Text = String.Format("{0:N}", vinmagasiivasicod + vvendutosiivasicod)
            LBTotsiiva.Text = String.Format("{0:N}", vinmagasiivasicod + vinmagasiivanocod + vvendutosiivasicod + vvendutosiivanocod)
            
            
            
        Else
            If IDSel > 0 Then
                If Not nocod Then
                    queryString = "SELECT Ditte.Ditta, { fn IFNULL(Fatture.Data,'') } AS Data, Fatture.NumeroFat, Fatture.Importo, Fatture.Impnoiv, Fatture.Descrizione, { fn IFNULL(Merce.Posizione,0) } AS Posizione, Scheda.Numero, { fn IFNULL(Scheda.Data,'') } AS dataord, Scheda.Impnoiv AS noivaord, Scheda.Dare AS ivatoord, Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.Rivendi FROM Scheda INNER JOIN Anagrafico ON Scheda.IDCliente = Anagrafico.IDClienti RIGHT OUTER JOIN Merce ON Scheda.IdRiga = Merce.IDOrdine LEFT OUTER JOIN Fatture INNER JOIN Ditte ON Fatture.IDDitta = Ditte.IDDitta ON Merce.IDFat = Fatture.IDMastro WHERE (Merce.IDmagazzino = " & IDSel & ")"
                    Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim command As New SqlCommand(queryString, connection)
                        connection.Open()
                        Dim reader As SqlDataReader = command.ExecuteReader()
                        Try
                            While reader.Read()
                                LBDitta.Text = Left(reader("Ditta").ToString, 22)
                                LBDataFat.Text = reader("Data").toShortDateString()
                                LBNumFat.Text = reader("NumeroFat").ToString
                                LBimpoFat.Text = String.Format("{0:N}", reader("Impnoiv"))
                                LBivatoFat.Text = String.Format("{0:N}", reader("Importo"))
                                If reader("Posizione") <> 0 Then
                                    LBCliente.Text = Left(reader("Cognome").ToString & " " & reader("nome").ToString & reader("rivendi").ToString, 22)
                                    LBDataOrd.Text = reader("dataord").toShortDateString()
                                    LBNumOrd.Text = reader("Numero").ToString
                                    LBnoivaOrd.Text = String.Format("{0:N}", reader("noivaord"))
                                    LBivatoOrd.Text = String.Format("{0:N}", reader("ivatoord"))
                                    divvenduto.Visible = True
                                Else
                                    divvenduto.Visible = False
                                End If
                            End While
                        Finally
                            reader.Close()
                        End Try
                    End Using

                    
                End If
            End If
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
    <%If Request.QueryString("act") = "totali" Then%>
    <div style="background-color: #FFFFFF; width: 775px; height: 195px;">
      <div class="DVTXimpu" style="top:0px; left:0px; width:140px;" >Totali iva esclusa</div>
      <div class="DVTXimpu" style="top:20px; left:0px; width:120px; height:40px;" >in magaz. (codice)<div class="DVTXimpusub" style="top:20px; left:0px; width:118px; text-align: right;">
      <asp:Label ID="LBTotinmaganoivanocod" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
      <div class="DVTXimpu" style="top:20px; left:122px; width:120px; height:40px;" >in magaz. (no cod.)<div class="DVTXimpusub" style="top:20px; left:0px; width:118px; text-align: right;">
      <asp:Label ID="LBTotinmaganoivasicod" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>  
      <div class="DVTXimpu" style="top:60px; left:0px; width:242px; height:20px;" ><div class="DVTXimpusub" style="top:0px; left:0px; width:270px; text-align: center;">
      <asp:Label ID="LBTotinmaganoiva" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>  
      
      <div class="DVTXimpu" style="top:20px; left:245px; width:120px; height:40px;" >venduto (codice)<div class="DVTXimpusub" style="top:20px; left:0px; width:118px; text-align: right;">
      <asp:Label ID="LBTotvendutonoivanocod" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
      <div class="DVTXimpu" style="top:20px; left:368px; width:120px; height:40px;" >venduto (no cod.)<div class="DVTXimpusub" style="top:20px; left:0px; width:118px; text-align: right;">
      <asp:Label ID="LBTotvendutonoivasicod" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>  
      <div class="DVTXimpu" style="top:60px; left:245px; width:243px; height:20px;" ><div class="DVTXimpusub" style="top:0px; left:0px; width:280px; text-align: center;">
      <asp:Label ID="LBTotvendutonoiva" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>  
      
      <div class="DVTXimpu" style="top:20px; left:491px; width:120px; height:40px;" >Totale (codice)<div class="DVTXimpusub" style="top:20px; left:0px; width:118px; text-align: right;">
      <asp:Label ID="LBTotnoivanocod" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
      <div class="DVTXimpu" style="top:20px; left:614px; width:120px; height:40px;" >Totale (no cod.)<div class="DVTXimpusub" style="top:20px; left:0px; width:118px; text-align: right;">
      <asp:Label ID="LBTotnoivasicod" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>  
      <div class="DVTXimpu" style="top:60px; left:491px; width:243px; height:20px;" ><div class="DVTXimpusub" style="top:0px; left:0px; width:280px; text-align: center;">
      <asp:Label ID="LBTotnoiva" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>        
      
      <div class="DVTXimpu" style="top:85px; left:0px; width:140px;" >Totali iva inclusa</div>
      <div class="DVTXimpu" style="top:105px; left:0px; width:120px; height:40px;" >in magaz. (codice)<div class="DVTXimpusub" style="top:20px; left:0px; width:118px; text-align: right;">
      <asp:Label ID="LBTotinmagasiivanocod" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
      <div class="DVTXimpu" style="top:105px; left:122px; width:120px; height:40px;" >in magaz. (no cod.)<div class="DVTXimpusub" style="top:20px; left:0px; width:118px; text-align: right;">
      <asp:Label ID="LBTotinmagasiivasicod" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>  
      <div class="DVTXimpu" style="top:145px; left:0px; width:242px; height:20px;" ><div class="DVTXimpusub" style="top:0px; left:0px; width:270px; text-align: center;">
      <asp:Label ID="LBTotinmagasiiva" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>  
      
      <div class="DVTXimpu" style="top:105px; left:245px; width:120px; height:40px;" >venduto (codice)<div class="DVTXimpusub" style="top:20px; left:0px; width:118px; text-align: right;">
      <asp:Label ID="LBTotvendutosiivanocod" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
      <div class="DVTXimpu" style="top:105px; left:368px; width:120px; height:40px;" >venduto (no cod.)<div class="DVTXimpusub" style="top:20px; left:0px; width:118px; text-align: right;">
      <asp:Label ID="LBTotvendutosiivasicod" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>  
      <div class="DVTXimpu" style="top:145px; left:245px; width:243px; height:20px;" ><div class="DVTXimpusub" style="top:0px; left:0px; width:280px; text-align: center;">
      <asp:Label ID="LBTotvendutosiiva" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>  
      
      <div class="DVTXimpu" style="top:105px; left:491px; width:120px; height:40px;" >Totale (codice)<div class="DVTXimpusub" style="top:20px; left:0px; width:118px; text-align: right;">
      <asp:Label ID="LBTotsiivanocod" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
      <div class="DVTXimpu" style="top:105px; left:614px; width:120px; height:40px;" >Totale (no cod.)<div class="DVTXimpusub" style="top:20px; left:0px; width:118px; text-align: right;">
      <asp:Label ID="LBTotsiivasicod" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>  
      <div class="DVTXimpu" style="top:145px; left:491px; width:243px; height:20px;" ><div class="DVTXimpusub" style="top:0px; left:0px; width:280px; text-align: center;">
      <asp:Label ID="LBTotsiiva" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>     
    </div>
    <%
        Else
        If Request.QueryString("IDSel") > 0 And Request.QueryString("nocod") = "False" Then
            %>
    <div style="background-color: #FFFFFF; width: 775px; height: 195px;">
        <div class="DVTXimpu" style="top:0px; left:0px; width:140px;" >Acquistato</div>
        <div class="DVTXimpu" style="top:20px; left:0px; width:140px; height:170px;" >
        
        <div class="DVTXimpusub" style="top:0px; left:0px; width:138px; text-align: left;"><asp:Label ID="LBDitta" runat="server" Text="ditta" ForeColor="Black"></asp:Label></div>
        <div class="DVTXimpusub" style="top:20px; left:0px; width:138px; text-align: left;">Data fat.: <asp:Label ID="LBDataFat" runat="server" Text="12/12/2012" ForeColor="Black"></asp:Label></div>
        <div class="DVTXimpusub" style="top:40px; left:0px; width:138px; text-align: left;">num fat.: <asp:Label ID="LBNumFat" runat="server" Text="12/12/2012" ForeColor="Black"></asp:Label></div>
        <div class="DVTXimpusub" style="top:60px; left:0px; width:138px; text-align: left;">imponibile : <asp:Label ID="LBimpoFat" runat="server" Text="1200,00" ForeColor="Black"></asp:Label></div>
        <div class="DVTXimpusub" style="top:80px; left:0px; width:138px; text-align: left;">ivato : <asp:Label ID="LBivatoFat" runat="server" Text="1400,00" ForeColor="Black"></asp:Label></div>
        </div>

        <div class="DVTXimpu" style="top:0px; left:142px; width:140px;" >Venduto</div>
        <div class="DVTXimpu" style="top:20px; left:142px; width:140px; height:170px; color: #008000; text-align: center; vertical-align: top;">In magazzino</div>
        <div class="DVTXimpu" id="divvenduto" style="top:20px; left:142px; width:140px; height:170px;" runat="server">
        
        <div class="DVTXimpusub" style="top:0px; left:0px; width:138px; text-align: left;"><asp:Label ID="LBCliente" runat="server" Text="ditta" ForeColor="Black"></asp:Label></div>
        <div class="DVTXimpusub" style="top:20px; left:0px; width:138px; text-align: left;">Data ord: <asp:Label ID="LBDataOrd" runat="server" Text="12/12/2012" ForeColor="Black"></asp:Label></div>
        <div class="DVTXimpusub" style="top:40px; left:0px; width:138px; text-align: left;">num ord.: <asp:Label ID="LBNumOrd" runat="server" Text="12/12/2012" ForeColor="Black"></asp:Label></div>
        <div class="DVTXimpusub" style="top:60px; left:0px; width:138px; text-align: left;">imponibile : <asp:Label ID="LBnoivaOrd" runat="server" Text="1200,00" ForeColor="Black"></asp:Label></div>
        <div class="DVTXimpusub" style="top:80px; left:0px; width:138px; text-align: left;">ivato : <asp:Label ID="LBivatoOrd" runat="server" Text="1400,00" ForeColor="Black"></asp:Label></div>
        </div>
    </div>
    <%
    End If
End If
    %>
    </form>
</body>
</html>
