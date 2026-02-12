<%@ Import Namespace="System.Data.Common" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SQLClient" %>
<%@ Page Language="VB" Debug="true" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd"><html xmlns="http://www.w3.org/1999/xhtml">
<script runat="server">
    Sub Page_Load(ByVal Sender As Object, ByVal E As EventArgs)
        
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
            'dataini = "01/" & Right("00" & Month(Now), 2) & "/" & Year(Now)
            dataini = "01/01/" & Year(Now)
            
        End If
        If datafine = "" Then
            'datafine = "" & Date.Now.ToShortDateString()
            datafine = "31/12/" & Year(Now)
        End If
        TXDataini.Text = dataini
        TXDatafine.Text = datafine
        CBordinamento.SelectedValue = ordinamento
        
        
        Dim xxfina As String = ""
        Dim xxfina2 As String = ""
        queryString = "SELECT IDFinanziaria FROM Finanziarie WHERE (PrNo = 1)"
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            Try
                While reader.Read()
                    If xxfina <> "" Then
                        xxfina = xxfina & " OR "
                        xxfina2 = xxfina2 & " OR "
                    End If
                    xxfina = xxfina & "(IDFinanziaria = " & CLng("0" & reader("IDFinanziaria")) & ")"
                    xxfina2 = xxfina2 & "(Finanziamenti.IDFinanziaria = " & CLng("0" & reader("IDFinanziaria")) & ")"
                End While
            Finally
                reader.Close()

            End Try
        End Using
        If xxfina = "" Then
            xxfina = "(IDFinanziaria = 999)"
            xxfina2 = "(Finanziamenti.IDFinanziaria = 999)"
        End If
        
        Dim xxbanca As String = " AND "
        Dim xxbanca2 As String = " AND "
        Dim xxbanca3 As String = ""
        queryString = "SELECT IDBanca FROM Banca WHERE (PrNo = 1)"
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            Try
                While reader.Read()
                    If xxbanca <> " AND " Then
                        xxbanca = xxbanca & " OR "
                        xxbanca2 = xxbanca2 & " OR "
                        xxbanca3 = xxbanca3 & " OR "
                    End If
                    xxbanca = xxbanca & "(Banca.IDBanca = " & CLng("0" & reader("IDBanca")) & ")"
                    xxbanca2 = xxbanca2 & "(IDBanca = " & CLng("0" & reader("IDBanca")) & ")"
                    xxbanca3 = xxbanca3 & "(Banca1.IDBanca = " & CLng("0" & reader("IDBanca")) & ")"
                End While
            Finally
                reader.Close()

            End Try
        End Using
        If xxbanca3 = "" Then
            xxbanca = "AND (Banca.IDBanca = 999)"
            xxbanca2 = "AND (IDBanca = 999)"
            xxbanca3 = "(Banca1.IDBanca = 999)"
        End If
        
        queryString = "SELECT DataPN, OpePN, DescriPN, ImpoPN, Impo2PN, Descri2PN, Descri3PN FROM ( "
        'queryString=queryString & "SELECT ChiusureFiscali.DataChiu AS DataPN, 10 AS OpePN, 'Des' AS DescriPN, ChiusureFiscali.Chiusura AS ImpoPN, PrimaNotaSubQ_1.Impo AS Impo2PN, "
        queryString = queryString & "SELECT ChiusureFiscali.DataChiu AS DataPN, 10 AS OpePN, 'Des' AS DescriPN, ChiusureFiscali.Rep1 + ChiusureFiscali.Rep2 + ChiusureFiscali.Rep3 + ChiusureFiscali.Rep4 AS ImpoPN, PrimaNotaSubQ_1.Impo AS Impo2PN, "
		
        queryString = queryString & "'Des' AS Descri2PN, 'Des' AS Descri3PN FROM ChiusureFiscali LEFT OUTER JOIN "
        queryString = queryString & "(SELECT IDFinanziamento AS Id, Data, SUM(Importo) AS Impo FROM Finanziamenti GROUP BY Data, IDFinanziaria, IDFinanziamento "
        queryString = queryString & "HAVING " & xxfina & ") AS PrimaNotaSubQ_1 ON ChiusureFiscali.DataChiu = PrimaNotaSubQ_1.Data "
        queryString = queryString & "UNION "
        queryString = queryString & "SELECT Finanziamenti.Data, 20 AS Expr1, Finanziarie.Finanziaria AS DescriPN, Finanziamenti.Importo AS ImpoPN, 0 AS Impo2PN, "
        queryString = queryString & "Anagrafico.Cognome AS Descri2PN, 'Des' AS Descri3PN FROM Anagrafico INNER JOIN Finanziamenti INNER JOIN "
        queryString = queryString & "Finanziarie ON Finanziamenti.IDFinanziaria = Finanziarie.IDFinanziaria ON Anagrafico.IDClienti = Finanziamenti.IDCliente "
        queryString = queryString & "WHERE (" & xxfina2 & ") "
        queryString = queryString & "GROUP BY Finanziamenti.Importo, Finanziamenti.Data, Finanziarie.Finanziaria, Anagrafico.Cognome "
        queryString = queryString & "UNION "
        queryString = queryString & "SELECT DaAv.Data AS DataPN, 30 AS OpePN, FatClie1.Intestazione AS DescriPN, DaAv.Avere AS ImpoPN, 0 AS Impo2PN, "
        queryString = queryString & "CAST(FatClie1.Numero AS varchar) AS Descri2PN, CAST(FatClie1.Data AS varchar) AS Descri3PN FROM FatClie1 INNER JOIN DaAv INNER JOIN "
        queryString = queryString & "RelFat ON DaAv.IDDaAv = RelFat.IDDaAv ON FatClie1.IDFat = RelFat.IDFat1 "
        queryString = queryString & "UNION "
        queryString = queryString & "SELECT Banca2.Data, 40 + Banca2.Operazione AS OpePN, Ditte.Ditta + N' : ' + Banca2.Descrizione AS DescriPN, Banca2.Importo AS ImpoPN, "
        queryString = queryString & "0 AS Impo2PN, Banca2.Numero AS Descri2PN, Banca.Banca AS Descri3PN FROM Banca2 "
        queryString = queryString & "INNER JOIN Ditte ON Banca2.IDDitta = Ditte.IDDitta INNER JOIN Banca ON Banca2.IDBanca = Banca.IDBanca "
        queryString = queryString & "WHERE ((Banca2.Estratto = 1) " & xxbanca & ") "
        queryString = queryString & "UNION "
        '	queryString=queryString & "SELECT Data AS DataPN, 50 AS OpePN, Banca AS DescriPN, SommaDiDare AS ImpoPN, SommaDiDare AS Impo2PN, 'Des' AS Descri2PN, "
        '	queryString=queryString & "'Des' AS Descri3PN FROM "
        '	queryString=queryString & "(SELECT     Banca1.Data, SUM(Banca1.Dare) AS SommaDiDare, Banca_1.Banca FROM Banca1 "
        '	queryString=queryString & "INNER JOIN Banca AS Banca_1 ON Banca1.IDBanca = Banca_1.IDBanca "
        '		queryString=queryString & "WHERE (Banca1.Operazione = 4) OR (Banca1.Operazione = 9) "
        '	queryString=queryString & "GROUP BY Banca1.Data, Banca_1.Banca, Banca1.IDBanca "
        '		queryString=queryString & "HAVING " & xxbanca3 & ") AS PrimaNotaSubQ2 "
        queryString = queryString & "SELECT Data AS DataPN, 50 AS OpePN, Banca AS DescriPN, SommaDiDare AS ImpoPN, SommaDiDare AS Impo2PN, 'Des' AS Descri2PN, "
        queryString = queryString & "'Des' AS Descri3PN FROM "
        queryString = queryString & "(SELECT Banca1.Data, SUM(Banca1.Dare) AS SommaDiDare, Banca.Banca FROM Banca1 "
        queryString = queryString & "INNER JOIN Banca ON Banca1.IDBanca = Banca.IDBanca "
        queryString = queryString & "WHERE (Banca1.Operazione = 4) OR (Banca1.Operazione = 9) "
        queryString = queryString & "GROUP BY Banca1.Data, Banca.Banca, Banca1.IDBanca "
        queryString = queryString & "HAVING " & xxbanca3 & ") AS PrimaNotaSubQ2 "
        queryString = queryString & "UNION "
        queryString = queryString & "SELECT Data AS DataPN, 60 AS OpePN, 'Pos' AS DescriPN, Dare AS ImpoPN, 0 AS Impo2PN, 'Des' AS Descri2PN, 'Des' AS Descri3PN "
        queryString = queryString & "FROM Banca1 "
        queryString = queryString & "WHERE ((Operazione = 7) " & xxbanca2 & ") "
        queryString = queryString & "UNION "
        queryString = queryString & "SELECT Data AS DataPN, 70 AS OpePN, 'Prelievo' AS DescriPN, Avere AS ImpoPN, 0 AS Impo2PN, 'Des' AS Descri2PN, 'Des' AS Descri3PN "
        queryString = queryString & "FROM Banca1 "
        queryString = queryString & "WHERE ((Operazione = 5) " & xxbanca2 & ") "
        queryString = queryString & "UNION "
        queryString = queryString & "SELECT Data AS DataPN, 80 AS OpePN, Descrizione AS DescriPN, Dare AS ImpoPN, Avere AS Impo2PN, 'Des' AS Descri2PN, 'Des' AS Descri3PN "
        queryString = queryString & "FROM Banca1 "
        queryString = queryString & "WHERE ((Operazione = 11) " & xxbanca2 & ") "
		
        queryString = queryString & ") AS PrimaNota "
        queryString = queryString & "WHERE (DataPN BETWEEN '" & DateForSQL(dataini) & "' AND '" & DateForSQL(datafine) & "') "
        queryString = queryString & "ORDER BY DataPN "
        
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            catlist.DataSource = reader
            catlist.DataBind()
        End Using
        
        
        
    End Sub
    
    
    Sub it_catlist(Sender As Object, e As RepeaterItemEventArgs)

        If (e.Item.ItemType = ListItemType.Item) Or (e.Item.ItemType = ListItemType.AlternatingItem) Then
      
            
            Dim vDescriPN As String = ""
            Dim DataPN As Date = DataBinder.Eval(e.Item.DataItem, "DataPN").toShortDateString()
            Dim OpePN As Integer = CLng("0" & DataBinder.Eval(e.Item.DataItem, "OpePN"))
            Dim DescriPN As String = DataBinder.Eval(e.Item.DataItem, "DescriPN").ToString
            Dim ImpoPN As Single = CSng("0" & DataBinder.Eval(e.Item.DataItem, "ImpoPN"))
            Dim Impo2PN As Single = CSng("0" & DataBinder.Eval(e.Item.DataItem, "Impo2PN"))
            Dim Descri2PN As String = DataBinder.Eval(e.Item.DataItem, "Descri2PN").ToString
            Dim Descri3PN As String = DataBinder.Eval(e.Item.DataItem, "Descri3PN").ToString
            If OpePN = 10 Then
                CType(e.Item.FindControl("LbData"), Label).Text = DataPN
                vDescriPN = "Incasso corrispettivi € " & FormatNumber(ImpoPN, 2)
                If Impo2PN > 0 Then
                    vDescriPN = vDescriPN & " - € " & FormatNumber(Impo2PN, 2)
                End If
                CType(e.Item.FindControl("LbDescri"), Label).Text = vDescriPN
                CType(e.Item.FindControl("LbEntcassa"), Label).Text = FormatNumber(ImpoPN - Impo2PN, 2)
                CType(e.Item.FindControl("LbUsccassa"), Label).Text = "0,00"
                CType(e.Item.FindControl("LbEntbanca"), Label).Text = "0,00"
                CType(e.Item.FindControl("LbUscbanca"), Label).Text = "0,00"

            End If
            If OpePN = 20 Then
                CType(e.Item.FindControl("LbData"), Label).Text = DataPN
                CType(e.Item.FindControl("LbDescri"), Label).Text = "Incasso Finanziamento " & DescriPN & " : " & Descri2PN
                CType(e.Item.FindControl("LbEntcassa"), Label).Text = FormatNumber(ImpoPN, 2)
                CType(e.Item.FindControl("LbUsccassa"), Label).Text = "0,00"
                CType(e.Item.FindControl("LbEntbanca"), Label).Text = "0,00"
                CType(e.Item.FindControl("LbUscbanca"), Label).Text = "0,00"
            End If
            If OpePN = 30 Then
                CType(e.Item.FindControl("LbData"), Label).Text = DataPN
                CType(e.Item.FindControl("LbDescri"), Label).Text = "Incasso Fat. " & DescriPN & " n°" & Descri2PN & " del " & CDate(Descri3PN)
                CType(e.Item.FindControl("LbEntcassa"), Label).Text = FormatNumber(ImpoPN, 2)
                CType(e.Item.FindControl("LbUsccassa"), Label).Text = "0,00"
                CType(e.Item.FindControl("LbEntbanca"), Label).Text = "0,00"
                CType(e.Item.FindControl("LbUscbanca"), Label).Text = "0,00"
            End If
            If OpePN > 39 And OpePN < 50 Then
                CType(e.Item.FindControl("LbData"), Label).Text = DataPN
                vDescriPN = "Pagata Fat. " & DescriPN
                If OpePN - 40 = 1 Then
                    vDescriPN = vDescriPN & " A/B n°" & Descri2PN
                Else
                    If OpePN - 40 = 2 Then
                        vDescriPN = vDescriPN & " Ri.Ba."
                    Else
                        vDescriPN = vDescriPN & " Bonifico"
                    End If
                End If
                CType(e.Item.FindControl("LbDescri"), Label).Text = vDescriPN & " " & Descri3PN
                CType(e.Item.FindControl("LbEntcassa"), Label).Text = "0,00"
                CType(e.Item.FindControl("LbUsccassa"), Label).Text = "0,00"
                CType(e.Item.FindControl("LbEntbanca"), Label).Text = "0,00"
                CType(e.Item.FindControl("LbUscbanca"), Label).Text = FormatNumber(ImpoPN, 2)
            End If

	
            If OpePN = 50 Then
                CType(e.Item.FindControl("LbData"), Label).Text = DataPN
                CType(e.Item.FindControl("LbDescri"), Label).Text = "Versamento : " & DescriPN
                CType(e.Item.FindControl("LbEntcassa"), Label).Text = "0,00"
                CType(e.Item.FindControl("LbUsccassa"), Label).Text = FormatNumber(ImpoPN, 2)
                CType(e.Item.FindControl("LbEntbanca"), Label).Text = FormatNumber(ImpoPN, 2)
                CType(e.Item.FindControl("LbUscbanca"), Label).Text = "0,00"
            End If
            If OpePN = 60 Then
                CType(e.Item.FindControl("LbData"), Label).Text = DataPN
                CType(e.Item.FindControl("LbDescri"), Label).Text = "Pos"
                CType(e.Item.FindControl("LbEntcassa"), Label).Text = "0,00"
                CType(e.Item.FindControl("LbUsccassa"), Label).Text = FormatNumber(ImpoPN, 2)
                CType(e.Item.FindControl("LbEntbanca"), Label).Text = FormatNumber(ImpoPN, 2)
                CType(e.Item.FindControl("LbUscbanca"), Label).Text = "0,00"
            End If
            If OpePN = 70 Then
                CType(e.Item.FindControl("LbData"), Label).Text = DataPN
                CType(e.Item.FindControl("LbDescri"), Label).Text = "Prelievo"
                CType(e.Item.FindControl("LbEntcassa"), Label).Text = FormatNumber(ImpoPN, 2)
                CType(e.Item.FindControl("LbUsccassa"), Label).Text = "0,00"
                CType(e.Item.FindControl("LbEntbanca"), Label).Text = "0,00"
                CType(e.Item.FindControl("LbUscbanca"), Label).Text = FormatNumber(ImpoPN, 2)
            End If
            If OpePN = 80 Then
                CType(e.Item.FindControl("LbData"), Label).Text = DataPN
                CType(e.Item.FindControl("LbDescri"), Label).Text = "Prelievo"
                CType(e.Item.FindControl("LbEntcassa"), Label).Text = "0,00"
                CType(e.Item.FindControl("LbUsccassa"), Label).Text = "0,00"
                CType(e.Item.FindControl("LbEntbanca"), Label).Text = FormatNumber(ImpoPN, 2)
                CType(e.Item.FindControl("LbUscbanca"), Label).Text = FormatNumber(Impo2PN, 2)
            End If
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
    idmemFT = "";
    idfatdel = 0;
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
                    SAGWEB <span class="style1" style="font-size: small">ver 3.0</span> - Report Prima Nota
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
                    <asp:ListItem Text="Intestazione (Cresc.)" Value="3"></asp:ListItem>
                    <asp:ListItem Text="Intestazione (Decr.)" Value="4"></asp:ListItem>
                    <asp:ListItem Text="Importo (Cresc.)" Value="5"></asp:ListItem>
                    <asp:ListItem Text="Importo (Decr.)" Value="6"></asp:ListItem>
                </asp:DropDownList>
             </div></div>
             <div class="DVTXimpu" style="top:100px; left:0px; width:155px;" >all<div class="DVTXimpusub" style="left:60px;"><asp:CheckBox id="Chmark" runat="server" /></div></div>

            <div style="top:125px; left:0px; width:155px; position: absolute;" >
                <div class="tastocartella"  onclick="location.href = 'repprinota.aspx?dataini=' + $('#TXDataini').val() + '&datafine='+ $('#TXDatafine').val() + '&ordinamento='+ $('#CBordinamento').val() + '&Chmark=' + $('#Chmark').is(':checked')">Applica</div>
            </div>
            <div style="top:195px; left:0px; width:155px; position: absolute;" >
                <div class="tastocartella"  onclick="FREDflash.location.href='PDFprianota.aspx?dataini=' + $('#TXDataini').val() + '&datafine='+ $('#TXDatafine').val() ">Stampa</div>
            </div>
            <div style="top:155px; left:0px; width:155px; position: absolute; display:none;" >
            <iframe name="FREDflash" id="FREDflash" src="" style="width: 100px; height: 50px;"></iframe>
            </div>
            
        </div>

        <div id="divtotali" style="border: 1px solid #C0C0C0; position: absolute; width: 160px; top: 455px; height: 100px">
        <div class="DVTXimpu" style="top:0px; left:0px; width:155px;" >Imponibile<div class="DVTXimpusub" style="top:0px; left:0px; width:155px; text-align: right;">
            <asp:Label ID="LBTotimponibile" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
        <div class="DVTXimpu" style="top:20px; left:0px; width:155px;" >Iva<div class="DVTXimpusub" style="top:0px; left:0px; width:155px; text-align: right;">
            <asp:Label ID="LBTotiva" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
        <div class="DVTXimpu" style="top:40px; left:0px; width:155px;" >Totale<div class="DVTXimpusub" style="top:0px; left:0px; width:155px; text-align: right;">
            <asp:Label ID="LBTotivato" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
        
        </div>
        <div id="divreport" style="height: 555px">  
            <div id="editfatt" style="position:absolute; overflow: auto; top:0px; left:0px; width: 460px; height: 235px; display: none;">
		        <iframe name="FReditfat" src="venditeFRfatddtsub1.aspx?actfat=&IDc=0&IDOrd=0&IDfat=0" marginwidth="1" marginheight="1"  frameborder="0" width="100%" height="230" scrolling="no"></iframe>
            </div>
            <div id="divlisfatddt" style="position:absolute; overflow: auto; top:0px; left:0px; width: 780px; height: 550px">
                <table cellpadding="3" cellspacing="0" border="1" width="100%" style="border-style:solid; border-width:1px; border-color:black">
                <tr >
                    <td width="60" style="text-align: Center">Data</td>
                    <td style="text-align: Center">Descrizione</td>
                    <td width="60" style="text-align: Center">Entrate Cassa</td>
                    <td width="60" style="text-align: Center">Uscite Cassa</td>
                    <td width="60" style="text-align: Center">Entrate Banca</td>
                    <td width="60" style="text-align: Center">Uscite Banca</td>
                </tr>
                <asp:Repeater ID="catlist" runat="server" OnItemDataBound="it_catlist">
                <ItemTemplate>

                <tr class="grifatddt"  onclick="overtrFT(this.id);">
                    <td width="60" height="40" style="vertical-align: top"><asp:Label id="LbData" Text='' Runat="server"/></td>
                    <td style="vertical-align: top"><asp:Label id="LbDescri" Text='' Runat="server"/></td>
                    <td width="60" style="text-align: right; vertical-align: bottom;"><asp:Label id="LbEntcassa" Text='' Runat="server"/></td>
                    <td width="60" style="text-align: right; vertical-align: bottom;"><asp:Label id="LbUsccassa" Text='' Runat="server"/></td>
                    <td width="60" style="text-align: right; vertical-align: bottom;"><asp:Label id="LbEntbanca" Text='' Runat="server"/></td>
                    <td width="60" style="text-align: right; vertical-align: bottom;"><asp:Label id="LbUscbanca" Text='' Runat="server"/></td>
                    
                    
                  
                </tr>
                
                
                </ItemTemplate>
                </asp:Repeater>
                </table>
            </div>


        </div> 


        <!-- #INCLUDE FILE="zincmenu.inc" -->
        </div></div>
    </form>
</body>
</html>
