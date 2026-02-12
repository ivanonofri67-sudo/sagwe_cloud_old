<%@ Import Namespace="System.Data.Common" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SQLClient" %>
<%@ Page Language="VB" Debug="true" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd"><html xmlns="http://www.w3.org/1999/xhtml">
<script runat="server">
Sub Page_Load(ByVal Sender as Object, ByVal E as EventArgs)
        Dim IDc As Integer = Request.QueryString("IDc")
        If ("" & Session("IDAz")) = "" Then
            Response.Redirect("redirect.aspx?target=top&link=menusag.aspx")
        End If
        Dim IDAz As Long = Session("IDAz")
        
        If ("" & Session("ivabase")) = "" Then
            Dim queryStringB As String = "SELECT CodMaga, NumAssistenza, NumOrdine, OrdBanc, Trasferimento, ricarico, PredBanca, PredFina, tipovistafat, tipovistafat2, ivabase FROM Proggressivi WHERE (IDAz = " & IDAz & ")"
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryStringB, connection)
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
        
        Dim clisrc As String = Trim("" & Request.QueryString("clisrc"))
        Dim queryString As String
        If Len(clisrc) = 0 Then
            queryString = "SELECT Cognome, Nome, IDClienti FROM Anagrafico WHERE (IDAz=" & IDAz & ") ORDER BY Cognome, Nome, IDClienti"
        Else
            queryString = "SELECT Cognome, Nome, IDClienti FROM Anagrafico WHERE (IDAz=" & IDAz & ") AND ((Cognome LIKE N'%" & clisrc & "%') OR (Nome LIKE N'%" & clisrc & "%') OR (Rivendi LIKE N'%" & clisrc & "%')) ORDER BY Cognome, Nome, IDClienti"
        End If
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                Repeater1.DataSource = reader
                Repeater1.DataBind()
            End Using
        
            queryString = "SELECT SUM(Scheda.Dare) AS totdare, SUM(Scheda.Impnoiv) AS totimpnoiv, Scheda.IDCliente FROM Scheda LEFT OUTER JOIN Dipendenti ON Scheda.IDDipendente = Dipendenti.IDDipendente GROUP BY Scheda.IDCliente HAVING (Scheda.IDCliente = " & IDc & ")"
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                Try
                    While reader.Read()
                        Dim vtotimpnoiv As Single = reader("totimpnoiv")
                        Dim vtotdare As Single = reader("totdare")
                        CType(FindControl("Lbtotimpnoiv"), Label).Text() = String.Format("{0:N}", vtotimpnoiv)
                        CType(FindControl("Lbtotdare"), Label).Text() = String.Format("{0:N}", vtotdare)
                    End While
                Finally
                    ' Always call Close when done reading.
                    reader.Close()
                End Try
            End Using
            Dim queryString2 As String = "SELECT IDCliente, SUM(Dare) AS totdaavdare, SUM(Avere) AS totdaavavere FROM  (SELECT IDDaAv, IDCliente, Data, Operazione, Descrizione, Dare, Avere, [Data Scadenza], 0 AS OpeFina, IDAz FROM DaAv UNION SELECT IDMovCli, IDCliente, Data, Operazione, Descrizione, 0 AS Expr1, 0 AS Expr2, '01/01/1980' AS Expr3, 0 AS OpeFina, IDAz FROM  MovCli UNION SELECT 0 AS RR, IDCliente, 0 AS Expr1, 1 AS Expr2, 'Totale Ordini' AS Expr4, SUM(Dare) AS SumOfDare, 0 AS Expr3, '01/01/1980' AS Expr5, 0 AS OpeFina, IDAz FROM Scheda GROUP BY IDCliente, IDAz UNION SELECT DaAv_1.IDDaAv, DaAv_1.IDCliente, Protesti.Data, DaAv_1.Operazione + 10 AS Expr1, Protesti.Descrizione, DaAv_1.Avere, 0 AS Expr2, '01/01/1980' AS Expr3, 0 AS OpeFina, DaAv_1.IDAz FROM  DaAv AS DaAv_1 INNER JOIN Protesti ON DaAv_1.IDProt = Protesti.IDProt WHERE (NOT (DaAv_1.IDProt IS NULL)) AND (DaAv_1.IDProt <> 0) UNION SELECT        Finanziamenti.IDFinanziamento, Finanziamenti.IDCliente, Finanziamenti.Data, 11 AS Expr1, Finanziarie.Finanziaria AS Expr2, 0 AS Expr3, CASE WHEN (Finanziamenti.Operazione = 1) THEN Finanziamenti.Importo ELSE 0 END AS Importo, NULL AS Expr5, Finanziamenti.Operazione, Finanziarie.IDAz FROM  Finanziamenti INNER JOIN Finanziarie ON Finanziamenti.IDFinanziaria = Finanziarie.IDFinanziaria GROUP BY Finanziamenti.IDFinanziamento, Finanziamenti.IDCliente, Finanziamenti.Data, Finanziarie.Finanziaria, Finanziamenti.Importo, Finanziamenti.Operazione, Finanziarie.IDAz) AS derivedtbl_1 GROUP BY IDCliente HAVING (IDCliente = " & IDc & ")"
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString2, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                Try
                    While reader.Read()
                        Dim vtotdaavdare As Single = reader("totdaavdare")
                        Dim vtotdaavavere As Single = reader("totdaavavere")

                        CType(FindControl("LbtotdaavDare"), Label).Text() = String.Format("{0:N}", vtotdaavdare)
                        CType(FindControl("LbtotdaavAvere"), Label).Text() = String.Format("{0:N}", vtotdaavavere)
                        CType(FindControl("saldocli"), Label).Text() = String.Format("{0:N}", vtotdaavdare - vtotdaavavere)
                    End While
                Finally
                    reader.Close()
                End Try
            End Using
            Dim retIDord As Long = Request.QueryString("retIDord")


    End Sub

    Protected Sub FormView1_PageIndexChanging(sender As Object, e As System.Web.UI.WebControls.FormViewPageEventArgs)

    End Sub

    Protected Sub Repeater2_ItemCommand(source As Object, e As System.Web.UI.WebControls.RepeaterCommandEventArgs)

    End Sub
    Sub it_SqlDataSource4(Sender As Object, e As RepeaterItemEventArgs)
        If (e.Item.ItemType = ListItemType.Item) Or (e.Item.ItemType = ListItemType.AlternatingItem) Then
            Dim deflinea As String = DataBinder.Eval(e.Item.DataItem, "Operazione").ToString
            Select Case deflinea
                Case "1"
                    deflinea = "Ord.n°" & Right("" & DataBinder.Eval(e.Item.DataItem, "Numero").ToString, 4) & " (" & Left("" & DataBinder.Eval(e.Item.DataItem, "Numero").ToString, 4) & "): " & Left(DataBinder.Eval(e.Item.DataItem, "RifFat").ToString, 20)
                Case "2"
                    deflinea = "Ordin.Assist.n°" & DataBinder.Eval(e.Item.DataItem, "Numero").ToString
                Case "3"
                    deflinea = "Ordin.Annull.n°" & DataBinder.Eval(e.Item.DataItem, "Numero").ToString
            End Select
            CType(e.Item.FindControl("LbDecrizione"), Label).Text = deflinea

            CType(e.Item.FindControl("LbData"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Data").toShortDateString()

            CType(e.Item.FindControl("Lbimpnoiv"), Label).Text = String.Format("{0:N}", DataBinder.Eval(e.Item.DataItem, "impnoiv"))
            CType(e.Item.FindControl("LbDare"), Label).Text = String.Format("{0:N}", DataBinder.Eval(e.Item.DataItem, "Dare"))
        End If
    End Sub
    Sub it_SqlDataSource3(Sender As Object, e As RepeaterItemEventArgs)
        

        If (e.Item.ItemType = ListItemType.Item) Or (e.Item.ItemType = ListItemType.AlternatingItem) Then
            'Dim ADS1 As SqlDataSource = e.Item.FindControl("SqlDataSource3")
            Dim coefimpo As Boolean=True
            Dim deflinea As String = DataBinder.Eval(e.Item.DataItem, "Operazione").ToString
            'If DataBinder.Eval(e.Item.DataItem, "Operazione").ToString = "1" Then
            'CType(e.Item.FindControl("LbDecrizione"), Label).Text = "ADSFSDFSDF"
            'End If
            Select Case deflinea
                Case "1"
                    deflinea = DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "2"
                    deflinea = "Pag.Contanti :" & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "3"
                    deflinea = "Pag.Assegno :" & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "4"
                    deflinea = "Pag.Eff.(" & DataBinder.Eval(e.Item.DataItem, "Data Scadenza").toShortDateString() & ") :" & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "5"
                    deflinea = "Pag.Camb.(" & DataBinder.Eval(e.Item.DataItem, "Data Scadenza").toShortDateString() & ") :" & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "6"
                    deflinea = "Pag.Trat.(" & DataBinder.Eval(e.Item.DataItem, "Data Scadenza").toShortDateString() & ") :" & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "7"
                    deflinea = "Pos :" & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "8"
                    deflinea = "" & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "9"
                    deflinea = "Bolla :" & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "10"
                    deflinea = "Consegna :" & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "11"
                    'deflinea = "Finanziamento :" & mid(rs("Descrizione"),3)
                    'if left(rs("Descrizione"),1)="1" then
                    '	deflinea = deflinea & " (Pagato)"
                    '	coefimpo=1
                    'else
                    '	deflinea = deflinea & " (" & FormatNumber(csng(rs("Dare")),2) & ")"
                    '	coefimpo=0	    
                    'end if
				    
                    deflinea = "Finanziamento :" & Left(DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString, 20)
                    If CLng("0" & DataBinder.Eval(e.Item.DataItem, "OpeFina").ToString()) = 1 Then
                        deflinea = deflinea & " (Pagato)"
                        coefimpo = True
                    Else
                        deflinea = deflinea & " (" & FormatNumber(CSng(DataBinder.Eval(e.Item.DataItem, "Avere").ToString()), 2) & ")"
                        coefimpo = False
                        If CLng("0" & DataBinder.Eval(e.Item.DataItem, "OpeFina").ToString()) = 2 Then
                            deflinea = deflinea & " respinto"
                        End If
                        CType(e.Item.FindControl("LbDecrizione"), Label).Text = 0
                    End If
                Case "12"
                    deflinea = "Ri.Ba. :" & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "13"
                    deflinea = "Prot.Assegno :" & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "14"
                    deflinea = "Prot.Eff.(" & DataBinder.Eval(e.Item.DataItem, "Data Scadenza").toShortDateString() & ") :" & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "15"
                    deflinea = "Prot.Camb.(" & DataBinder.Eval(e.Item.DataItem, "Data Scadenza").toShortDateString() & ") :" & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "16"
                    deflinea = "Prot.Trat.(" & DataBinder.Eval(e.Item.DataItem, "Data Scadenza").toShortDateString() & ") :" & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "18"
                    deflinea = "Bonifico :" & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
		
            End Select
            CType(e.Item.FindControl("LbDecrizione"), Label).Text = deflinea
            If DataBinder.Eval(e.Item.DataItem, "DataPag") < #1/1/1901# Then
                CType(e.Item.FindControl("LbData"), Label).Text = ""
            Else
                CType(e.Item.FindControl("LbData"), Label).Text = DataBinder.Eval(e.Item.DataItem, "DataPag").toShortDateString()
            End If
            CType(e.Item.FindControl("LbDare"), Label).Text = String.Format("{0:N}", DataBinder.Eval(e.Item.DataItem, "Dare"))
            If coefimpo = True Then
                CType(e.Item.FindControl("LbAvere"), Label).Text = String.Format("{0:N}", DataBinder.Eval(e.Item.DataItem, "Avere"))
            Else
                CType(e.Item.FindControl("LbAvere"), Label).Text = "0,00"
            End If
        End If
    End Sub


    Protected Sub ObjectDataSource1_Selecting(sender As Object, e As System.Web.UI.WebControls.ObjectDataSourceSelectingEventArgs)

    End Sub
</script>

<head id="Head1" runat="server">
    <title>Vendite</title>
    
</head>
<link href="style/sito.css" rel="stylesheet" type="text/css" />
<script src="Scripts/jquery-1.9.1.js" type="text/javascript"></script>


<body>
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



        if (getUrlVar("IDc") == "") {
            $("#TCordiblok").css("display", "block");
            $("#TCdaavblok").css("display", "block");

        };
        retIDord = getUrlVar("retIDord");
        if (retIDord > 0) {
            expadiv(1, $("#or" + retIDord));
            FRordi.location.href = 'venditeFRordiedit.aspx?IDord=' + retIDord + '&IDc=' + getUrlVar("IDc") + '&act=editordi&scrtp=' + getUrlVar("scrtp")
        };

        retIDdaav = getUrlVar("retIDdaav");
        if (retIDdaav > 0) {
            retopesel = getUrlVar("retopesel");
            expadiv(3, $("#da" + retIDdaav));
            FRdaav.location.href = 'venditeFRdaav.aspx?IDSel=' + retIDdaav + '&IDc=' + getUrlVar("IDc") + '&opesel=' + retopesel + '&act=editdaav&scrtp=' + getUrlVar("scrtp")
        };

        if (getUrlVar("clisrc") != "") {
            $("#listaclienti").css("border", "1px solid #ff0000;");
            $("#clisrc").css("background-color", "#66ff66");

        };
        scrtp = getUrlVar("scrtp");
        if (scrtp >0) {
            $("#listaclienti").scrollTop(scrtp);
        };
    });
    function listaclisele(oj) {
        //alert(oj)
        $(listaclisel).removeClass("listaclilisel");
        $(oj).addClass("listaclilisel");
        listaclisel = oj;
    }
    function expadiv(clk,oj) {

        if (ojsele != "") {
        
            $(ojsele).removeClass('gridaavsel');
        };
        ojsele = oj;
        $(ojsele).addClass('gridaavsel');
       //alert(ojsele);
        if ((clk==1) || (clk==5)) {
            //alert(clk)
            //$('#diveditordini').css('left', '480px');
            $('#divtabdaav').css('display', 'none');
            $('#diveditordini').css('display', 'block');
            $('#TCordiblok').css('display', 'block');
            $('#Divordgri').css('height', '200px');
            if(clk==1) {
                $('#Divarti').css('display', 'block');
            };
            $('#Divtotmerce').css('display', 'block');
        }
        if (clk == 2) {
            //alert(clk)
            //$('#diveditordini').css('left', '480px');
            $('#diveditordini').css('display', 'none');
            $('#divtabdaav').css('display', 'block');
            $('#TCnewordine').removeClass('tastocartellasel');
            $('#TCfatture').removeClass('tastocartellasel');
            $('#TCDDT').removeClass('tastocartellasel');
            $('#TCordiblok').css('display', 'none');
            $('#Divordgri').css('height', '364px');
            $('#Divarti').css('display', 'none');
            $('#Divtotmerce').css('display', 'none');
        }

        if (clk == 3) {
            //alert(clk)

            $('#divFR').css('display', 'none');
            $('#diveditdaav').css('display', 'block');
            $('#TCdaavblok').css('display', 'block');

        }
        if (clk == 4) {
            //alert(clk)

            $('#diveditdaav').css('display', 'none');
            $('#divFR').css('display', 'block');
            $('#TCnewpaga').removeClass('tastocartellasel');
            $('#TCdaavblok').css('display', 'none');

        }
    }

    function getUrlVar( param_name ) {   
        param_name = param_name.replace(/[\[]/,"\\\[").replace(/[\]]/,"\\\]");   
        var regex = new RegExp( "[\\?&]"+param_name+"=([^&#]*)" );   
        var rMatch = regex.exec( window.location.href );   
        if( rMatch == null ) {   
            return "";   
        } else {   
            return rMatch[1];   
        }   
    }
