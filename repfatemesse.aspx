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
        Dim IDFat As Long = CLng("0" & Request.QueryString("IDFat"))
        If Request.QueryString("actddtfat") = "delfatddt" And IDFat > 0 Then
            Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim sqlcomm As New SqlCommand
                sqlcomm.Connection = sqlconnection
                sqlcomm.CommandText = ("DELETE FROM FatClie1 WHERE (IDFat=" & IDFat & ");")
                sqlconnection.Open()
                sqlcomm.ExecuteNonQuery()
                sqlconnection.Close()
                sqlconnection.Dispose()
            End Using
            Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim sqlcomm As New SqlCommand
                sqlcomm.Connection = sqlconnection
                sqlcomm.CommandText = ("DELETE FROM FatClie2 WHERE (IDFat=" & IDFat & ");")
                sqlconnection.Open()
                sqlcomm.ExecuteNonQuery()
                sqlconnection.Close()
                sqlconnection.Dispose()
            End Using
            IDFat = 0
        End If
        
        
        Dim dataini As String = Request.QueryString("dataini")
        Dim datafine As String = Request.QueryString("datafine")
        Dim ordinamento As Integer = CInt("0" & Request.QueryString("ordinamento"))
        Dim vChmark As Boolean = False
        If Request.QueryString("Chmark") = "true" Then
            vChmark = True
            Chmark.Checked = True
        End If
        If ordinamento = 0 Then
            ordinamento = 1
        End If
        If dataini = "" Then
            dataini = "01/01/1980"
            'dataini = "01/" & Right("00" & Month(Now), 2) & "/" & Year(Now)
            
        End If
        If datafine = "" Then
            datafine = "" & Date.Now.ToShortDateString()
            
        End If
        TXDataini.Text = dataini
        TXDatafine.Text = datafine
        CBordinamento.SelectedValue = ordinamento
        
        Dim filtxt As String = ""
        Dim filtxt2 As String = ""
        If Not vChmark Then
            filtxt2 = " WHERE (ISNULL(FatClie1.Trasferito, 0) = 0)"
        End If
        Select Case ordinamento
            Case 1
                filtxt = filtxt & " ORDER BY FatClie1.Data "
            Case 2
                filtxt = filtxt & " ORDER BY FatClie1.Data DESC "
            Case 3
                filtxt = filtxt & " ORDER BY FatClie1.Intestazione "
            Case 4
                filtxt = filtxt & " ORDER BY FatClie1.Intestazione DESC "
            Case 5
                filtxt = filtxt & " ORDER BY ImpFat "
            Case 6
                filtxt = filtxt & " ORDER BY ImpFat DESC "
        End Select
        queryString = "SELECT FatClie1.IDFat, FatClie1.Intestazione, FatClie1.Intriga2, FatClie1.Intriga3, FatClie1.Intriga4, FatClie1.Documento, FatClie1.PIva, FatClie1.Pagamento, FatClie1.Numero, FatClie1.Data, ISNULL(FatClie1.Trasferito, 0) AS Trasferito, { fn IFNULL(SUM((FatClie2.Qta * FatClie2.Prezzo) * (100 + FatClie2.Iva) / 100), 0) } AS ImpFat, { fn IFNULL(MAX(FatClie2.Iva), 0) } AS IvaApp, Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.Rivendi FROM FatClie1 INNER JOIN Anagrafico ON FatClie1.IDCliente = Anagrafico.IDClienti LEFT OUTER JOIN FatClie2 ON FatClie1.IDFat = FatClie2.IDFat" & filtxt2 & " GROUP BY FatClie1.IDFat, FatClie1.Intestazione, FatClie1.Intriga2, FatClie1.Intriga3, FatClie1.Intriga4, FatClie1.Documento, FatClie1.PIva, FatClie1.Pagamento, FatClie1.Numero, FatClie1.Data, FatClie1.Trasferito, Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.Rivendi HAVING  (FatClie1.Data  Between '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') " & filtxt
        
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            catlist.DataSource = reader
            catlist.DataBind()
        End Using
        
        queryString = "SELECT SUM(FatClie2.Qta * FatClie2.Prezzo) AS totimpo, SUM(FatClie2.Qta * FatClie2.Prezzo + FatClie2.Qta * FatClie2.Prezzo * FatClie2.Iva / 100) AS totivato, SUM(FatClie2.Qta * FatClie2.Prezzo * FatClie2.Iva / 100) AS totiva FROM FatClie2 INNER JOIN FatClie1 ON FatClie2.IDFat = FatClie1.IDFat" & filtxt2
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            Try
                While reader.Read()
                    Dim vtotimpo As Single = reader("totimpo")
                    Dim vtotivato As Single = reader("totivato")
                    Dim vtotiva As Single = reader("totiva")
                    LBTotimponibile.Text = String.Format("{0:N}", vtotimpo)
                    LBTotivato.Text = String.Format("{0:N}", vtotivato)
                    LBTotiva.Text = String.Format("{0:N}", vtotiva)
                End While
            Finally
                reader.Close()
            End Try
        End Using
    End Sub
    Sub it_catlist(Sender As Object, e As RepeaterItemEventArgs)

        If (e.Item.ItemType = ListItemType.Item) Or (e.Item.ItemType = ListItemType.AlternatingItem) Then
            Dim tipdoc As String = Request.QueryString("tipdoc") & ""
            Dim queryString As String
            Dim xxnum As String
            If Session("tipovistafat") = 0 Then
                xxnum = DataBinder.Eval(e.Item.DataItem, "Numero")
            Else
                xxnum = CInt(Right(DataBinder.Eval(e.Item.DataItem, "Numero"), 4)) & "/" & Year(DataBinder.Eval(e.Item.DataItem, "Data"))
            End If
            CType(e.Item.FindControl("LbNumero"), Label).Text = xxnum
            CType(e.Item.FindControl("LbData"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Data").toShortDateString()
            CType(e.Item.FindControl("LbIntestazione"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Intestazione").ToString
            CType(e.Item.FindControl("LbImpFat"), Label).Text = String.Format("{0:N}", DataBinder.Eval(e.Item.DataItem, "ImpFat"))
            CType(e.Item.FindControl("LbIntriga2"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Intriga2").ToString
            CType(e.Item.FindControl("LbIntriga3"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Intriga3").ToString
            CType(e.Item.FindControl("LbIntriga4"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Intriga4").ToString
            CType(e.Item.FindControl("LbDocumento"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Documento").ToString
            CType(e.Item.FindControl("Lbcliente"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Cognome").ToString & " " & DataBinder.Eval(e.Item.DataItem, "Nome").ToString & DataBinder.Eval(e.Item.DataItem, "Rivendi").ToString
           ' CType(e.Item.FindControl("CH" & DataBinder.Eval(e.Item.DataItem, "IDFat")), TagPrefixAttribute).Attributes.Add("style", "width:1190px; height:110%")
            
            
            
            Dim trrp As Repeater = e.Item.FindControl("catlistsub")

            If tipdoc = "ddt" Then
                queryString = "SELECT DDTClie2.Descrizione, DDTClie2.Qta, DDTClie2.Prezzo, Prezzo * Qta AS preqta, DDTClie2.Iva FROM DDTClie2 WHERE (((DDTClie2.IDDDT)=" & DataBinder.Eval(e.Item.DataItem, "IDDDT") & ")) ORDER BY DDTClie2.IDDDT2;"
            Else
                queryString = "SELECT FatClie2.Descrizione, FatClie2.Qta, FatClie2.Prezzo, Prezzo * Qta AS preqta, FatClie2.Iva FROM FatClie2 WHERE (((FatClie2.IDFat)=" & DataBinder.Eval(e.Item.DataItem, "IDFat") & ")) ORDER BY FatClie2.IDFat2;"
            End If
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                trrp.DataSource = reader
                trrp.DataBind()
            End Using
            If tipdoc = "ddt" Then
                queryString = "SELECT { fn IFNULL(SUM(Prezzo * Qta), 0) } AS totimpo FROM DDTClie2 WHERE (IDDDT = " & DataBinder.Eval(e.Item.DataItem, "IDDDT") & ")"
            Else
                queryString = "SELECT { fn IFNULL(SUM(Prezzo * Qta), 0) } AS totimpo FROM FatClie2 WHERE (IDFat = " & DataBinder.Eval(e.Item.DataItem, "IDFat") & ")"
            End If
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                Try
                    While reader.Read()
                        Dim vtotimpo As Single = reader("totimpo")
                        CType(e.Item.FindControl("Lbtotimpo"), Label).Text() = String.Format("{0:N}", vtotimpo)
                    End While
                Finally
                    ' Always call Close when done reading.
                    reader.Close()
                End Try
            End Using
            
        End If
    End Sub
    Sub it_catlistsub(Sender As Object, e As RepeaterItemEventArgs)

        If (e.Item.ItemType = ListItemType.Item) Or (e.Item.ItemType = ListItemType.AlternatingItem) Then
            CType(e.Item.FindControl("LbSubdescrizione"), Label).Text = DataBinder.Eval(e.Item.DataItem, "descrizione").ToString
            CType(e.Item.FindControl("LbSubqta"), Label).Text = DataBinder.Eval(e.Item.DataItem, "qta").ToString
            CType(e.Item.FindControl("LbSubprezzo"), Label).Text = String.Format("{0:N}", DataBinder.Eval(e.Item.DataItem, "Prezzo"))
            CType(e.Item.FindControl("LbSubpreqta"), Label).Text = String.Format("{0:N}", DataBinder.Eval(e.Item.DataItem, "preqta"))
            CType(e.Item.FindControl("LbSubiva"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Iva").ToString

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

        actddtfat = getUrlVar("actddtfat");
        if ((actddtfat == "newfat") || (actddtfat == "editfat") || (actddtfat == "clonefat") || (actddtfat == "cloPAfat")) {
            $('#editfatt').css('display', 'block');
            $('#divlisfatddt').css('top', '285px');
            $('#divlisfatddt').css('height', '245px');
            IDc = getUrlVar("IDc");
            IDOrd = getUrlVar("IDOrd");
            tipdoc = getUrlVar("tipdoc");
            if (actddtfat == "newfat") {
                $("#titfat").html("Inserimento nuovo documento");
                $("#titfat").css("color", "#ff0000");
                IDfat = 0;
                sctfat = "new";
                cloid = 0;
            };
            if (actddtfat == "editfat") {
                IDfat = getUrlVar("IDfat");
                $("#titfat").html("Modifica documento cod:" + IDfat);
                $("#titfat").css("color", "#008000");
                sctfat = "edit";
                cloid = 0;
            };
            if (actddtfat == "clonefat") {
                cloid = getUrlVar("cloid");
                IDfat = 0;
                $("#titfat").html("Nuovo documento clonato cod:" + cloid);
                $("#titfat").css("color", "#ff0000");
                sctfat = "clone";

            };
            if (actddtfat == "cloPAfat") {
                cloid = getUrlVar("cloid");
                IDfat = 0;
                $("#titfat").html("Nuovo documento clonato intestaz. cod:" + cloid);
                $("#titfat").css("color", "#ff0000");
                sctfat = "cloPA";

            };
            FReditfat.location.href = "venditeFRfatddtsub1.aspx?actfat=" + sctfat + "&IDc=" + IDc + "&IDOrd=" + IDOrd + "&IDfat=" + IDfat + "&cloid=" + cloid + "&tipdoc=" + tipdoc + "&repeme=1"
        };
        retIDfat = getUrlVar("retIDfat");
        if (retIDfat > 0) {
            overtrFT("ft" + retIDfat);
        }
    });
    function rigmark(id,tra) {
        if (tra == "False") {
            $("#CH" + id).css("background-color", "#008000")
        } else {
            $("#CH" + id).css("background-color", "#990000")
        }
    };

    function overtrFT(oj) {
        if (idmemFT !== "") {
            $("#exp" + idmemFT).css("display", "none");
            $("#exp2" + idmemFT).css("display", "none");
            $("#exp3" + idmemFT).css("display", "none");
            $("#exp4" + idmemFT).css("display", "none");
            $("#" + idmemFT).removeClass("grifatddtsel");
        };
        $("#exp" + oj).css("display", "block");
        $("#exp2" + oj).css("display", "block");
        $("#exp3" + oj).css("display", "block");
        $("#exp4" + oj).css("display", "block");
        $("#" + oj).addClass("grifatddtsel");
        idmemFT = oj;

    };
    function markfn(idfat) {
        var colr = $("#CH" + idfat).css("background-color");
        //alert(colr);
        if (colr=="rgb(0,128,0)") {
            $("#CH" + idfat).css("background-color","#990000");
        }else{
            $("#CH" + idfat).css("background-color","#008000");
        }

        FREDflash.location.href = "zedflash.aspx?act=markfat&IDSel=" + idfat 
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
<body>
    <form id="form1" runat="server">
    <div class="page">
        <div class="header">
            <div class="title">
                <h1>
                    SAGWEB <span class="style1" style="font-size: small">ver 3.0</span> - Report Fatture Emesse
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
                <div class="tastocartella"  onclick="location.href = 'repfatemesse.aspx?dataini=' + $('#TXDataini').val() + '&datafine='+ $('#TXDatafine').val() + '&ordinamento='+ $('#CBordinamento').val() + '&Chmark=' + $('#Chmark').is(':checked')">Applica</div>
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
                    <td width="10" style="text-align: Center">Num.Fat.</td>
                    <td width="60" style="text-align: Center">Data Fat.</td>
                    <td width="445" style="text-align: Center">Intestazione</td>
                    <td width="60" style="text-align: Center">Importo</td>
                    <td width="200" style="text-align: Center">Cliente</td>
                </tr>
                <asp:Repeater ID="catlist" runat="server" OnItemDataBound="it_catlist">
                <ItemTemplate>

                <tr class="grifatddt" id="ft<%# DataBinder.Eval(Container.DataItem, "IDFat")%>" onclick="overtrFT(this.id);">
                    <td width="10" ><asp:Label id="LbNumero" Text='' Runat="server"/></td>
                    <td width="60" ><asp:Label id="LbData" Text='' Runat="server"/></td>
                    <td ><asp:Label id="LbIntestazione" Text='' Runat="server"/></td>
                    <td width="60" style="text-align: right"><asp:Label id="LbImpFat" Text='' Runat="server"/></td>
                    <td width="100" ><asp:Label id="Lbcliente" Text='' Runat="server"/></td>
                    
                    <% If Request.QueryString("Chmark") = "true" Then%>
                    <td width="10" >
                    <div style="background-color: #008000; width: 20px; height: 15px" id="CH<%# DataBinder.Eval(Container.DataItem, "IDFat")%>" onclick="markfn(<%# DataBinder.Eval(Container.DataItem, "IDFat")%>);"></div>
                    </td>
                    <script type="text/javascript">rigmark(<%# DataBinder.Eval(Container.DataItem, "IDFat")%>,'<%# DataBinder.Eval(Container.DataItem, "Trasferito")%>');</script>
                    <%End If%>
                    
                </tr>
                <tr id="exp2ft<%# DataBinder.Eval(Container.DataItem, "IDFat")%>" style="display:none; ">
                    <td width="675" colspan="4">
                    <table id="exp3ft<%# DataBinder.Eval(Container.DataItem, "IDFat")%>" border="1" width="100%" cellspacing="0" cellpadding="0" style="display:none; height:74px;color:#000000; border-collapse:collapse; border-left-style:solid; border-left-width:1px; border-right-width:1px; border-top-width:1px; border-bottom-style:solid; border-bottom-width:1px; padding-left:1px; padding-right:1px">
  		            <tr>
  		                <td valign="top" style="width: 75px;">
  			            <div style="position:relative; width: 75px; height: 14px; background-color: #cccccc; color:#000000;font-size: 10px;cursor:pointer;" onmouseover="$(this).css('background-color','#006600');" onmouseout="$(this).css('background-color','#cccccc');" onclick="location.href='repfatemesse.aspx?actddtfat=editfat&tipdoc=<%= Request.QueryString("tipdoc") %>&IDc=<%= Request.QueryString("IDc") %>&IDOrd=<%= Request.QueryString("IDOrd") %>&IDfat=<%# DataBinder.Eval(Container.DataItem, "IDFat")%>&cloid=0'"><div style="position:absolute; top:1px; left:2px; width: 70px; height: 14px;">Modifica</div></div>
  			            <div style="position:relative; width: 75px; height: 14px; background-color: #cccccc; color:#000000;font-size: 10px;cursor:pointer;" onmouseover="$(this).css('background-color','#006600');" onmouseout="$(this).css('background-color','#cccccc');" onclick="idfatdel=<%# DataBinder.Eval(Container.DataItem, "IDFat")%>; $('#tastodisadel').css('display','block'); $('#tastoconfdel').css('display','block'); $('#tastoconfdel').animate({ width:'250'}, 1000);"><div style="position:absolute; top:1px; left:2px; width: 70px; height: 14px;">Elimina</div></div>
  		                <div style="position:relative; width: 75px; height: 14px; background-color: #cccccc; color:#000000;font-size: 10px;cursor:pointer;" onmouseover="$(this).css('background-color','#006600');" onmouseout="$(this).css('background-color','#cccccc');" onclick="FREDflash.location.href='PDFfattura.aspx?IDfat=<%# DataBinder.Eval(Container.DataItem, "IDFat")%>'"><div style="position:absolute; top:1px; left:2px; width: 70px; height: 14px;">Stampa</div></div>
  		                <div style="position:relative; width: 75px; height: 14px;background-color: #E5E5E5;"><asp:Label id="LbDocumento" Text='' Runat="server"/></div>
		                </td>
                        <td valign="top" style="background-color: #E5E5E5"><asp:Label id="LbIntriga2" Text='' Runat="server"/><br />
                        <asp:Label id="LbIntriga3" Text='' Runat="server"/><br />
                        <asp:Label id="LbIntriga4" Text='' Runat="server"/><br />
                        P.Iva :<asp:Label id="Lbpiva" Text='' Runat="server"/><br />
                        Pagam.: <asp:Label id="Lbpaga" Text='' Runat="server"/><br />
                        </td>
  		                <td>&nbsp;</td>
                    </tr>
                    </table>
                    </td>
                </tr>
                <tr id="expft<%# DataBinder.Eval(Container.DataItem, "IDFat")%>" style="display:none;">
                    <td width="675" colspan="4">  		
                    <table id="exp4ft<%# DataBinder.Eval(Container.DataItem, "IDFat")%>" border="1" width="100%" cellspacing="0" cellpadding="0" style="display:none;  color:#000000; border-collapse:collapse; border-left-style:solid; border-left-width:1px; border-right-width:1px; border-top-width:1px; border-bottom-style:solid; border-bottom-width:1px; padding-left:1px; padding-right:1px" bordercolor="#313030">
  		            <tr>
  		                <td style="text-align:center;background: #CCFF99;">Descrizione</td>
          	    	    <td width="10px" style="text-align:center;background: #CCFF99;">Q.tà</td>
  		                <td width="50px" style="text-align:center;background: #CCFF99;">Imponibile</td>
  		                <td width="50px" style="text-align:center;background: #CCFF99;">Totale</td>
  		                <td width="10px" style="text-align:center;background: #CCFF99;">iva</td>
  		            </tr>
                    <asp:Repeater ID="catlistsub" runat="server" OnItemDataBound="it_catlistsub">
                    <ItemTemplate>
                    <tr>
		                <td bgcolor="#CCFF99" ><asp:Label id="LbSubdescrizione" Text='' Runat="server"/></td>
		                <td width="10px" bgcolor="#CCFF99" style="text-align:right;"><asp:Label id="LbSubqta" Text='' Runat="server"/></td>
            		    <td width="50px" bgcolor="#CCFF99" style="text-align:right;"><asp:Label id="LbSubprezzo" Text='' Runat="server"/></td>
		                <td width="50px" bgcolor="#CCFF99" style="text-align:right;"><asp:Label id="LbSubpreqta" Text='' Runat="server"/></td>
            		    <td width="10px" bgcolor="#CCFF99"><asp:Label id="LbSubiva" Text='' Runat="server"/></td>
		            </tr>
                    </ItemTemplate>
                    </asp:Repeater>
                    <tr>
		                <td bgcolor="#CCFF99" style="text-align:right;">Totali</td>
		                <td width="10px" bgcolor="#CCFF99">&nbsp;</td>
            		    <td width="50px" bgcolor="#CCFF99">&nbsp;</td>
		                <td width="50px" bgcolor="#CCFF99" style="text-align:right;"><asp:Label id="Lbtotimpo" Text='' Runat="server"/></td>
            		    <td width="10px" bgcolor="#CCFF99">&nbsp;</td>
		            </tr>
                    </table>
                    </td>
  		        </tr>
                </ItemTemplate>
                </asp:Repeater>
                </table>
            </div>


        </div> 


        <!-- #INCLUDE FILE="zincmenu.inc" -->
        </div></div>
    <div id="tastodisadel" style="display:none; position:absolute; filter: alpha(opacity=50); -moz-opacity: 0.5; opacity: 0.5; background-color: #EEEEEE; top:0px; left:0px; width:100%; height:100%;"></div>
    <div id="tastoconfdel" style="display:none; position:absolute;background: #ffffff; border : 1px solid #000000; top:110px; left:50%; width: 0px; height: 50px; ">
    <div style="position:absolute; top:7px; left:10px; color:#000000">Confermi cancellazione fattura ?</div><div style="position:absolute; top:25px; left:50px; width: 25px; height: 20px; background: #336600; color=#FFFFFF;text-align:center;">
    <a href="#" style="text-decoration : none; color: #FFFFFF;" onclick="location.href='repfatemesse.aspx?actddtfat=delfatddt&IDfat='+idfatdel;">SI</a></div><div style="position:absolute; top:25px; left:100px; width: 25px; height: 20px ;background: #800000;text-align:center;">
    <a href="#" style="text-decoration : none; color: #FFFFFF;" onclick="$('#tastoconfdel').animate({ width:'0'}, 1000, function() {$('#tastodisadel').css('display','none'); $('#tastoconfdel').css('display','none');});">NO</a></div>
    </div>    
    </form>
</body>
</html>
