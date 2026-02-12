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
        
        queryString = "SELECT Ditta FROM Ditte WHERE (IDDitta = " & IDD & ")"
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            Try
                While reader.Read()
                    CType(FindControl("LBDitta"), Label).Text() = reader("Ditta").ToString
                End While
            Finally
                ' Always call Close when done reading.
                reader.Close()
            End Try
        End Using
        Dim clisrc As String = Trim("" & Request.QueryString("clisrc"))
        If Len(clisrc) = 0 Then
            queryString = "SELECT Ditte.IDDitta, Ditte.Ditta FROM Ditte WHERE (IDAz=" & IDAz & ") ORDER BY Ditte.Ditta"
        Else
            queryString = "SELECT Ditte.IDDitta, Ditte.Ditta FROM Ditte WHERE (IDAz=" & IDAz & ") AND (Ditta LIKE N'%" & clisrc & "%') ORDER BY Ditte.Ditta"
        End If
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            Repeater1.DataSource = reader
            Repeater1.DataBind()
        End Using
        
        queryString = "SELECT Fatture.Data, Fatture.NumeroFat, Fatture.Descrizione, Fatture.Importo AS Dare, 0 AS Avere, Fatture.IDMastro, Fatture.IDDitta, 0 AS Operazione, Fatture.Data AS DataEmissione, Null AS Numero,1 as Estratto,Fatture.Mark "
        queryString = queryString & "FROM Fatture WHERE (((Fatture.IDDitta)=" & IDD & ")) "
        queryString = queryString & "UNION SELECT Banca2.Data, Null AS Expr1, Banca2.Descrizione, 0 AS Expr2, Banca2.Importo, Banca2.IDBanca2, Banca2.IDDitta, Banca2.Operazione, Banca2.DataEmissione, Banca2.Numero,Banca2.Estratto,Banca2.Mark "
        queryString = queryString & "FROM Banca2 WHERE (((Banca2.IDDitta)=" & IDD & ")) "
        queryString = queryString & "UNION SELECT Mastro.Data, Null AS Expr1, Mastro.Descrizione, Mastro.Dare, Mastro.Avere, Mastro.IDMastro, Mastro.IDDitta, Mastro.Operazione, Null AS DataEmissione, Null AS Numero,1 as Estratto,Mastro.Mark "
        queryString = queryString & "FROM Mastro WHERE (((Mastro.IDDitta)=" & IDD & ")) "
        queryString = queryString & "UNION SELECT MIN(CesDitte.Data) AS FirstOfData, NULL AS Expr1, MIN(CesDitte.Descrizione) AS FirstOfDescrizione, 0 AS Expr2, SUM(DaAv.Avere) "
        queryString = queryString & "AS SumOfAvere, CesDitte.IDCesDit, CesDitte.IDDitta AS FirstOfIDDitta, 6 AS Operazione, NULL AS DataEmissione, NULL AS Numero, "
        queryString = queryString & "1 AS Estratto, CesDitte.Mark AS Mark FROM DaAv INNER JOIN CesDitte ON DaAv.IDCesDit = CesDitte.IDCesDit GROUP BY CesDitte.IDCesDit, CesDitte.IDDitta, CesDitte.Mark "
        queryString = queryString & "UNION SELECT Protesti.Data, Null AS Expr1, Protesti.Descrizione, Sum(DaAv.Avere) AS Imp, 0 AS Avere, Protesti.IDProt, Protesti.IDDitta, 12 AS Operazione, Null AS DataEmissione, Null AS Numero, 1 AS Estratto, Protesti.Mark "
        queryString = queryString & "FROM Protesti INNER JOIN DaAv ON Protesti.IDProt = DaAv.IDProt WHERE (((Protesti.IDDitta)=" & IDD & ")) "
        queryString = queryString & "GROUP BY Protesti.Data, Protesti.Descrizione, Protesti.IDProt, Protesti.IDDitta, Protesti.Mark"
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            RPforni.DataSource = reader
            RPforni.DataBind()
        End Using
        queryString = "SELECT { fn IFNULL(SUM(Dare), 0) } AS Totdare, { fn IFNULL(SUM(Avere), 0) } AS Totavere FROM (" & queryString & ") AS derivedtbl_1"
        Dim totavere2 As Single = 0
        Dim totdare As Single = 0
        Dim totavere As Single = 0
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            Try
                While reader.Read()
                    totdare = CSng(reader("Totdare"))
                    totavere = CSng(reader("Totavere"))
                End While
            Finally
                reader.Close()
            End Try
        End Using
        queryString = queryString & " WHERE (Estratto <> 0)"
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            Try
                While reader.Read()
                    totavere2 = CSng(reader("Totavere"))
                End While
            Finally
                reader.Close()
            End Try
        End Using
        CType(FindControl("Lbtoteffettivo"), Label).Text = String.Format("{0:N}", totdare - totavere2)
        CType(FindControl("Lbtotdare"), Label).Text = String.Format("{0:N}", totdare)
        CType(FindControl("Lbtotavere"), Label).Text = String.Format("{0:N}", totavere)
        CType(FindControl("Lbtotforni"), Label).Text = String.Format("{0:N}", totdare - totavere)
        
        
    End Sub
    Protected Sub FormView1_PageIndexChanging(sender As Object, e As System.Web.UI.WebControls.FormViewPageEventArgs)

    End Sub

    Protected Sub FormView1_PageIndexChanging1(sender As Object, e As System.Web.UI.WebControls.FormViewPageEventArgs)

    End Sub
    Sub On_InsertedSQL1(ByVal sender As Object, ByVal e As SqlDataSourceStatusEventArgs)
        Dim queryString As String
        Dim Mmax As Long
        queryString = "SELECT MAX(IDDitta) AS Mmax FROM Ditte"
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            Try
                While reader.Read()
                    Mmax = reader("Mmax")
                End While
            Finally
                ' Always call Close when done reading.
                reader.Close()
            End Try
        End Using
        Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("forni.aspx?IDD=" & Mmax & "&scrtp=" & Request.QueryString("scrtp")), "&", "~"), "?", "|"))

        
    End Sub
    Sub it_RPforni(Sender As Object, e As RepeaterItemEventArgs)
        If (e.Item.ItemType = ListItemType.Item) Or (e.Item.ItemType = ListItemType.AlternatingItem) Then
            Dim deflinea As String = DataBinder.Eval(e.Item.DataItem, "Operazione").ToString
            Select Case deflinea

                Case "0"
                    deflinea = "Fatt.n°" & DataBinder.Eval(e.Item.DataItem, "NumeroFat").ToString & " : " & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "1"
                    deflinea = "Ass.n°" & DataBinder.Eval(e.Item.DataItem, "Numero").ToString & " (" & DataBinder.Eval(e.Item.DataItem, "DataEmissione").toShortDateString() & "): " & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "2"
                    deflinea = "RiBa" & " (" & DataBinder.Eval(e.Item.DataItem, "DataEmissione").toShortDateString() & "): " & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "3"
                    deflinea = "Bonifico : " & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "6"
                    deflinea = "Cessioni : " & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "7"
                    deflinea = "Contanti : " & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "8"
                    deflinea = DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "12"
                    deflinea = "Cess.Prot. : " & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
            End Select
            CType(e.Item.FindControl("LbDescri"), Label).Text = deflinea

            CType(e.Item.FindControl("LbData"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Data").toShortDateString()

            CType(e.Item.FindControl("LbDare"), Label).Text = String.Format("{0:N}", DataBinder.Eval(e.Item.DataItem, "Dare"))
            CType(e.Item.FindControl("LbAvere"), Label).Text = String.Format("{0:N}", DataBinder.Eval(e.Item.DataItem, "Avere"))
        End If
    End Sub
</script>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Fornitori</title>
    
</head>
<link href="style/sito.css" rel="stylesheet" type="text/css" />
<script src="Scripts/jquery-1.9.1.js" type="text/javascript"></script>



<body>
<script type="text/javascript">
    listaclisel = "";
    ojsele = "";
    ojsele2 = 0;
    IDmastroAdd = 0;
    totdare = 0;
    totavere = 0;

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


        retIDfat = getUrlVar("retIDfat");
        retope = getUrlVar("retope");
        if (retIDfat > 0) {
            expadiv(1, $("#or" + retope + "-" + retIDfat));
            FREDfoni.location.href = 'foniFRedit.aspx?IDfat=' + retIDfat + '&IDD=' + getUrlVar("IDD") + "&opesel=" + retope + "&scrtp=" + getUrlVar("scrtp")
        };
        
        if (getUrlVar("clisrc") != "") {
            $("#listaclienti").css("border", "1px solid #ff0000;");
            $("#clisrc").css("background-color", "#66ff66");

        };
        scrtp = getUrlVar("scrtp");
        if (scrtp > 0) {
            $("#listaclienti").scrollTop(scrtp);
        };
    });
    function listaclisele(oj) {
        //alert(oj)
        $(listaclisel).removeClass("listaclilisel");
        $(oj).addClass("listaclilisel");
        listaclisel = oj;
    }


    function expadiv(clk, oj) {
        if (ojsele != "") {
            $(ojsele).removeClass('gridaavsel');
        };
        ojsele = oj;
        $(ojsele).addClass('gridaavsel');
    }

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

    <form id="form1" runat="server">
    <div class="page">
        <div class="header">
            <div class="title">
                <h1>
                    SAGWEB <span class="style1" style="font-size: small">ver 3.0</span> - Fornitori
                </h1>
            </div>
        </div>
        <div class="main">
            <div style="left: 170px;top: 0px;width: 160px;height: 22px;border: 1px solid #003366;float: left;position: absolute; vertical-align: top;">
                <input id="clisrc" type="text" maxlength="50" style="width: 100px; background-color: #FFFF99" value="<%= Request.QueryString("clisrc") %>" />
                <input id="buttsrc" type="button" value="Cerca" style="height: 20px; font-size: x-small;" onclick="location.href='forni.aspx?clisrc=' + $('#clisrc').val();"/>
            </div>
            <div id="listaclienti">
                <asp:Repeater ID="Repeater1" runat="server"  EnableTheming="False">
                <ItemTemplate>
                    <li class="listaclili <%#Iif(Eval("IDDitta")=Request.QueryString("IDD"),"listaclilisel","") %>" onclick="listaclisele($(this)); location.href='forni.aspx?IDD=<%# Eval("IDDitta") %>&scrtp=' + $('#listaclienti').scrollTop()"><%# Left(Eval("Ditta"), 21)%></li>
                </ItemTemplate>
                </asp:Repeater>
            </div>
            <div id="divanagraficatit"  style="cursor: pointer;" onclick="location.href='forni.aspx?IDD=<%= Request.QueryString("IDD") %>'">

                    <div style="font-size: x-large; color: #006600; list-style-type: none; text-indent: 5px; "><asp:Label ID="LBDitta" runat="server" Text='' /></div>

            </div>

        <div id="divanagrafica">
            <asp:FormView ID="FormView1" runat="server" CellPadding="4" 
                DataKeyNames="IDDitta" DataSourceID="SqlDataSource1" ForeColor="#333333" 
                Width="602px" onpageindexchanging="FormView1_PageIndexChanging1">
                <EditItemTemplate>
                <div style="position: relative; float: left; width: 450px; height:117px;">
                    <asp:Label ID="IDDittaLabel1" runat="server" Text='<%# Eval("IDDitta") %>' Visible="False" />
                    <div style="position: absolute;width: 450px; top:0px;"><div style="width: 60px; height: 30px;float: left;">Ditta:</div>
                    <asp:TextBox ID="DittaTextBox" runat="server" Text='<%# Bind("Ditta") %>' MaxLength="30" Columns="30" /></div>
                    <div style="position: absolute; width: 450px; top:23px;"><div style="width: 60px;height: 30px;float: left;">Indirizzo:</div>
                    <asp:TextBox ID="IndirizzoTextBox" runat="server" Text='<%# Bind("Indirizzo") %>' MaxLength="30" Columns="30" /></div>
                    <div style="position: absolute; width: 450px; top:46px;"><div style="width: 60px; height: 30px;float: left;">Città:</div>
                    <asp:TextBox ID="CittaTextBox" runat="server" Text='<%# Bind("Citta") %>' MaxLength="25" Columns="30" /></div>
                    <div style="position: absolute; width: 450px; top:69px;"><div style="width: 60px;float: left; height: 30px;">CF:</div>
                    <asp:TextBox ID="CodFiscTextBox" runat="server" Text='<%# Bind("CodFisc") %>' MaxLength="16" Columns="16" /></div>
                    <div style="position: absolute; left:200px; width:450px; top:69px;"><div style="width: 40px;float: left; height: 30px;">P:IVA:</div>
                    <asp:TextBox ID="PIVATextBox" runat="server" Text='<%# Bind("PIVA") %>' MaxLength="11" Columns="11" /></div>
                    <div style="position: absolute; width: 450px; top:92px;"><div style="width: 60px;float: left; height: 30px;">Tel1:</div>
                    <asp:TextBox ID="Telef1TextBox" runat="server" Text='<%# Bind("Telef1") %>' MaxLength="11" Columns="11" /></div>
                    <div style="position: absolute; width: 450px; left:170px; top:92px;"><div style="width: 40px;float: left; height: 30px;">Tel2:</div>
                    <asp:TextBox ID="Telef2TextBox" runat="server" Text='<%# Bind("Telef2") %>' MaxLength="11" Columns="11" /></div>
                    <div style="position: absolute; width: 450px;left:320px; top:92px;"><div style="width: 40px;float: left; height: 30px;">Fax:</div>
                    <asp:TextBox ID="FaxTextBox" runat="server" Text='<%# Bind("Fax") %>' MaxLength="11" Columns="11" /></div>
                    <div style="position: absolute; width: 450px;left:320px; top:0px;"><div style="width: 40px;float: left; height: 30px;">Tipo:</div>
                    <asp:DropDownList ID="CBTipoTextBox" runat="server" DataSourceID="SQLgenerefat" DataTextField="Genere" DataValueField="IdFatGenere" SelectedValue='<%# Bind("Tipo") %>' ></asp:DropDownList></div>
 
                </div>  
                 <div style="position: absolute; left: 500px; width: 100px; top: 10px;" align="center">
                      <div style="color: #008000; text-align: center;">Modifica anagrafica</div>
                      <asp:Button ID="UpdateButton" runat="server" CausesValidation="True" CommandName="Update" Text="Aggiorna" />
                      <br />
                      <asp:Button ID="UpdateCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Annulla" />
                </div>
                </EditItemTemplate>
                <EditRowStyle BackColor="#CCCCCC" />
                <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                <InsertItemTemplate>
                <div style="position: relative; float: left; width: 450px; height:117px;">
                    <div style="position: absolute;width: 450px; top:0px;"><div style="width: 60px; height: 30px;float: left;">Ditta:</div>
                    <asp:TextBox ID="DittaTextBox" runat="server" Text='<%# Bind("Ditta") %>' MaxLength="30" Columns="30" /></div>
                    <div style="position: absolute; width: 450px; top:23px;"><div style="width: 60px;height: 30px;float: left;">Indirizzo:</div>
                    <asp:TextBox ID="IndirizzoTextBox" runat="server" Text='<%# Bind("Indirizzo") %>' MaxLength="30" Columns="30" /></div>
                    <div style="position: absolute; width: 450px; top:46px;"><div style="width: 60px; height: 30px;float: left;">Città:</div>
                    <asp:TextBox ID="CittaTextBox" runat="server" Text='<%# Bind("Citta") %>' MaxLength="25" Columns="30" /></div>
                    <div style="position: absolute; width: 450px; top:69px;"><div style="width: 60px;float: left; height: 30px;">CF:</div>
                    <asp:TextBox ID="CodFiscTextBox" runat="server" Text='<%# Bind("CodFisc") %>' MaxLength="16" Columns="16" /></div>
                    <div style="position: absolute; left:200px; width:450px; top:69px;"><div style="width: 40px;float: left; height: 30px;">P.IVA:</div>
                    <asp:TextBox ID="PIVATextBox" runat="server" Text='<%# Bind("PIVA") %>' MaxLength="11" Columns="11" /></div>
                    <div style="position: absolute; width: 450px; top:92px;"><div style="width: 60px;float: left; height: 30px;">Tel1:</div>
                    <asp:TextBox ID="Telef1TextBox" runat="server" Text='<%# Bind("Telef1") %>' MaxLength="11" Columns="11" /></div>
                    <div style="position: absolute; width: 450px; left:170px; top:92px;"><div style="width: 40px;float: left; height: 30px;">Tel2:</div>
                    <asp:TextBox ID="Telef2TextBox" runat="server" Text='<%# Bind("Telef2") %>' MaxLength="11" Columns="11" /></div>
                    <div style="position: absolute; width: 450px;left:320px; top:92px;"><div style="width: 40px;float: left; height: 30px;">Fax:</div>
                    <asp:TextBox ID="FaxTextBox" runat="server" Text='<%# Bind("Fax") %>' MaxLength="11" Columns="11" /></div>
                    
                    <div style="position: absolute; width: 450px;left:320px; top:0px;"><div style="width: 40px;float: left; height: 30px;">Tipo:</div>
                    <asp:DropDownList ID="CBTipoTextBox" runat="server" DataSourceID="SQLgenerefat" DataTextField="Genere" DataValueField="IdFatGenere" SelectedValue='<%# Bind("Tipo") %>' ></asp:DropDownList></div>
                </div>  
                <div style="position: absolute; left: 500px; width: 100px; top: 10px;" align="center">
                      <div style="color: #FF0000; text-align: center;">Nuovo Inserimento</div>
                      <asp:Button ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Inserisci" />
                      <br />
                      <asp:Button ID="UpdateCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Annulla" />
                </div>
                </InsertItemTemplate>
                <emptydatatemplate>
                <div style="position: relative; float: left; width: 450px; height:117px;">
                    
                    <div style="position: absolute;  width: 150px; left: 450px; top: 40px;" align="center">

                    <asp:Button ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="Nuovo" Visible="True" />

                </div></div>
                </emptydatatemplate>
                <ItemTemplate>
                <div style="position: relative; float: left; width: 450px; height:117px;">
                    <div style="position: absolute; width: 450px; top:0px;"><div style="width: 60px;height: 30px;float: left;">Indirizzo:</div>
                    <asp:Label ID="IndirizzoLabel" runat="server" Text='<%# Bind("Indirizzo") %>' /></div>
                    <div style="position: absolute; width: 450px; top:23px;"><div style="width: 60px; height: 30px;float: left;">Città:</div>
                    <asp:Label ID="CittaLabel" runat="server" Text='<%# Bind("Citta") %>' /></div>
                    <div style="position: absolute; width: 450px; top:46px;"><div style="width: 60px;float: left; height: 30px;">CF:</div>
                    <asp:Label ID="CodFiscLabel" runat="server" Text='<%# Bind("CodFisc") %>' /></div>
                    <div style="position: absolute; left:200px; width:450px; top:46px;"><div style="width: 40px;float: left; height: 30px;">P.IVA:</div>
                    <asp:Label ID="PIVALabel" runat="server" Text='<%# Bind("PIVA") %>' /></div>
                    <div style="position: absolute; width: 450px; top:69px;"><div style="width: 60px;float: left; height: 30px;">Tel1:</div>
                    <asp:Label ID="Telef1Label" runat="server" Text='<%# Bind("Telef1") %>' /></div>
                    <div style="position: absolute; width: 450px; left:170px; top:69px;"><div style="width: 40px;float: left; height: 30px;">Tel2:</div>
                    <asp:Label ID="Telef2Label" runat="server" Text='<%# Bind("Telef2") %>' /></div>
                    <div style="position: absolute; width: 450px;left:320px; top:69px;"><div style="width: 40px;float: left; height: 30px;">Fax:</div>
                    <asp:Label ID="FaxLabel" runat="server" Text='<%# Bind("Fax") %>' /></div>
                    <div style="position: absolute; width: 450px;left:320px; top:0px;"><div style="width: 40px;float: left; height: 30px;">Tipo:</div>
                    <asp:Label ID="tipoLabel" runat="server" Text='<%# Bind("Genere") %>' /></div>
                    
                    <div style="position: absolute;  width: 150px; left: 450px; top: 40px;" align="center">
                    
                    <asp:Button ID="EditButton" runat="server" CausesValidation="False" CommandName="Edit" Text="Modifica" Visible="True" />
                    <br />
                    <asp:Button ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="Nuovo" Visible="True" />

                </div></div>
                </ItemTemplate>
                <PagerStyle BackColor="#2461BF" ForeColor="White" HorizontalAlign="Center" />
                <RowStyle BackColor="#EFF3FB" />
            </asp:FormView>

            

        </div>
        <div id="divFRfor">  
          <div id="Divordgri" style="position:absolute; overflow: auto; top:0px; left:0px; width: 460px; height: 364px;">

            <table cellpadding="3" cellspacing="0" border="1" width="100%" style="border-style:solid; border-width:1px; border-color:black">
                <tr>
                <td align="center" width="60">Data</td>
                <td align="center">Descrizione</td>
                <td align="center" width="60">Dare</td>
                <td align="center" width="60">Avere</td>
                </tr>
                <asp:Repeater ID="RPforni" runat="server" OnItemDataBound="it_RPforni"> 
                <ItemTemplate>
                    <tr id="or<%# DataBinder.Eval(Container.DataItem, "Operazione")%>-<%# DataBinder.Eval(Container.DataItem, "IDMastro") %>" class="gridaav" style="font-size: small; cursor: pointer; " onclick="expadiv(1,$(this));FREDfoni.location.href='foniFRedit.aspx?IDD=<%= request.querystring("IDD") %>&IDFat=<%# DataBinder.Eval(Container.DataItem, "IDMastro")%>&opesel=<%# DataBinder.Eval(Container.DataItem, "Operazione")%>&scrtp=<% =Request.QueryString("scrtp") %>';IDmastroAdd=<%# DataBinder.Eval(Container.DataItem, "IDMastro")%>; ">
                    <td width="60" ><asp:Label id="LbData" Text='' Runat="server"/></td>
                    <td ><asp:Label id="LbDescri" Text='' Runat="server"/></td>
                    <td width="60" style="text-align: right"><asp:Label id="LbDare" Text='' Runat="server"/></td>
                    <td width="60" style="text-align: right"><asp:Label id="LbAvere" Text='' Runat="server"/></td>
                </tr>
 
                </ItemTemplate>
                </asp:Repeater>
            </table>
          </div>
        </div>  
        <div  style="position:absolute; top:537px; left:0px; width: 100px; height: 32px; border: 1px solid #000000; background-color: #CCCCCC; text-indent: 3px;" align="center">Saldo effetivo da C/C</div>
        <div  style="position:absolute; top:537px; left:100px; width: 70px; height: 32px;border: 1px solid #000000; background-color: #CCCCCC; text-indent: 3px;" align="center">
            <asp:Label id="Lbtoteffettivo" Text='0,00' Runat="server"/>
        </div>
        <div  style="position:absolute; top:537px; left:250px; width: 70px; height: 32px; border: 1px solid #000000; background-color: #CCCCCC; text-indent: 3px;" align="center">Totali e Saldo</div>
        <div  style="position:absolute; top:537px; left:320px; width: 70px; height: 16px;border: 1px solid #000000; background-color: #CCCCCC; text-indent: 3px;" align="center">
            <asp:Label id="Lbtotdare" Text='0,00' Runat="server"/>
        </div>
        <div style="position:absolute; top:537px; left:390px; width: 70px; height: 16px;border: 1px solid #000000; background-color: #CCCCCC; text-indent: 3px;" align="center">
            <asp:Label id="Lbtotavere" Text='0,00' Runat="server"/>
        </div>
        <div style="position:absolute; top:553px; left:320px; width: 140px; height: 16px;border: 1px solid #000000; background-color: #CCCCCC; text-indent: 3px;" align="center">
            <asp:Label id="Lbtotforni" Text='0,00' Runat="server"/>
        </div>
        <% If CLng("0" & Request.QueryString("IDD")) > 0 Then%>
        <div id="diveditforni">
            <div style="position: absolute; width: 460px; height: 25px">
            <div class="tastocartella" id="TCnewfat" onclick="FREDfoni.location.href='foniFRedit.aspx?IDFat=0&IDD=<%= Request.QueryString("IDD") %>&act=newfat&opesel=0&scrtp=<% =Request.QueryString("scrtp") %>';$(this).addClass('tastocartellasel');">New Fattura</div>
            <div class="tastocartella" id="TCnewpaga" onclick="FREDfoni.location.href='foniFRedit.aspx?IDFat=0&IDD=<%= Request.QueryString("IDD") %>&act=newdaav&opesel=7&scrtp=<% =Request.QueryString("scrtp") %>';$(this).addClass('tastocartellasel');">New Pagamento</div>
            </div>
            <div style="position: absolute; top: 20px;">
        	    <iframe name="FREDfoni" id="FREDfoni" src="foniFRedit.aspx?scrtp=<% =Request.QueryString("scrtp") %>" style="width: 475px; height: 363px;"></iframe>
            </div>
        </div>
        <%End if %>
        <!-- #INCLUDE FILE="zincmenu.inc" -->
        </div>
        <div style="position: absolute; top: 700px;">
            <asp:SqlDataSource ID="SQLgenerefat" runat="server" 
                ConnectionString="<%$ ConnectionStrings:SagDBConnectionString %>" 
                SelectCommand="SELECT [IdFatGenere], [Genere] FROM [FatGenere] WHERE ([IDAz] = @IDAz)">
                <SelectParameters>
                    <asp:SessionParameter DefaultValue="1" Name="IDAz" SessionField="IDAz" 
                        Type="Int32" />
                </SelectParameters>
            </asp:SqlDataSource>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                ConflictDetection="CompareAllValues" 
                ConnectionString="<%$ ConnectionStrings:SagDBConnectionString %>" 
                DeleteCommand="DELETE FROM [Ditte] WHERE [IDDitta] = @original_IDDitta AND (([Ditta] = @original_Ditta) OR ([Ditta] IS NULL AND @original_Ditta IS NULL)) AND (([Indirizzo] = @original_Indirizzo) OR ([Indirizzo] IS NULL AND @original_Indirizzo IS NULL)) AND (([Citta] = @original_Citta) OR ([Citta] IS NULL AND @original_Citta IS NULL)) AND (([CodFisc] = @original_CodFisc) OR ([CodFisc] IS NULL AND @original_CodFisc IS NULL)) AND (([PIVA] = @original_PIVA) OR ([PIVA] IS NULL AND @original_PIVA IS NULL)) AND (([Telef1] = @original_Telef1) OR ([Telef1] IS NULL AND @original_Telef1 IS NULL)) AND (([Telef2] = @original_Telef2) OR ([Telef2] IS NULL AND @original_Telef2 IS NULL)) AND (([Fax] = @original_Fax) OR ([Fax] IS NULL AND @original_Fax IS NULL))" 
                InsertCommand="INSERT INTO [Ditte] ([Ditta], [Indirizzo], [Citta], [CodFisc], [PIVA], [Telef1], [Telef2], [Fax], [Tipo], [IDAz]) VALUES (@Ditta, @Indirizzo, @Citta, @CodFisc, @PIVA, @Telef1, @Telef2, @Fax, @Tipo, @IDAz)" 
                OldValuesParameterFormatString="original_{0}" 
                SelectCommand="SELECT Ditte.IDDitta, Ditte.Ditta, Ditte.Indirizzo, Ditte.Citta, Ditte.CodFisc, Ditte.PIVA, Ditte.Telef1, Ditte.Telef2, Ditte.Fax, { fn IFNULL(Ditte.Tipo, 0) } AS Tipo, FatGenere.Genere FROM Ditte LEFT OUTER JOIN FatGenere ON Ditte.Tipo = FatGenere.IdFatGenere WHERE  (Ditte.IDDitta = @IDDitta) AND (Ditte.IDAz = @IDAz)" 
                UpdateCommand="UPDATE [Ditte] SET [Ditta] = @Ditta, [Indirizzo] = @Indirizzo, [Citta] = @Citta, [CodFisc] = @CodFisc, [PIVA] = @PIVA, [Telef1] = @Telef1, [Telef2] = @Telef2, [Fax] = @Fax, [Tipo] = @Tipo WHERE [IDDitta] = @original_IDDitta AND (([Ditta] = @original_Ditta) OR ([Ditta] IS NULL AND @original_Ditta IS NULL)) AND (([Indirizzo] = @original_Indirizzo) OR ([Indirizzo] IS NULL AND @original_Indirizzo IS NULL)) AND (([Citta] = @original_Citta) OR ([Citta] IS NULL AND @original_Citta IS NULL)) AND (([CodFisc] = @original_CodFisc) OR ([CodFisc] IS NULL AND @original_CodFisc IS NULL)) AND (([PIVA] = @original_PIVA) OR ([PIVA] IS NULL AND @original_PIVA IS NULL)) AND (([Telef1] = @original_Telef1) OR ([Telef1] IS NULL AND @original_Telef1 IS NULL)) AND (([Telef2] = @original_Telef2) OR ([Telef2] IS NULL AND @original_Telef2 IS NULL)) AND (([Fax] = @original_Fax) OR ([Fax] IS NULL AND @original_Fax IS NULL))"
                OnInserted ="On_InsertedSQL1">

                <DeleteParameters>
                    <asp:Parameter Name="original_IDDitta" Type="Int32" />
                    <asp:Parameter Name="original_Ditta" Type="String" />
                    <asp:Parameter Name="original_Indirizzo" Type="String" />
                    <asp:Parameter Name="original_Citta" Type="String" />
                    <asp:Parameter Name="original_CodFisc" Type="String" />
                    <asp:Parameter Name="original_PIVA" Type="String" />
                    <asp:Parameter Name="original_Telef1" Type="String" />
                    <asp:Parameter Name="original_Telef2" Type="String" />
                    <asp:Parameter Name="original_Fax" Type="String" />
                    <asp:Parameter Name="original_Tipo" Type="Int32" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="Ditta" Type="String" />
                    <asp:Parameter Name="Indirizzo" Type="String" />
                    <asp:Parameter Name="Citta" Type="String" />
                    <asp:Parameter Name="CodFisc" Type="String" />
                    <asp:Parameter Name="PIVA" Type="String" />
                    <asp:Parameter Name="Telef1" Type="String" />
                    <asp:Parameter Name="Telef2" Type="String" />
                    <asp:Parameter Name="Fax" Type="String" />
                    <asp:Parameter Name="Tipo" Type="Int32" DefaultValue="0"/>
                    <asp:SessionParameter DefaultValue="1" Name="IDAz" SessionField="IDAz" Type="Int32" />
                </InsertParameters>
                <SelectParameters>
                    <asp:QueryStringParameter DefaultValue="0" Name="IDDitta" 
                        QueryStringField="IDD" Type="Int32" />
                    <asp:SessionParameter DefaultValue="1" Name="IDAz" SessionField="IDAz" 
                        Type="Int32" />
                </SelectParameters>
                <UpdateParameters>
                    <asp:Parameter Name="Ditta" Type="String" />
                    <asp:Parameter Name="Indirizzo" Type="String" />
                    <asp:Parameter Name="Citta" Type="String" />
                    <asp:Parameter Name="CodFisc" Type="String" />
                    <asp:Parameter Name="PIVA" Type="String" />
                    <asp:Parameter Name="Telef1" Type="String" />
                    <asp:Parameter Name="Telef2" Type="String" />
                    <asp:Parameter Name="Fax" Type="String" />
                    <asp:Parameter Name="Tipo" Type="Int32" />
                    <asp:Parameter Name="original_IDDitta" Type="Int32" />
                    <asp:Parameter Name="original_Ditta" Type="String" />
                    <asp:Parameter Name="original_Indirizzo" Type="String" />
                    <asp:Parameter Name="original_Citta" Type="String" />
                    <asp:Parameter Name="original_CodFisc" Type="String" />
                    <asp:Parameter Name="original_PIVA" Type="String" />
                    <asp:Parameter Name="original_Telef1" Type="String" />
                    <asp:Parameter Name="original_Telef2" Type="String" />
                    <asp:Parameter Name="original_Fax" Type="String" />
                    <asp:Parameter Name="original_Tipo" Type="Int32" />

                    
                </UpdateParameters>
            </asp:SqlDataSource>
            


        </div>
    </div>
    </form>
</body>
</html>