</script>

<form runat="server">
    <div class="page">
        <div class="header">
            <div class="title">
                <h1>
                    SAGWEB <span class="style1" style="font-size: small">ver 3.0</span> - Vendite
                </h1>
            </div>
        </div>
        <div class="main">



        <div style="left: 170px;top: 0px;width: 160px;height: 22px;border: 1px solid #003366;float: left;position: absolute; vertical-align: top;">
            <input id="clisrc" type="text" maxlength="50" style="width: 100px; background-color: #FFFF99" value="<%= Request.QueryString("clisrc") %>" />
            <input id="buttsrc" type="button" value="Cerca" style="height: 20px; font-size: x-small;" onclick="location.href='vendite.aspx?clisrc=' + $('#clisrc').val();"/>
        </div>
        <div id="listaclienti">
        <asp:Repeater ID="Repeater1" runat="server" EnableTheming="False">
        <ItemTemplate>
            <li class="listaclili <%#Iif(Eval("IDClienti")=Request.QueryString("IDc"),"listaclilisel","") %>" onclick="listaclisele($(this)); location.href='vendite.aspx?IDc=<%# Eval("IDClienti") %>&scrtp=' + $('#listaclienti').scrollTop()"><%# Left(Eval("Cognome") & " " & Eval("Nome"), 21)%></li>
        </ItemTemplate>

        </asp:Repeater>
        </div>
        <div id="divanagraficatit"  onclick="expavendi(1)">
            <asp:Repeater ID="Repeater2" runat="server" DataSourceID="SqlDataSource2" onitemcommand="Repeater2_ItemCommand" EnableTheming="False">
                <ItemTemplate>
                    <div style="font-size: x-large; color: #006600; list-style-type: none;"><%# Eval("Cognome") & " " & Eval("Nome")%></div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
        <div id="divanagrafica">
            <asp:FormView ID="FormView1" runat="server" DataSourceID="SqlDataSource2" 
                CellPadding="4" DataKeyNames="IDClienti" ForeColor="#333333" Width="602px" 
                onpageindexchanging="FormView1_PageIndexChanging">
                <EditItemTemplate>
                <div style="position: relative; float: left; width: 470px;">
                    <div style=" width: 450px;"><div style="width: 80px;float: left; height: 30px;">Nominativo:</div>
                    <asp:TextBox ID="CognomeTextBox" runat="server" Text='<%# Bind("Cognome") %>' MaxLength="50" Columns="50" />
                    <asp:TextBox ID="NomeTextBox" runat="server" Text='<%# Bind("Nome") %>' MaxLength="50" Columns="50" /></div>
                    <div style=" width: 450px;"><div style="width: 80px;float: left;">Indirizzo:</div>
                    <asp:TextBox ID="IndirizzoTextBox" runat="server" Text='<%# Bind("Indirizzo") %>' MaxLength="50" Columns="50" /></div>
                    <div style="width: 300px;float: left;"><div style="width: 80px;float: left;">Citta:</div>
                    <asp:TextBox ID="CittaTextBox" runat="server" Text='<%# Bind("Citta") %>' MaxLength="30" Columns="30" /></div>
                    <div style="width: 85px;float: left;"><div style="width: 40px;float: left;">Prov:</div>
                    <asp:TextBox ID="ProvinciaTextBox" runat="server" Text='<%# Bind("Provincia") %>' MaxLength="2" Columns="1" /></div>
                    <div style=" width: 180px;float: left;"><div style="width: 80px;float: left;">Telefono:</div>
                    <asp:TextBox ID="TelefonoTextBox" runat="server" Text='<%# Bind("Telefono") %>' MaxLength="15" Columns="8" /></div>
                    <div style=" width: 290px;float: left;"><div style="width: 80px;float: left;">Annotazioni:</div>
                    <asp:TextBox ID="AnnotazioniTextBox" runat="server" Text='<%# Bind("Annotazioni") %>' MaxLength="50" Columns="29" /></div>
                 </div>  
                 <div style="position: relative; float: left; width: 100px; top: 30px;" align="right">
                     <asp:Button ID="UpdateButton" runat="server" CausesValidation="True" CommandName="Update" Text="Aggiorna" />
                      <br />
                      <asp:Button ID="UpdateCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Annulla" />
                  </div>
                </EditItemTemplate>
                <EditRowStyle BackColor="#CCCCCC" />
                <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                <InsertItemTemplate>
                <div style="position: relative; float: left; width: 470px;">
                    <div style=" width: 450px;"><div style="width: 80px;float: left; height: 30px;">Nominativo:</div>
                    <asp:TextBox ID="CognomeTextBox" runat="server" Text='<%# Bind("Cognome") %>' MaxLength="50" Columns="50" />
                    <asp:TextBox ID="NomeTextBox" runat="server" Text='<%# Bind("Nome") %>' MaxLength="50" Columns="50" /></div>
                    <div style=" width: 450px;"><div style="width: 80px;float: left;">Indirizzo:</div>
                    <asp:TextBox ID="IndirizzoTextBox" runat="server" Text='<%# Bind("Indirizzo") %>' MaxLength="50" Columns="50" /></div>
                    <div style="width: 300px;float: left;"><div style="width: 80px;float: left;">Citta:</div>
                    <asp:TextBox ID="CittaTextBox" runat="server" Text='<%# Bind("Citta") %>' MaxLength="30" Columns="30" /></div>
                    <div style="width: 85px;float: left;"><div style="width: 40px;float: left;">Prov:</div>
                    <asp:TextBox ID="ProvinciaTextBox" runat="server" Text='<%# Bind("Provincia") %>' MaxLength="2" Columns="1" /></div>
                    <div style=" width: 180px;float: left;"><div style="width: 80px;float: left;">Telefono:</div>
                    <asp:TextBox ID="TelefonoTextBox" runat="server" Text='<%# Bind("Telefono") %>' MaxLength="15" Columns="8" /></div>
                    <div style=" width: 290px;float: left;"><div style="width: 80px;float: left;">Annotazioni:</div>
                    <asp:TextBox ID="AnnotazioniTextBox" runat="server" Text='<%# Bind("Annotazioni") %>' MaxLength="50" Columns="29" /></div>
                  </div>  
                  <div style="position: relative; float: left; width: 100px; top: 30px;" align="right">
                     <asp:Button ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Inserisci" />
                      <br />
                      <asp:Button ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Annulla" />
                  </div>
                </InsertItemTemplate>
                <ItemTemplate>
                    <div style="position: relative; float: left; width: 230px;">
                    Indirizzo :
                    <asp:Label ID="IndirizzoLabel" runat="server" Text='<%# Bind("Indirizzo") %>' />
                    <br />
                    Citta :
                    <asp:Label ID="CittaLabel" runat="server" Text='<%# Bind("Citta") %>' />
                    <br />
                    Provincia :
                    <asp:Label ID="ProvinciaLabel" runat="server" Text='<%# Bind("Provincia") %>' />
                    <br />
                    Telefono :
                    <asp:Label ID="TelefonoLabel" runat="server" Text='<%# Bind("Telefono") %>' />
                    <br />
                    Annotazioni :
                    <asp:Label ID="AnnotazioniLabel" runat="server" 
                        Text='<%# Bind("Annotazioni") %>' />
                    <br />
                    Piva:
                    <asp:Label ID="RivPivaLabel" runat="server" Text='<%# Bind("RivPiva") %>' />
                    </div>
                    <div style="position: relative; float: left; width: 150px; left: 200px; top: 40px;" align="right">
                        <asp:Button ID="EditButton" runat="server" CausesValidation="False" CommandName="Edit" Text="Modifica" Visible="True" />
                        <br />
                        <asp:Button ID="DeleteButton" runat="server" CausesValidation="False" CommandName="Delete" Text="Elimina" ViewStateMode="Inherit" Visible="False" />
                        <br />
                        <asp:Button ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="Nuovo" />
                    </div>
                </ItemTemplate>
                <EmptyDataTemplate>
                    <div style="position: relative; float: left; width: 150px; left: 200px; top: 40px;" align="right">
                        <asp:Button ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="Nuovo" />
                    </div>                    
                </EmptyDataTemplate>
                <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
            </asp:FormView>
        </div>
        <div id="divFR">
        <div style="position: absolute; width: 470px; height: 25px; top: 2px; left: 0px;">
            <div class="tastocartella" id="TCnewordine" onclick="expadiv(5);FRordi.location.href='venditeFRordiedit.aspx?IDord=0&IDc=<% =Request.QueryString("IDc") %>&act=newordi&scrtp=<% =Request.QueryString("scrtp") %>';$(this).addClass('tastocartellasel');">New Ordine</div>
            <div class="tastocartella" id="TCfatture" onclick="expadiv(5);FRordi.location.href='venditeFRfatddt.aspx?IDc=<% =Request.QueryString("IDc") %>&tipdoc=fat&scrtp=<% =Request.QueryString("scrtp") %>';$(this).addClass('tastocartellasel');">Fatture</div>
            <div class="tastocartella" id="TCDDT" onclick="expadiv(5);FRordi.location.href='venditeFRfatddt.aspx?IDc=<% =Request.QueryString("IDc") %>&tipdoc=ddt&scrtp=<% =Request.QueryString("scrtp") %>';$(this).addClass('tastocartellasel');">DDT</div>
        </div>
        <div id="TCordiblok" style="display:none; background:#ffffff; opacity: 0.5; filter: alpha(opacity = 50); position: absolute; width: 460px; height: 25px"></div>
        <div id="Divordgri" style="position:absolute; overflow: auto; top:22px; left:0px; width: 460px; height: 364px;">
        
            <asp:Repeater ID="Repeater4" runat="server" DataSourceID="SqlDataSource4" OnItemDataBound="it_SqlDataSource4">
            <HeaderTemplate>
                <table cellpadding="3" cellspacing="0" border="1" width="100%" style="border-style:solid; border-width:1px; border-color:black">
                    <tr>
                    <td colspan="2"><b>Odini su nominativo</b></td>
                    <td align="center" width="60">imponib.</td>
                    <td align="center" width="60">Totale</td>
                    </tr>
                
            </HeaderTemplate>

            
            <ItemTemplate>
                    <tr id="or<%# DataBinder.Eval(Container.DataItem, "IdRiga") %>" class="gridaav" onclick="expadiv(1,$(this));FRordi.location.href='venditeFRordi.aspx?IDord=<%# DataBinder.Eval(Container.DataItem, "IdRiga") %>&IDc=<% =Request.QueryString("IDc") %>';FRarti.location.href='venditeFRarti.aspx?IDc=<% =Request.QueryString("IDc") %>&IDord=<%# DataBinder.Eval(Container.DataItem, "IdRiga") %>&scrtp=<% =Request.QueryString("scrtp") %>';" >
                    <td width="60"><asp:Label id="LbData" Text='<%# DataBinder.Eval(Container.DataItem, "Data") %>' Runat="server"/></td>
                    <td><asp:Label id="LbDecrizione" Text='<%# DataBinder.Eval(Container.DataItem, "Operazione") %>' Runat="server"/></td>
                    <td align="right"><asp:Label id="Lbimpnoiv" Text='<%# DataBinder.Eval(Container.DataItem, "impnoiv") %>' Runat="server"/></td>
                    <td align="right"><asp:Label id="LbDare" Text='<%# DataBinder.Eval(Container.DataItem, "Dare") %>' Runat="server"/></td>
                    </tr>
            </ItemTemplate>
            <FooterTemplate>
                </table>
            </FooterTemplate>

            </asp:Repeater>
        </div>
        <div id="Divarti" 
                style="border: 1px solid #808080; position:absolute; overflow: hidden; top:224px; left:0px; width: 457px; height: 160px; display: none;">
            <iframe id="FRarti" name="FRarti" runat="server" width="100%" height="100%" src="venditeFRarti.aspx?IDc=0&IDord=0" marginwidth="1" marginheight="1" align="top" border="0" frameborder="0" scrolling="auto"></iframe>

        </div>
        </div>
        <div id="Divtotmerce" style="position:absolute; top:547px; left:0px; width: 100px; height: 20px;border: 1px solid #000000;display:none;" align="right">0,00</div>
        <div id="Divordgridown1" 
                style="position:absolute; top:547px; left:275px; width: 100px; height: 20px;border: 1px solid #000000" 
                align="right">
            <asp:Label id="Lbtotimpnoiv" Text='0,00' Runat="server"/>
        </div>
        <div id="Divordgridown2" 
                style="position:absolute; top:547px; left:377px; width: 100px; height: 20px;border: 1px solid #000000" 
                align="right">
            <asp:Label id="LbtotDare" Text='0,00' Runat="server"/>
        </div>
        <div id="divtabdaav">
        <div style="position: absolute; width: 460px; height: 25px">
            <div class="tastocartella" id="TCnewpaga" onclick="expadiv(3);FRdaav.location.href='venditeFRdaav.aspx?IDsel=0&IDc=<%= Request.QueryString("IDc") %>&opesel=2&act=newdaav&scrtp=<% =Request.QueryString("scrtp") %>';$(this).addClass('tastocartellasel');">New Pagamento</div>
        </div>
        <div id="TCdaavblok" style="display:none; background:#ffffff; opacity: 0.5; filter: alpha(opacity = 50); position: absolute; width: 460px; height: 25px"></div>
        <div id="grid_tabdaav" style="position:absolute; overflow: auto; top:22px; left:0px; width: 460px; height: 364px;">

            <asp:Repeater ID="Repeater3" runat="server" DataSourceID="SqlDataSource3" OnItemDataBound="it_SqlDataSource3">
            <HeaderTemplate>
                <table cellpadding=3 cellspacing=0 border="1" width="100%" style="border-style:solid; border-width:1px; border-color:black">
                    <tr>
                    <td colspan="2"><b>Lista operazioni su nominativo</b></td>
                    <td align="center" width="60">Dare</td>
                    <td align="center" width="60">Avere</td>
                    </tr>
                
            </HeaderTemplate>

            
            <ItemTemplate>
                    <tr id="da<%# DataBinder.Eval(Container.DataItem, "IDDaAv") %>" class="gridaav" onclick="if (<%# DataBinder.Eval(Container.DataItem, "IDDaAv") %>>0) {expadiv(3,$(this)); FRdaav.location.href='venditeFRdaav.aspx?IDsel=<%# DataBinder.Eval(Container.DataItem, "IDDaAv") %>&IDc=<%# Request.QueryString("IDc") %>&opesel=<%# DataBinder.Eval(Container.DataItem, "Operazione") %>&act=editdaav&scrtp=<% =Request.QueryString("scrtp") %>'}">
                    <td width="60"><asp:Label id="LbData" Text='<%# DataBinder.Eval(Container.DataItem, "DataPag") %>' Runat="server"/></td>
                    <td><asp:Label id="LbDecrizione" Text='<%# DataBinder.Eval(Container.DataItem, "Operazione") %>' Runat="server"/></td>
                    <td align="right"><asp:Label id="LbDare" Text='<%# DataBinder.Eval(Container.DataItem, "Dare") %>' Runat="server"/></td>
                    <td align="right"><asp:Label id="LbAvere" Text='<%# DataBinder.Eval(Container.DataItem, "Avere") %>' Runat="server"/></td>
                    
            
                    </tr>
                    
            </ItemTemplate>
            <FooterTemplate>
                </table>
            </FooterTemplate>

            </asp:Repeater>
        </div>
        </div>
        <div id="Divdaavgridown1" style="position:absolute; top:547px; left:480px; width: 200px; height: 20px;border: 1px solid #000000" align="left">
            <asp:Label id="Label1" Text='Saldo Cliente' Runat="server"/>
            <div style="position:absolute;left:100px;top:0px; width: 90px; font-weight: bold;" align="right"><asp:Label id="saldocli" Text='0,00' Runat="server"/></div>
        </div>
        <div id="Divdaavgridown2" style="position:absolute; top:547px; left:750px; width: 100px; height: 20px;border: 1px solid #000000" align="right">
            <asp:Label id="LbtotdaavDare" Text='0,00' Runat="server"/>
        </div>
        <div id="Divdaavgridown3" style="position:absolute; top:547px; left:850px; width: 100px; height: 20px;border: 1px solid #000000" align="right">
            <asp:Label id="LbtotdaavAvere" Text='0,00' Runat="server"/>
        </div>       
        <div id="diveditdaav">
            <div style="background-color: #C0C0C0; position: absolute; width: 60px; height: 20px; top: 0px; left: 417px;cursor: pointer;" onclick="expadiv(4)">&lt; Chiudi</div>
            <div style="position: absolute; top: 20px;">
        	    <iframe name="FRdaav" id="FRdaav" src="venditeFRdaav.aspx" style="width: 475px; height: 363px;"></iframe>
            </div>
        </div>
        <div id="diveditordini">
            <div style="background-color: #C0C0C0; position: absolute; width: 60px; height: 20px; top: 0px; left: 0px;cursor: pointer;" onclick="expadiv(2)">Chiudi &gt;</div>
            <div style="position: absolute; top: 20px;">
        	    <iframe name="FRordi" id="FRordi" src="venditeFRordi.aspx" style="width: 475px; height: 363px;"></iframe>
            </div>
        </div>
        <!-- #INCLUDE FILE="zincmenu.inc" -->

        </div>
        <div style="position: absolute; top: 700px;">


            <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:SagDBConnectionString %>" 
                SelectCommand="SELECT [IDClienti], [Cognome], [Nome], [Indirizzo], [Citta], [Provincia], [Telefono], [Annotazioni], [RivPiva] FROM [Anagrafico] WHERE ([IDClienti] = @IDClienti)" 
                ConflictDetection="CompareAllValues" 
                DeleteCommand="DELETE FROM [Anagrafico] WHERE [IDClienti] = @original_IDClienti AND (([Cognome] = @original_Cognome) OR ([Cognome] IS NULL AND @original_Cognome IS NULL)) AND (([Nome] = @original_Nome) OR ([Nome] IS NULL AND @original_Nome IS NULL)) AND (([Indirizzo] = @original_Indirizzo) OR ([Indirizzo] IS NULL AND @original_Indirizzo IS NULL)) AND (([Citta] = @original_Citta) OR ([Citta] IS NULL AND @original_Citta IS NULL)) AND (([Provincia] = @original_Provincia) OR ([Provincia] IS NULL AND @original_Provincia IS NULL)) AND (([Telefono] = @original_Telefono) OR ([Telefono] IS NULL AND @original_Telefono IS NULL)) AND (([Annotazioni] = @original_Annotazioni) OR ([Annotazioni] IS NULL AND @original_Annotazioni IS NULL)) AND (([RivPiva] = @original_RivPiva) OR ([RivPiva] IS NULL AND @original_RivPiva IS NULL))" 
                InsertCommand="INSERT INTO [Anagrafico] ([Cognome], [Nome], [Indirizzo], [Citta], [Provincia], [Telefono], [Annotazioni], [RivPiva], [IDAz]) VALUES (@Cognome, @Nome, @Indirizzo, @Citta, @Provincia, @Telefono, @Annotazioni, @RivPiva, @IDaz)" 
                OldValuesParameterFormatString="original_{0}" 
                UpdateCommand="UPDATE [Anagrafico] SET [Cognome] = @Cognome, [Nome] = @Nome, [Indirizzo] = @Indirizzo, [Citta] = @Citta, [Provincia] = @Provincia, [Telefono] = @Telefono, [Annotazioni] = @Annotazioni, [RivPiva] = @RivPiva WHERE [IDClienti] = @original_IDClienti AND (([Cognome] = @original_Cognome) OR ([Cognome] IS NULL AND @original_Cognome IS NULL)) AND (([Nome] = @original_Nome) OR ([Nome] IS NULL AND @original_Nome IS NULL)) AND (([Indirizzo] = @original_Indirizzo) OR ([Indirizzo] IS NULL AND @original_Indirizzo IS NULL)) AND (([Citta] = @original_Citta) OR ([Citta] IS NULL AND @original_Citta IS NULL)) AND (([Provincia] = @original_Provincia) OR ([Provincia] IS NULL AND @original_Provincia IS NULL)) AND (([Telefono] = @original_Telefono) OR ([Telefono] IS NULL AND @original_Telefono IS NULL)) AND (([Annotazioni] = @original_Annotazioni) OR ([Annotazioni] IS NULL AND @original_Annotazioni IS NULL)) AND (([RivPiva] = @original_RivPiva) OR ([RivPiva] IS NULL AND @original_RivPiva IS NULL))">
                <DeleteParameters>
                    <asp:Parameter Name="original_IDClienti" Type="Int32" />
                    <asp:Parameter Name="original_Cognome" Type="String" />
                    <asp:Parameter Name="original_Nome" Type="String" />
                    <asp:Parameter Name="original_Indirizzo" Type="String" />
                    <asp:Parameter Name="original_Citta" Type="String" />
                    <asp:Parameter Name="original_Provincia" Type="String" />
                    <asp:Parameter Name="original_Telefono" Type="String" />
                    <asp:Parameter Name="original_Annotazioni" Type="String" />
                    <asp:Parameter Name="original_RivPiva" Type="String" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="Cognome" Type="String" />
                    <asp:Parameter Name="Nome" Type="String" />
                    <asp:Parameter Name="Indirizzo" Type="String" />
                    <asp:Parameter Name="Citta" Type="String" />
                    <asp:Parameter Name="Provincia" Type="String" />
                    <asp:Parameter Name="Telefono" Type="String" />
                    <asp:Parameter Name="Annotazioni" Type="String" />
                    <asp:Parameter Name="RivPiva" Type="String" />
                    <asp:SessionParameter DefaultValue="1" Name="IDAz" SessionField="IDAz" Type="Int32" />
                </InsertParameters>
                <SelectParameters>
                    <asp:QueryStringParameter DefaultValue="0" Name="IDClienti" 
                        QueryStringField="IDc" Type="Int32" />
                </SelectParameters>
                <UpdateParameters>
                    <asp:Parameter Name="Cognome" Type="String" />
                    <asp:Parameter Name="Nome" Type="String" />
                    <asp:Parameter Name="Indirizzo" Type="String" />
                    <asp:Parameter Name="Citta" Type="String" />
                    <asp:Parameter Name="Provincia" Type="String" />
                    <asp:Parameter Name="Telefono" Type="String" />
                    <asp:Parameter Name="Annotazioni" Type="String" />
                    <asp:Parameter Name="RivPiva" Type="String" />
                    <asp:Parameter Name="original_IDClienti" Type="Int32" />
                    <asp:Parameter Name="original_Cognome" Type="String" />
                    <asp:Parameter Name="original_Nome" Type="String" />
                    <asp:Parameter Name="original_Indirizzo" Type="String" />
                    <asp:Parameter Name="original_Citta" Type="String" />
                    <asp:Parameter Name="original_Provincia" Type="String" />
                    <asp:Parameter Name="original_Telefono" Type="String" />
                    <asp:Parameter Name="original_Annotazioni" Type="String" />
                    <asp:Parameter Name="original_RivPiva" Type="String" />
                </UpdateParameters>
            </asp:SqlDataSource>

            <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:SagDBConnectionString %>" 
                    SelectCommand="SELECT IDDaAv, IDCliente, Data AS DataPag, Operazione, Descrizione, Dare, Avere, [Data Scadenza], OpeFina FROM (SELECT IDDaAv, IDCliente, Data, Operazione, Descrizione, Dare, Avere, [Data Scadenza], 0 AS OpeFina, IDAz FROM DaAv UNION SELECT IDMovCli, IDCliente, Data, Operazione, Descrizione, 0 AS Expr1, 0 AS Expr2, '01/01/1980' AS Expr3, 0 AS OpeFina, IDAz FROM MovCli UNION SELECT 0 AS RR, IDCliente, 0 AS Expr1, 1 AS Expr2, 'Totale Ordini' AS Expr4, SUM(Dare) AS SumOfDare, 0 AS Expr3, '01/01/1980' AS Expr5, 0 AS OpeFina, IDAz FROM Scheda GROUP BY IDCliente, IDAz UNION SELECT DaAv_1.IDDaAv, DaAv_1.IDCliente, Protesti.Data, DaAv_1.Operazione + 10 AS Expr1, Protesti.Descrizione, DaAv_1.Avere, 0 AS Expr2, '01/01/1980' AS Expr3, 0 AS OpeFina, DaAv_1.IDAz FROM DaAv AS DaAv_1 INNER JOIN Protesti ON DaAv_1.IDProt = Protesti.IDProt WHERE  (NOT (DaAv_1.IDProt IS NULL)) AND (DaAv_1.IDProt <> 0) UNION SELECT Finanziamenti.IDFinanziamento, Finanziamenti.IDCliente, Finanziamenti.Data, 11 AS Expr1, Finanziarie.Finanziaria AS Expr2, 0 AS Expr3, Finanziamenti.Importo AS Expr4, NULL AS Expr5, Finanziamenti.Operazione, Finanziarie.IDAz FROM Finanziamenti INNER JOIN Finanziarie ON Finanziamenti.IDFinanziaria = Finanziarie.IDFinanziaria GROUP BY Finanziamenti.IDFinanziamento, Finanziamenti.IDCliente, Finanziamenti.Data, Finanziarie.Finanziaria, Finanziamenti.Importo, Finanziamenti.Operazione, Finanziarie.IDAz) AS derivedtbl_1 WHERE (IDCliente = @IDc) ORDER BY DataPag">
                    <SelectParameters>
                        <asp:QueryStringParameter Name="IDc" QueryStringField="IDc" Type="Int16" DefaultValue="0" />
                    </SelectParameters>

            </asp:SqlDataSource>
            <asp:SqlDataSource ID="SqlDataSource4" runat="server" ConnectionString="<%$ ConnectionStrings:SagDBConnectionString %>" 
                    SelectCommand="SELECT Scheda.IDCliente, Scheda.Numero, Scheda.Data, Scheda.Operazione, Scheda.Dare, Scheda.impnoiv, Dipendenti.Dipendente, Scheda.IdRiga, noteriga AS RifFat, noteriga AS BoolRif FROM Scheda LEFT JOIN Dipendenti ON Scheda.IDDipendente = Dipendenti.IDDipendente WHERE (((Scheda.IDCliente)= @IDc )) Order by Data">
                    <SelectParameters>
                        <asp:QueryStringParameter Name="IDc" QueryStringField="IDc" Type="Int16" DefaultValue="0" />
                    </SelectParameters>

            </asp:SqlDataSource>
        </div>
       
    </div>
               

    
</form>
    
</body>

</html>
            