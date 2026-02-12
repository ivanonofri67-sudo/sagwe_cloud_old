<%@ Import Namespace="System.Data.Common" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SQLClient" %>
<%@ Page Language="VB" Debug="true" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd"><html xmlns="http://www.w3.org/1999/xhtml">
<script runat="server">
    Sub Page_Load(ByVal Sender As Object, ByVal E As EventArgs)
        Dim IDD As Long = CLng("0" & Request.QueryString("IDD"))
        'Dim IDord As Long = CLng("0" & Request.QueryString("IDord"))
        ' Dim actddtfat As String = Request.QueryString("actddtfat") & ""
        ' Dim tipdoc As String = Request.QueryString("tipdoc") & ""
        'Dim IDFat As Long = CLng("0" & Request.QueryString("IDFat"))
        'Dim retIDfat As Long = CLng("0" & Request.QueryString("retIDfat"))
        If ("" & Session("IDAz")) = "" Then
            Response.Redirect("redirect.aspx?target=top&link=menusag.aspx")
        End If
        Dim IDAz As Long = Session("IDAz")
        Dim queryString As String
        If ("" & Session("ivabase")) = "" Then
            queryString = "SELECT CodMaga, NumAssistenza, NumOrdine, OrdBanc, Trasferimento, ricarico, PredBanca, PredFina, tipovistafat, tipovistafat2, ivabase FROM Proggressivi WHERE (IDAz = " & IDAz & ")"
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                Try
                    While reader.Read()
                        Session("ivabase") = reader("ivabase")
                        Session("tipovistafat") = reader("tipovistafat")
                        Session("PredBanca") = reader("PredBanca")
                        Session("PredFina") = reader("PredFina")
                    End While
                Finally
                    ' Always call Close when done reading.
                    reader.Close()
                End Try
            End Using
        End If
        Dim ordinamento As Integer = CInt("0" & Request.QueryString("ordinamento"))
        Dim filmaga As Integer = CInt("0" & Request.QueryString("filmaga"))
        CBfilmaga.SelectedValue = filmaga
        Dim filtxt As String = ""
        Dim filtxt2 As String = ""
        Select Case filmaga
            Case 0
                'filtxt = filtxt & " HAVING(ISNULL(Merce.Posizione, 0) = 1) "
            Case 1
                filtxt = filtxt & " HAVING(ISNULL(Merce.Posizione, 0) = 1) "
            Case 2
                filtxt = filtxt & " HAVING(ISNULL(Merce.Posizione, 0) = 0) "

        End Select
        
        
      
        Select Case ordinamento
            Case 0
                filtxt2 = filtxt2 & " ORDER BY IDmagazzino "
            Case 1
                filtxt2 = filtxt2 & " ORDER BY ARTcodice "
            Case 2
                filtxt2 = filtxt2 & " ORDER BY ARTcodice DESC "
            Case 3
                filtxt2 = filtxt2 & " ORDER BY Merce.Codice "
            Case 4
                filtxt2 = filtxt2 & " ORDER BY Merce.Codice DESC "
            Case 5
                filtxt2 = filtxt2 & " ORDER BY Merce.ELEMENTO "
            Case 6
                filtxt2 = filtxt2 & " ORDER BY Merce.ELEMENTO DESC "
            Case 7
                filtxt2 = filtxt2 & " ORDER BY AVG(ISNULL(Merce.Importo, 0)) "
            Case 8
                filtxt2 = filtxt2 & " ORDER BY AVG(ISNULL(Merce.Importo, 0)) DESC "
            Case 9
                filtxt2 = filtxt2 & " ORDER BY AVG(ISNULL(Merce.ivato, 0)) "
            Case 10
                filtxt2 = filtxt2 & " ORDER BY AVG(ISNULL(Merce.ivato, 0)) DESC "
            Case 11
                filtxt2 = filtxt2 & " ORDER BY Anagrafico.Cognome, Anagrafico.Nome "
            Case 12
                filtxt2 = filtxt2 & " ORDER BY Anagrafico.Cognome, Anagrafico.Nome DESC "
        End Select
        
        
        
        'queryString = "SELECT Merce.IDmagazzino, Merce.Codice, Merce.TIPO, Merce.ELEMENTO, ISNULL(Merce.Importo, 0) AS Importo, ISNULL(Merce.ivato, 0) AS ivato, ISNULL(Merce.Posizione, 0) AS Posizione, Fatture.NumeroFat, Fatture.Impnoiv, Fatture.Importo AS Impofat, Fatture.Data AS datafat, Ditte.Ditta, Elementi.NoCod, Elementi.ARTcodice, Scheda.Numero, Scheda.Data AS vendidata, Scheda.Impnoiv AS vendiimpoo, Scheda.Dare AS vendiivato, Anagrafico.Cognome AS vendicognome, Anagrafico.Nome AS vendinome FROM Anagrafico RIGHT OUTER JOIN Scheda ON Anagrafico.IDClienti = Scheda.IDCliente RIGHT OUTER JOIN Merce ON Scheda.IdRiga = Merce.IDOrdine LEFT OUTER JOIN Ditte INNER JOIN Fatture ON Ditte.IDDitta = Fatture.IDDitta ON Merce.IDFat = Fatture.IDMastro LEFT OUTER JOIN Elementi ON Merce.IDElemento = Elementi.IDELEMENTO WHERE  (Merce.IDAz = " & IDAz & ")"
        queryString = "SELECT MAX(Merce.IDmagazzino) AS IDmagazzino, Merce.Codice, Merce.ELEMENTO, AVG(ISNULL(Merce.Importo, 0)) AS Importo, AVG(ISNULL(Merce.ivato, 0)) AS ivato, ISNULL(Merce.Posizione, 0) AS Posizione, ISNULL(Elementi.NoCod, 0) AS NoCod, Elementi.ARTcodice, Anagrafico.Cognome AS vendicognome, Anagrafico.Nome AS vendinome, SUM(Merce.Importo) AS sumimporto, SUM(Merce.ivato) AS sumivato, COUNT(Merce.IDmagazzino) AS qta, Merce.IDElemento FROM Anagrafico RIGHT OUTER JOIN Scheda ON Anagrafico.IDClienti = Scheda.IDCliente RIGHT OUTER JOIN Merce ON Scheda.IdRiga = Merce.IDOrdine LEFT OUTER JOIN Elementi ON Merce.IDElemento = Elementi.IDELEMENTO WHERE (Merce.IDAz = " & IDAz & ") GROUP BY Merce.Codice, Merce.ELEMENTO, ISNULL(Merce.Posizione, 0), Elementi.ARTcodice, Anagrafico.Cognome, Anagrafico.Nome, ISNULL(Elementi.NoCod, 0), Merce.IDElemento " & filtxt & filtxt2
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            RPmaga.DataSource = reader
            RPmaga.DataBind()
        End Using
        Dim vtotoutin As Single = 0
        'queryString = "SELECT  ISNULL(Merce.Posizione, 0) AS Posizione, ISNULL(Elementi.NoCod, 0) AS NoCod, SUM(Merce.Importo) AS sumimporto, SUM(Merce.ivato) AS sumivato, COUNT(Merce.IDmagazzino) AS qta FROM Merce LEFT OUTER JOIN Elementi ON Merce.IDElemento = Elementi.IDELEMENTO WHERE  (Merce.IDAz = " & IDAz & ") GROUP BY ISNULL(Merce.Posizione, 0), ISNULL(Elementi.NoCod, 0) " & filtxt
        queryString = "SELECT SUM(Imposima) AS Imposima, SUM(ivatosima) AS ivatosima, SUM(Imponoma) AS Imponoma, SUM(ivatonoma) AS ivatonoma FROM (SELECT SUM(ISNULL(Importo, 0)) AS Imposima, SUM(ISNULL(ivato, 0)) AS ivatosima, 0 AS Imponoma, 0 AS ivatonoma FROM Merce WHERE (IDAz = " & IDAz & ") AND (ISNULL(Posizione, 0) = 0) UNION SELECT 0 AS Imposima, 0 AS ivatosima, SUM(ISNULL(Importo, 0)) AS Imponoma, SUM(ISNULL(ivato, 0)) AS ivatonoma FROM  Merce AS Merce_1 WHERE (IDAz = " & IDAz & ") AND (ISNULL(Posizione, 0) = 1)) AS derivedtbl_1"
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            Try
                While reader.Read()
                    'Dim vposizione As Integer = reader("Posizione")
                    'Dim vNoCod As Boolean = reader("NoCod")
                    Dim vImposima As Single = reader("Imposima")
                    Dim vImponoma As Single = reader("Imponoma")
                    'vtotoutin = vtotoutin + vsumimporto
                    'If vposizione = 0 Then
                    LBTotinmaganoiva.Text = String.Format("{0:N}", vImposima)
                    'Else
                    LBTotoutmaganoiva.Text = String.Format("{0:N}", vImponoma)
                    'End If
                    LBTottotalenoiva.Text = String.Format("{0:N}", vImposima + vImponoma)
                    
                End While
            Finally
                reader.Close()
            End Try
        End Using
    End Sub
    
    Sub it_RPmaga(Sender As Object, e As RepeaterItemEventArgs)
        If (e.Item.ItemType = ListItemType.Item) Or (e.Item.ItemType = ListItemType.AlternatingItem) Then
            Dim posizione As Integer = DataBinder.Eval(e.Item.DataItem, "posizione")
            If posizione = 0 Then
                CType(e.Item.FindControl("LBposizione"), Label).Text = "In magazzino"
                CType(e.Item.FindControl("LBposizione"), Label).ForeColor = Drawing.Color.Green
            Else
                CType(e.Item.FindControl("LBposizione"), Label).Text = Left(DataBinder.Eval(e.Item.DataItem, "vendicognome").ToString & " " & DataBinder.Eval(e.Item.DataItem, "vendinome").ToString, 20)
                CType(e.Item.FindControl("LBposizione"), Label).ForeColor = Drawing.Color.Red
            End If
            CType(e.Item.FindControl("LbARTcodice"), Label).Text = DataBinder.Eval(e.Item.DataItem, "ARTcodice").ToString
            CType(e.Item.FindControl("Lbcodice"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Codice").ToString
            If DataBinder.Eval(e.Item.DataItem, "nocod") Then
                CType(e.Item.FindControl("Lbelemento"), Label).Text = "(Q.tà:" & DataBinder.Eval(e.Item.DataItem, "qta").ToString & ") " & DataBinder.Eval(e.Item.DataItem, "ELEMENTO").ToString
                CType(e.Item.FindControl("Lbimpo"), Label).Text = String.Format("{0:N}", DataBinder.Eval(e.Item.DataItem, "sumimporto"))
                CType(e.Item.FindControl("Lbivato"), Label).Text = String.Format("{0:N}", DataBinder.Eval(e.Item.DataItem, "sumivato"))
            Else
                CType(e.Item.FindControl("Lbelemento"), Label).Text = DataBinder.Eval(e.Item.DataItem, "ELEMENTO").ToString
                CType(e.Item.FindControl("Lbimpo"), Label).Text = String.Format("{0:N}", DataBinder.Eval(e.Item.DataItem, "Importo"))
                CType(e.Item.FindControl("Lbivato"), Label).Text = String.Format("{0:N}", DataBinder.Eval(e.Item.DataItem, "ivato"))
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



<body>
<script type="text/javascript">
    ojsele = "";

    $(function () {
        $("#divsubmenuvario").css('z-index', '9999')
        $("#divsubmenuvario").mouseover(function () {
            $("#divsubmenuvario").css('display', 'none');
            $('#divsubmenu').css('display', 'block');
            $('#tastovario').addClass('menusubsel');
        });
        $("#divsubmenu").mouseleave(function () {
            $('#tastovario').removeClass('menusubsel');
            $("#divsubmenu").css('display', 'none');
            $('#divsubmenuvario').css('display', 'block');
        });





    });


    function expadiv(clk, oj) {
        if (oj == "divdettot") {
            $("#divdettot").addClass("menusubsel");
        } else {
            $("#divdettot").removeClass("menusubsel");
        }
        if (ojsele != "") {

            $(ojsele).removeClass('gridaavsel');
        };
        ojsele = oj;
        $(ojsele).addClass('gridaavsel');
        //alert(ojsele);

    }

</script>
    <form id="form1" runat="server">
        <div class="page">
        <div class="header">
            <div class="title">
                <h1>
                    SAGWEB <span class="style1" style="font-size: small">ver 3.0</span> - Magazzino
                </h1>
            </div>
        </div>
        <div class="main">
        <div id="divmagafiltri" style="border: 1px solid #C0C0C0; position: absolute; width: 160px; top: 155px; height: 287px">
            <div class="DVTXimpu" style="top:60px; left:0px; width:155px; height:40px;" >posizione&nbsp;<div class="DVTXimpusub" style="top:20px; left:0px;">
                <asp:DropDownList ID="CBfilmaga" runat="server"  AppendDataBoundItems="True">
                    <asp:ListItem Text="Tutto" Value="0"></asp:ListItem>
                    <asp:ListItem Text="Venduto" Value="1"></asp:ListItem>
                    <asp:ListItem Text="In Magazzino" Value="2"></asp:ListItem>
                </asp:DropDownList>
            </div></div>
            <div style="top:145px; left:0px; width:155px; position: absolute;" >
                <div class="tastocartella"  onclick="location.href = 'maga.aspx?filmaga='+ $('#CBfilmaga').val()">Applica</div>
            </div>
        
        </div>
        <div id="divtotali" style="border: 1px solid #C0C0C0; position: absolute; width: 160px; top: 455px; height: 100px">
        <div class="DVTXimpu" style="top:0px; left:0px; width:155px;" >in carico<div class="DVTXimpusub" style="top:0px; left:0px; width:155px; text-align: right;">
            <asp:Label ID="LBTotinmaganoiva" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
        <div class="DVTXimpu" style="top:20px; left:0px; width:155px;" >venduto<div class="DVTXimpusub" style="top:0px; left:0px; width:155px; text-align: right;">
            <asp:Label ID="LBTotoutmaganoiva" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
        <div class="DVTXimpu" style="top:40px; left:0px; width:155px;" >Totale<div class="DVTXimpusub" style="top:0px; left:0px; width:155px; text-align: right;">
            <asp:Label ID="LBTottotalenoiva" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
        <div style="position: absolute; top: 65px">
            <div id="divdettot" class="menusub" onclick="expadiv(1,'divdettot'); FREDmaga.location.href = 'magaFRedit.aspx?act=totali'" >Dettaglio --></div>
        </div>

        </div>
        <div id="divmaga">  
        <div id="Divordgri" style="position:absolute; overflow: auto; top:0px; left:0px; width: 100%; height: 100%;">

            <table cellpadding="3" cellspacing="0" border="1" width="100%" style="border-style:solid; border-width:1px; border-color:black">
                <tr>
                <td align="center" width="60">
                <%If Request.QueryString("ordinamento") = "1" Then%>
                <div style="float: left"><img src="images/fredw.gif" alt="ordina data crescente" /></div><div class="rpbilaordtit" onclick="location.href = 'maga.aspx?ordinamento=2&bfilmaga='+ $('#CBfilmaga').val()">Articolo</div>
                <%ElseIf Request.QueryString("ordinamento") = "2" Then%>
                <div style="float: left"><img src="images/freup.gif" alt="ordina data decrescente" /></div><div class="rpbilaordtit" onclick="location.href = 'maga.aspx?filmaga='+ $('#CBfilmaga').val()">Articolo</div>
                <%Else%>
                <div class="rpbilaordtit" onclick="location.href = 'maga.aspx?ordinamento=1&filmaga='+ $('#CBfilmaga').val()">Articolo</div>
                <%End If%>

                </td>
                <td align="center" width="10">
                <%If Request.QueryString("ordinamento") = "3" Then%>
                <div style="float: left"><img src="images/fredw.gif" alt="ordina data crescente" /></div><div class="rpbilaordtit" onclick="location.href = 'maga.aspx?ordinamento=4&bfilmaga='+ $('#CBfilmaga').val()">codice</div>
                <%ElseIf Request.QueryString("ordinamento") = "4" Then%>
                <div style="float: left"><img src="images/freup.gif" alt="ordina data decrescente" /></div><div class="rpbilaordtit" onclick="location.href = 'maga.aspx?filmaga='+ $('#CBfilmaga').val()">codice</div>
                <%Else%>
                <div class="rpbilaordtit" onclick="location.href = 'maga.aspx?ordinamento=3&filmaga='+ $('#CBfilmaga').val()">codice</div>
                <%End If%>
                </td>
                <td align="center">
                <%If Request.QueryString("ordinamento") = "5" Then%>
                <div style="float: left"><img src="images/fredw.gif" alt="ordina data crescente" /></div><div class="rpbilaordtit" onclick="location.href = 'maga.aspx?ordinamento=6&bfilmaga='+ $('#CBfilmaga').val()">Descrizione</div>
                <%ElseIf Request.QueryString("ordinamento") = "6" Then%>
                <div style="float: left"><img src="images/freup.gif" alt="ordina data decrescente" /></div><div class="rpbilaordtit" onclick="location.href = 'maga.aspx?filmaga='+ $('#CBfilmaga').val()">Descrizione</div>
                <%Else%>
                <div class="rpbilaordtit" onclick="location.href = 'maga.aspx?ordinamento=5&filmaga='+ $('#CBfilmaga').val()">Descrizione</div>
                <%End If%>
                </td>
                <td align="center" width="60">
                <%If Request.QueryString("ordinamento") = "7" Then%>
                <div style="float: left"><img src="images/fredw.gif" alt="ordina data crescente" /></div><div class="rpbilaordtit" onclick="location.href = 'maga.aspx?ordinamento=8&bfilmaga='+ $('#CBfilmaga').val()">importo</div>
                <%ElseIf Request.QueryString("ordinamento") = "8" Then%>
                <div style="float: left"><img src="images/freup.gif" alt="ordina data decrescente" /></div><div class="rpbilaordtit" onclick="location.href = 'maga.aspx?filmaga='+ $('#CBfilmaga').val()">importo</div>
                <%Else%>
                <div class="rpbilaordtit" onclick="location.href = 'maga.aspx?ordinamento=7&filmaga='+ $('#CBfilmaga').val()">importo</div>
                <%End If%>
                </td>
                <td align="center" width="60">
                <%If Request.QueryString("ordinamento") = "9" Then%>
                <div style="float: left"><img src="images/fredw.gif" alt="ordina data crescente" /></div><div class="rpbilaordtit" onclick="location.href = 'maga.aspx?ordinamento=10&bfilmaga='+ $('#CBfilmaga').val()">ivato</div>
                <%ElseIf Request.QueryString("ordinamento") = "10" Then%>
                <div style="float: left"><img src="images/freup.gif" alt="ordina data decrescente" /></div><div class="rpbilaordtit" onclick="location.href = 'maga.aspx?filmaga='+ $('#CBfilmaga').val()">ivato</div>
                <%Else%>
                <div class="rpbilaordtit" onclick="location.href = 'maga.aspx?ordinamento=9&filmaga='+ $('#CBfilmaga').val()">ivato</div>
                <%End If%>
                </td>
                <td align="center" width="80">
                <%If Request.QueryString("ordinamento") = "11" Then%>
                <div style="float: left"><img src="images/fredw.gif" alt="ordina data crescente" /></div><div class="rpbilaordtit" onclick="location.href = 'maga.aspx?ordinamento=12&bfilmaga='+ $('#CBfilmaga').val()">posizione</div>
                <%ElseIf Request.QueryString("ordinamento") = "12" Then%>
                <div style="float: left"><img src="images/freup.gif" alt="ordina data decrescente" /></div><div class="rpbilaordtit" onclick="location.href = 'maga.aspx?filmaga='+ $('#CBfilmaga').val()">posizione</div>
                <%Else%>
                <div class="rpbilaordtit" onclick="location.href = 'maga.aspx?ordinamento=11&filmaga='+ $('#CBfilmaga').val()">posizione</div>
                <%End If%>
                
                </td>
                </tr>
                <asp:Repeater ID="RPmaga" runat="server" OnItemDataBound="it_RPmaga"> 
                <ItemTemplate>
                    <tr id="or<%# DataBinder.Eval(Container.DataItem, "IDmagazzino")%>" class="gridaav" style="font-size: small; cursor: pointer; " onclick="expadiv(1,$(this)); FREDmaga.location.href='magaFRedit.aspx?IDsel=<%# DataBinder.Eval(Container.DataItem, "IDmagazzino")%>&nocod=<%# DataBinder.Eval(Container.DataItem, "nocod")%>&idele=<%# DataBinder.Eval(Container.DataItem, "IDElemento")%>'">
                    <td width="60" ><asp:Label id="LbARTcodice" Text='' Runat="server"/></td>
                    <td width="10" ><asp:Label id="Lbcodice" Text='' Runat="server"/></td>
                    <td ><asp:Label id="Lbelemento" Text='' Runat="server"/></td>
                    <td width="60" style="text-align: right"><asp:Label id="Lbimpo" Text='' Runat="server"/></td>
                    <td width="60" style="text-align: right"><asp:Label id="Lbivato" Text='' Runat="server"/></td>
                    <td width="80" nowrap="nowrap"><asp:Label id="LBposizione" Text='' Runat="server"/></td>
                </tr>
 
                </ItemTemplate>
                </asp:Repeater>
            </table>
        </div>
        </div> 
        
        <div id="diveditmaga">
            <iframe name="FREDmaga" id="FREDmaga" src="magaFRedit.aspx" style="width: 100%; height: 100%;"></iframe>

        
        </div> 





        <!-- #INCLUDE FILE="zincmenu.inc" -->
        </div>
        </div>

    </form>
</body>
</html>
