<%@ Import Namespace="System.Data.Common" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SQLClient" %>
<%@ Page Language="VB" Debug="true" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd"><html xmlns="http://www.w3.org/1999/xhtml">
<script runat="server">
    Sub Page_Load(ByVal Sender As Object, ByVal E As EventArgs)
        Dim IDD As Long = CLng("0" & Request.QueryString("IDD"))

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
        Dim dataini As String = Request.QueryString("dataini")
        Dim datafine As String = Request.QueryString("datafine")
        Dim ordinamento As Integer = CInt("0" & Request.QueryString("ordinamento"))
        If ordinamento = 0 Then
            ordinamento = 1
        End If
        If dataini = "" Then
            'dataini = "01/01/1980"
            dataini = "01/" & Right("00" & Month(Now), 2) & "/" & Year(Now)
            
        End If
        If datafine = "" Then
            datafine = "" & Date.Now.ToShortDateString()
            
        End If
        TXDataini.Text = dataini
        TXDatafine.Text = datafine
        CBordinamento.SelectedValue = ordinamento
        Dim filtxt As String = ""
        Select Case ordinamento
            Case 1
                filtxt = filtxt & " ORDER BY Scheda.Data "
            Case 2
                filtxt = filtxt & " ORDER BY Scheda.Data DESC "
            Case 3
                filtxt = filtxt & " ORDER BY Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.Rivendi "
            Case 4
                filtxt = filtxt & " ORDER BY Anagrafico.Cognome DESC, Anagrafico.Nome DESC, Anagrafico.Rivendi DESC "
            Case 5
                filtxt = filtxt & " ORDER BY Scheda.Dare "
            Case 6
                filtxt = filtxt & " ORDER BY Scheda.Dare DESC "
        End Select
        queryString = "SELECT Scheda.IdRiga, Scheda.Numero, Scheda.Data,  Anagrafico.Cognome, Anagrafico.nome, Anagrafico.Rivendi,  { fn IFNULL(Scheda.Dare, 0) } AS Dare, { fn IFNULL(Scheda.impnoiv, 0) } AS impnoiv,  ISNULL(SUM(Merce.Importo), 0) AS Costo,  ISNULL(SUM(Merce.ivato), 0) AS Cosiva FROM ((Scheda INNER JOIN Anagrafico ON Scheda.IDCliente = Anagrafico.IDClienti) LEFT JOIN Merce ON Scheda.IdRiga = Merce.IDOrdine) WHERE ((Anagrafico.IDAz = " & IDAz & ")) GROUP BY Scheda.IdRiga, Scheda.Numero, Scheda.Data,  Anagrafico.Cognome, Anagrafico.nome, Anagrafico.Rivendi, Scheda.Dare, Scheda.impnoiv, Scheda.Operazione, Scheda.Genere HAVING (((Scheda.Data) Between '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND ((Scheda.Operazione)=1) ) " & filtxt
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            RPreport.DataSource = reader
            RPreport.DataBind()
        End Using
        'queryString = "SELECT ISNULL(SUM(Scheda.Dare), 0) AS totdare, ISNULL(SUM(Scheda.Impnoiv), 0) AS totnoiv, ISNULL(SUM(Merce.Importo), 0) AS totcosto, ISNULL(SUM(Merce.ivato), 0) AS totcosiva FROM Scheda INNER JOIN Anagrafico ON Scheda.IDCliente = Anagrafico.IDClienti LEFT OUTER JOIN Merce ON Scheda.IdRiga = Merce.IDOrdine WHERE (Anagrafico.IDAz = " & IDAz & ") and ((Scheda.Data) Between '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND (Scheda.Operazione)=1  "
        queryString = "SELECT ISNULL(SUM(Scheda.Dare), 0) AS totdare, ISNULL(SUM(Scheda.Impnoiv), 0) AS totnoiv, ISNULL(SUM(derivedtbl_1.Importo), 0) AS totcosto, ISNULL(SUM(derivedtbl_1.ivato), 0) AS totcosiva FROM  Scheda INNER JOIN Anagrafico ON Scheda.IDCliente = Anagrafico.IDClienti LEFT OUTER JOIN (SELECT IDOrdine, SUM(Importo) AS Importo, SUM(ivato) AS ivato FROM Merce AS Merce_1 GROUP BY IDOrdine) AS derivedtbl_1 ON Scheda.IdRiga = derivedtbl_1.IDOrdine WHERE (Anagrafico.IDAz = " & IDAz & ") and ((Scheda.Data) Between '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND (Scheda.Operazione)=1 "
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            Try
                While reader.Read()
                    Dim vtotdare As Single = CSng(reader("totdare"))
                    Dim vtotnoiv As Single = CSng(reader("totnoiv"))
                    Dim vtotcosto As Single = CSng(reader("totcosto"))
                    Dim vtotcosiva As Single = CSng(reader("totcosiva"))
                    Dim vtot5 As Single = 0
                    Dim vtot6 As Single = 0
                    Dim strtot5 As String = ""
                    Dim strtot6 As String = ""
                    If vtotcosto <> 0 Then
                        vtot5 = ((vtotnoiv / vtotcosto) - 1) * 100
                        If vtot5 > 999 Then
                            vtot5 = 0
                            strtot5 = "~"
                        End If
                    End If
                    If vtotnoiv <> 0 Then
                        vtot6 = ((vtotnoiv - vtotcosto) / (vtotnoiv)) * 100
                        If vtot6 > 999 Then
                            vtot6 = 0
                            strtot6 = "~"
                        End If
                    End If
                    CType(FindControl("LBTotveniva"), Label).Text = String.Format("{0:N}", vtotdare)
                    CType(FindControl("LBTotcosiva"), Label).Text = String.Format("{0:N}", vtotcosiva)
                    CType(FindControl("LBTotivato"), Label).Text = String.Format("{0:N}", vtotdare - vtotcosiva)
                    CType(FindControl("LBTotvennoiva"), Label).Text = String.Format("{0:N}", vtotnoiv)
                    CType(FindControl("LBTotcosnoiva"), Label).Text = String.Format("{0:N}", vtotcosto)
                    CType(FindControl("LBTotnoivato"), Label).Text = String.Format("{0:N}", vtotnoiv - vtotcosto)
                    CType(FindControl("LBivaven"), Label).Text = String.Format("{0:N}", vtotdare - vtotnoiv)
                    CType(FindControl("LBivacos"), Label).Text = String.Format("{0:N}", vtotcosiva - vtotcosto)
                    CType(FindControl("LBiva"), Label).Text = String.Format("{0:N}", (vtotdare - vtotnoiv) - (vtotcosiva - vtotcosto))
                    CType(FindControl("LBricacq"), Label).Text = String.Format("{0:N}", vtot5) & strtot5 & "%"
                    CType(FindControl("LBricven"), Label).Text = String.Format("{0:N}", vtot6) & strtot6 & "%"

                End While
            Finally
                reader.Close()
            End Try
        End Using
        
        
        
    End Sub

    Sub it_RPreport(Sender As Object, e As RepeaterItemEventArgs)
        If (e.Item.ItemType = ListItemType.Item) Or (e.Item.ItemType = ListItemType.AlternatingItem) Then
            
            CType(e.Item.FindControl("LbData"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Data").toShortDateString()
            CType(e.Item.FindControl("LbCliente"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Cognome").ToString & " " & DataBinder.Eval(e.Item.DataItem, "Nome").ToString & DataBinder.Eval(e.Item.DataItem, "Rivendi").ToString & " (" & DataBinder.Eval(e.Item.DataItem, "Numero").ToString & ")"
            
            Dim txcosto As Single = CSng(DataBinder.Eval(e.Item.DataItem, "costo"))
            Dim txcosiva As Single = CSng(DataBinder.Eval(e.Item.DataItem, "cosiva"))
            Dim txdare As Single = CSng(DataBinder.Eval(e.Item.DataItem, "dare"))
            Dim tximpnoiv As Single = CSng(DataBinder.Eval(e.Item.DataItem, "impnoiv"))
            Dim RicAcq As Single = 0
            Dim RicVen As Single = 0
            If txcosto = 0 Or txdare = 0 Then
                RicAcq = 0
                RicVen = 0
            Else
                RicAcq = ((tximpnoiv / txcosto) - 1) * 100
                RicVen = ((tximpnoiv - txcosto) / (tximpnoiv)) * 100
            End If
            
            CType(e.Item.FindControl("Lbimpo"), Label).Text = String.Format("{0:N}", txdare)
            CType(e.Item.FindControl("Lbnoiva"), Label).Text = String.Format("{0:N}", tximpnoiv)
            CType(e.Item.FindControl("LbCosto"), Label).Text = String.Format("{0:N}", txcosto)
            CType(e.Item.FindControl("LbCostonoiva"), Label).Text = String.Format("{0:N}", txcosiva)
            
            CType(e.Item.FindControl("Lbricacq"), Label).Text = String.Format("{0:N}", RicAcq) & "%"
            CType(e.Item.FindControl("Lbricven"), Label).Text = String.Format("{0:N}", RicVen) & "%"
            
                  
            
            'If txcosto = 0 Then
            '   xvRicAcq = 100
            'Else
            'xvRicAcq = RicAcq - vricarico
            'If xvRicAcq > 100 Then
            '    xvRicAcq = 100
            ' End If
            '  If xvRicAcq < -95 Then
            'xvRicAcq = -95
            '   End If
            'End If
            'vbarricimp = Int(xvRicAcq / 2) + 50

            
        End If
        
    End Sub
    Function DateForSQL(data As Date) As String
        DateForSQL = Year(data) & Right("00" & Month(data), 2) & Right("00" & Day(data), 2)
    End Function
</script>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<link href="style/sito.css" rel="stylesheet" type="text/css" />
<link href="style/south-street/jquery-ui-1.10.2.custom.css" rel="stylesheet">
<script src="Scripts/jquery-1.9.1.js" type="text/javascript"></script>
<script src="Scripts/jquery-ui-1.10.3.custom.js" type="text/javascript"></script>
<script src="Scripts/jquery.ui.datepicker-it.js" type="text/javascript"></script>



<script type="text/javascript">
    listaclisel = "";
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

        $("#<%= TXDataini.ClientID %>").datepicker();
        $("#<%= TXDatafine.ClientID %>").datepicker();


    });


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
<body>
    <form id="form1" runat="server">
    <div class="page">
        <div class="header">
            <div class="title">
                <h1>
                    SAGWEB <span class="style1" style="font-size: small">ver 3.0</span> - Report Vendite
                </h1>
            </div>
        </div>

        <div class="main">

        <div id="divmagafiltri" style="border: 1px solid #C0C0C0; position: absolute; width: 160px; top: 155px; height: 287px">Filtro
            <div class="DVTXimpu" style="top:20px; left:0px; width:155px;" >Data inizio<div class="DVTXimpusub" style="left:60px;"><asp:TextBox ID="TXDataini" runat="server" Text="" MaxLength="8" Width="70"></asp:TextBox></div></div>
            <div class="DVTXimpu" style="top:40px; left:0px; width:155px;" >Data fine<div class="DVTXimpusub" style="left:60px;"><asp:TextBox ID="TXDatafine" runat="server" Text="" MaxLength="8" Width="70"></asp:TextBox></div></div>
            <div class="DVTXimpu" style="top:60px; left:0px; width:155px; height:40px;" >Ordinamento&nbsp;<div class="DVTXimpusub" style="top:20px; left:0px;">
                <asp:DropDownList ID="CBordinamento" runat="server"  AppendDataBoundItems="True">
                    <asp:ListItem Text="Data (Cresc.)" Value="1"></asp:ListItem>
                    <asp:ListItem Text="Data (Decr.)" Value="2"></asp:ListItem>
                    <asp:ListItem Text="Cliente (Cresc.)" Value="3"></asp:ListItem>
                    <asp:ListItem Text="Cliente (Decr.)" Value="4"></asp:ListItem>
                    <asp:ListItem Text="Importo (Cresc.)" Value="5"></asp:ListItem>
                    <asp:ListItem Text="Importo (Decr.)" Value="6"></asp:ListItem>
                </asp:DropDownList>
             </div></div>

            <div style="top:105px; left:0px; width:155px; position: absolute;" >
                <div class="tastocartella"  onclick="location.href = 'repvendite.aspx?dataini=' + $('#TXDataini').val() + '&datafine='+ $('#TXDatafine').val() + '&ordinamento='+ $('#CBordinamento').val()">Applica</div>
            </div>

        </div>

        <div id="divtotali" style="border: 1px solid #C0C0C0; position: absolute; width: 950px; top: 455px; height: 100px">
        <div class="DVTXimpu" style="top:0px; left:0px; width:205px;" >Venduto ivato<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBTotveniva" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
        <div class="DVTXimpu" style="top:20px; left:0px; width:205px;" >Costo ivato<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBTotcosiva" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
        <div class="DVTXimpu" style="top:40px; left:0px; width:205px;" >Totale ivato<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBTotivato" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
        
        <div class="DVTXimpu" style="top:0px; left:210px; width:205px;" >Venduto imponib.<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBTotvennoiva" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
        <div class="DVTXimpu" style="top:20px; left:210px; width:205px;" >Costo imponib.<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBTotcosnoiva" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
        <div class="DVTXimpu" style="top:40px; left:210px; width:205px;" >Totale imponib.<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBTotnoivato" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
        
        <div class="DVTXimpu" style="top:0px; left:420px; width:205px;" >IVA Venduto<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBivaven" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
        <div class="DVTXimpu" style="top:20px; left:420px; width:205px;" >IVA Costo<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBivacos" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
        <div class="DVTXimpu" style="top:40px; left:420px; width:205px;" >IVA Totale<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBiva" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
        
        <div class="DVTXimpu" style="top:0px; left:630px; width:205px;" >Ricarico da acquisto<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBricacq" runat="server" Text="0,00%" ForeColor="Black"></asp:Label></div></div>
        <div class="DVTXimpu" style="top:20px; left:630px; width:205px;" >Ricarico da venduto<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBricven" runat="server" Text="0,00%" ForeColor="Black"></asp:Label></div></div>

        </div>
        <div id="divreport">  
        <div id="Divordgri" style="position:absolute; overflow: auto; top:0px; left:0px; width: 100%; height: 100%;">

            <table cellpadding="3" cellspacing="0" border="1" width="100%" style="border-style:solid; border-width:1px; border-color:black">
                <tr>
                <td align="center" width="60">Data</td>
                <td align="center">Cliente</td>
                <td align="center" width="60">importo</td>
                <td align="center" width="60">Imponibile</td>
                <td align="center" width="60">Costo senza Iva</td>
                <td align="center" width="60">Costo ivato</td>
                <td align="center" width="20">Ricarico Acquisto</td>
                <td align="center" width="20">Ricarico Vendita</td>
                <td align="center" width="80">stato su ricarico base :</td>

                </tr>
                <asp:Repeater ID="RPreport" runat="server" OnItemDataBound="it_RPreport"> 
                <ItemTemplate>
                    <tr id="or<%# DataBinder.Eval(Container.DataItem, "IdRiga")%>" class="gridaav" style="font-size: small; cursor: pointer; " onclick="expadiv(1,$(this));">
                    <td width="60" ><asp:Label id="LbData" Text='' Runat="server"/></td>
                    <td ><asp:Label id="LbCliente" Text='' Runat="server"/></td>
                    <td width="60" style="text-align: right"><asp:Label id="Lbimpo" Text='' Runat="server"/></td>
                    <td width="60" style="text-align: right"><asp:Label id="Lbnoiva" Text='' Runat="server"/></td>
                    <td width="60" style="text-align: right"><asp:Label id="LbCosto" Text='' Runat="server"/></td>
                    <td width="60" style="text-align: right"><asp:Label id="LbCostonoiva" Text='' Runat="server"/></td>
                    <td width="20" style="text-align: right"><asp:Label id="Lbricacq" Text='' Runat="server"/></td>
                    <td width="20" style="text-align: right"><asp:Label id="Lbricven" Text='' Runat="server"/></td>
                    <td width="80" nowrap="nowrap"><asp:Label id="Lbricbase" Text='' Runat="server"/></td>
                </tr>
 
                </ItemTemplate>
                </asp:Repeater>
            </table>
        </div>
        </div> 


        <!-- #INCLUDE FILE="zincmenu.inc" -->
        </div>
    </div>
    </form>
</body>
</html>
