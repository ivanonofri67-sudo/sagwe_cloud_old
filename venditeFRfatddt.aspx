<%@ Import Namespace="System.Data.Common" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SQLClient" %>
<%@ Page Language="VB" Debug="true" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<script runat="server">
    Sub Page_Load(ByVal Sender As Object, ByVal E As EventArgs)
        Dim IDc As Long = CLng("0" & Request.QueryString("IDc"))
        Dim IDord As Long = CLng("0" & Request.QueryString("IDord"))
        Dim actddtfat As String = Request.QueryString("actddtfat") & ""
        Dim tipdoc As String = Request.QueryString("tipdoc") & ""
        Dim IDFat As Long = CLng("0" & Request.QueryString("IDFat"))
        Dim retIDfat As Long = CLng("0" & Request.QueryString("retIDfat"))
        If ("" & Session("IDAz")) = "" Then
            Response.Redirect("redirect.aspx?target=top&link=menusag.aspx")
        End If
        Dim IDAz As Long = Session("IDAz")
        Dim queryString As String
        Dim tipovistafat As Integer = Session("tipovistafat")
        If tipdoc = "ddt" Then
            queryString = "SELECT { fn IFNULL(MAX(DDTClie1.Numero), 0) } AS MaxNum FROM DDTClie1 INNER JOIN  Anagrafico ON DDTClie1.IDCliente = Anagrafico.IDClienti WHERE ({ fn IFNULL(Anagrafico.Riv, 0) } = 0) AND (DDTClie1.IDAz = " & IDaz & ")"
        Else
            queryString = "SELECT { fn IFNULL(MAX(FatClie1.Numero), 0) } AS MaxNum FROM FatClie1 INNER JOIN  Anagrafico ON FatClie1.IDCliente = Anagrafico.IDClienti WHERE ({ fn IFNULL(Anagrafico.Riv, 0) } = 0) AND (FatClie1.IDAz = " & IDaz & ")"
        End If
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            Try
                While reader.Read()
                    LBultinumfat.Text = reader("MaxNum")
                End While
            Finally
                reader.Close()
            End Try

        End Using
        If IDFat > 0 Then
            If actddtfat = "delfatddt" Then
                Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                    Dim sqlcomm As New SqlCommand
                    sqlcomm.Connection = sqlconnection
                    If tipdoc = "ddt" Then
                        sqlcomm.CommandText = ("DELETE FROM DDTClie1 WHERE (IDDDT=" & IDFat & ");")
                    Else
                        sqlcomm.CommandText = ("DELETE FROM FatClie1 WHERE (IDFat=" & IDFat & ");")
                    End If
                    sqlconnection.Open()
                    sqlcomm.ExecuteNonQuery()
                    sqlconnection.Close()
                    sqlconnection.Dispose()
                End Using
                Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                    Dim sqlcomm As New SqlCommand
                    sqlcomm.Connection = sqlconnection
                    If tipdoc = "ddt" Then
                        sqlcomm.CommandText = ("DELETE FROM DDTClie2 WHERE (IDDDT=" & IDFat & ");")
                    Else
                        sqlcomm.CommandText = ("DELETE FROM FatClie2 WHERE (IDFat=" & IDFat & ");")
                    End If
                    sqlconnection.Open()
                    sqlcomm.ExecuteNonQuery()
                    sqlconnection.Close()
                    sqlconnection.Dispose()
                End Using
                IDFat = 0
                
            End If
            

        End If
        If IDord > 0 Then
            queryString = ""
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                catlist.DataSource = reader
                catlist.DataBind()
            End Using
        Else
            If tipdoc = "ddt" Then
                queryString = "SELECT DDTClie1.IDDDT, DDTClie1.Intestazione, DDTClie1.Intriga2, DDTClie1.Intriga3, DDTClie1.Intriga4, DDTClie1.Documento, DDTClie1.PIva, DDTClie1.Pagamento, DDTClie1.Numero, DDTClie1.Data,  { fn IFNULL(SUM((DDTClie2.Qta * DDTClie2.Prezzo) * (100 + DDTClie2.Iva) / 100), 0) } AS ImpFat, { fn IFNULL(Max(DDTClie2.Iva), 0) } AS IvaApp FROM DDTClie1 LEFT OUTER JOIN DDTClie2 ON DDTClie1.IDDDT = DDTClie2.IDDDT WHERE (((DDTClie1.IDCliente)=" & IDc & ")) GROUP BY DDTClie1.IDDDT, DDTClie1.Intestazione, DDTClie1.Intriga2, DDTClie1.Intriga3, DDTClie1.Intriga4, DDTClie1.Documento, DDTClie1.PIva, DDTClie1.Pagamento, DDTClie1.Numero, DDTClie1.Data;"
            Else
                queryString = "SELECT FatClie1.IDFat, FatClie1.Intestazione, FatClie1.Intriga2, FatClie1.Intriga3, FatClie1.Intriga4, FatClie1.Documento, FatClie1.PIva, FatClie1.Pagamento, FatClie1.Numero, FatClie1.Data,  { fn IFNULL(SUM((FatClie2.Qta * FatClie2.Prezzo) * (100 + FatClie2.Iva) / 100), 0) } AS ImpFat, { fn IFNULL(Max(FatClie2.Iva), 0) } AS IvaApp FROM FatClie1 LEFT OUTER JOIN FatClie2 ON FatClie1.IDFat = FatClie2.IDFat WHERE (((FatClie1.IDCliente)=" & IDc & ")) GROUP BY FatClie1.IDFat, FatClie1.Intestazione, FatClie1.Intriga2, FatClie1.Intriga3, FatClie1.Intriga4, FatClie1.Documento, FatClie1.PIva, FatClie1.Pagamento, FatClie1.Numero, FatClie1.Data;"
            End If
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                catlist.DataSource = reader
                catlist.DataBind()
            End Using
        End If

       
    End Sub
    Sub it_catlist(Sender As Object, e As RepeaterItemEventArgs)

        If (e.Item.ItemType = ListItemType.Item) Or (e.Item.ItemType = ListItemType.AlternatingItem) Then
            Dim tipdoc As String = Request.QueryString("tipdoc") & ""
            Dim queryString As String
            Dim xxnum As String
            If Session("tipovistafat") = 0 Then
                xxnum = DataBinder.Eval(e.Item.DataItem, "Numero")
            Else
                xxnum = CInt(Right(DataBinder.Eval(e.Item.DataItem, "Numero"), 4)) & "/" & Left(DataBinder.Eval(e.Item.DataItem, "Numero"), 4)
            End If
            CType(e.Item.FindControl("LbNumero"), Label).Text = xxnum
            CType(e.Item.FindControl("LbData"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Data").toShortDateString()
            CType(e.Item.FindControl("LbIntestazione"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Intestazione").ToString
            CType(e.Item.FindControl("LbImpFat"), Label).Text = String.Format("{0:N}", DataBinder.Eval(e.Item.DataItem, "ImpFat"))
            CType(e.Item.FindControl("LbIntriga2"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Intriga2").ToString
            CType(e.Item.FindControl("LbIntriga3"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Intriga3").ToString
            CType(e.Item.FindControl("LbIntriga4"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Intriga4").ToString
            CType(e.Item.FindControl("LbDocumento"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Documento").ToString
            
            
            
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
</script>
<link href="style/sito.css" rel="stylesheet" type="text/css" />
<link href="style/south-street/jquery-ui-1.10.2.custom.css" rel="stylesheet">
<script src="Scripts/jquery-1.9.1.js" type="text/javascript"></script>
<script src="Scripts/jquery-ui-1.10.3.custom.js" type="text/javascript"></script>
<script src="Scripts/jquery.ui.datepicker-it.js" type="text/javascript"></script>

<script type="text/javascript">
    idmemFT = "";
    iffatdel = 0;
    $(function () {
        actddtfat = getUrlVar("actddtfat");
        if ((actddtfat == "newfat") || (actddtfat == "editfat") || (actddtfat == "clonefat") || (actddtfat == "cloPAfat")) {
            $('#editfatt').css('display', 'block');
            $('#divlisfatddt').css('top', '285px');
            $('#divlisfatddt').css('height', '70px');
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
            FReditfat.location.href = "venditeFRfatddtsub1.aspx?actfat=" + sctfat + "&IDc=" + IDc + "&IDOrd=" + IDOrd + "&IDfat=" + IDfat + "&cloid=" + cloid + "&tipdoc=" + tipdoc
        };
        retIDfat = getUrlVar("retIDfat");
        if (retIDfat > 0) {
            overtrFT("ft" + retIDfat);
        }
    });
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
    <form id="form1" method="POST" runat="server">
    
        
    <div style="position:absolute; background-color: #FFFFFF; width: 469px; height: 355px;">
        <div ID="titfat" style="top:0px; left:0px; width:469px; height:20px; position: absolute; background-color: #C0C0C0; color: #008000;" >Fatture Emesse al nominativo</div>
        <div class="DVTXimpu" style="top:22px; left:5px; width:308px;" >Ultimo numero <%= IIf(Request.QueryString("tipdoc") = "ddt", "DDT", "Fattura")%> usato&nbsp;<div class="DVTXimpusub" style="left:210px;"><asp:Label ID="LBultinumfat" runat="server" Text="0"></asp:Label></div></div>
        <div class="tastocartella" style="top:22px; left:320px; width:140px;" onclick="location.href='venditeFRfatddt.aspx?actddtfat=newfat&tipdoc=<%= Request.QueryString("tipdoc") %>&IDc=<%= Request.QueryString("IDc") %>&IDOrd=<%= Request.QueryString("IDOrd") %>&IDfat=0'" >Nuova <%= IIf(Request.QueryString("tipdoc") = "ddt", "DDT", "Fattura")%></div>
    </div>
    </form>
    <div id="editfatt" style="position:absolute; overflow: auto; top:50px; left:0px; width: 460px; height: 235px; display: none;">
		<iframe name="FReditfat" src="venditeFRfatddtsub1.aspx?actfat=&IDc=0&IDOrd=0&IDfat=0" marginwidth="1" marginheight="1"  frameborder="0" width="100%" height="230" scrolling="no"></iframe>
    </div>
	<div id="divlisfatddt" style="position:absolute; overflow: auto; top:50px; left:0px; width: 455px; height: 305px">

    <table cellpadding="3" cellspacing="0" border="1" width="100%" style="border-style:solid; border-width:1px; border-color:black">
    <asp:Repeater ID="catlist" runat="server" OnItemDataBound="it_catlist">
    <ItemTemplate>
       <tr class="grifatddt" id="ft<%# DataBinder.Eval(Container.DataItem, "IDFat")%>" onclick="overtrFT(this.id);">
            <td width="10" ><asp:Label id="LbNumero" Text='' Runat="server"/></td>
            <td width="60" ><asp:Label id="LbData" Text='' Runat="server"/></td>
            <td ><asp:Label id="LbIntestazione" Text='' Runat="server"/></td>
            <td width="60" style="text-align: right"><asp:Label id="LbImpFat" Text='' Runat="server"/></td>
        </tr>
        <tr id="exp2ft<%# DataBinder.Eval(Container.DataItem, "IDFat")%>" style="display:none; ">
        <td width="100%" colspan="4">
            <table id="exp3ft<%# DataBinder.Eval(Container.DataItem, "IDFat")%>" border="1" width="100%" cellspacing="0" cellpadding="0" style="display:none; height:74px;color:#000000; border-collapse:collapse; border-left-style:solid; border-left-width:1px; border-right-width:1px; border-top-width:1px; border-bottom-style:solid; border-bottom-width:1px; padding-left:1px; padding-right:1px">
  		    <tr>
  		    <td valign="top" style="width: 75px;">
            <% 
                'if actfat=0 then 
			%>
  			<div style="position:relative; width: 75px; height: 14px; background-color: #cccccc; color:#000000;font-size: 10px;cursor:pointer;" onmouseover="$(this).css('background-color','#006600');" onmouseout="$(this).css('background-color','#cccccc');" onclick="location.href='venditeFRfatddt.aspx?actddtfat=editfat&tipdoc=<%= Request.QueryString("tipdoc") %>&IDc=<%= Request.QueryString("IDc") %>&IDOrd=<%= Request.QueryString("IDOrd") %>&IDfat=<%# DataBinder.Eval(Container.DataItem, "IDFat")%>&cloid=0'"><div style="position:absolute; top:1px; left:2px; width: 70px; height: 14px;">Modifica</div></div>
  			<div style="position:relative; width: 75px; height: 14px; background-color: #cccccc; color:#000000;font-size: 10px;cursor:pointer;" onmouseover="$(this).css('background-color','#006600');" onmouseout="$(this).css('background-color','#cccccc');" onclick="iffatdel=<%# DataBinder.Eval(Container.DataItem, "IDFat")%>; $('#tastodisadel').css('display','block'); $('#tastoconfdel').css('display','block'); $('#tastoconfdel').animate({ width:'250'}, 1000);"><div style="position:absolute; top:1px; left:2px; width: 70px; height: 14px;">Elimina</div></div>
  			<% 'end if
  			    'if IDOrd=0 then %>
  			<div style="position:relative; width: 75px; height: 14px; background-color: #cccccc; color:#000000;font-size: 10px;cursor:pointer;" onmouseover="$(this).css('background-color','#006600');" onmouseout="$(this).css('background-color','#cccccc');" onclick="location.href='venditeFRfatddt.aspx?actddtfat=clonefat&tipdoc=<%= Request.QueryString("tipdoc") %>&IDc=<%= Request.QueryString("IDc") %>&IDOrd=<%= Request.QueryString("IDOrd") %>&IDfat=0&cloid=<%# DataBinder.Eval(Container.DataItem, "IDFat")%>'"><div style="position:absolute; top:1px; left:2px; width: 70px; height: 14px;">Clona totale</div></div>
  			<div style="position:relative; width: 75px; height: 14px; background-color: #cccccc; color:#000000;font-size: 10px;cursor:pointer;" onmouseover="$(this).css('background-color','#006600');" onmouseout="$(this).css('background-color','#cccccc');" onclick="location.href='venditeFRfatddt.aspx?actddtfat=cloPAfat&tipdoc=<%= Request.QueryString("tipdoc") %>&IDc=<%= Request.QueryString("IDc") %>&IDOrd=<%= Request.QueryString("IDOrd") %>&IDfat=0&cloid=<%# DataBinder.Eval(Container.DataItem, "IDFat")%>'"><div style="position:absolute; top:1px; left:2px; width: 70px; height: 14px;">Clona Intestaz.</div></div>
  			<%
  			       'end if %>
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
        <td width="100%" colspan="4">  		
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

    <div id="tastodisadel" style="display:none; position:absolute; filter: alpha(opacity=50); -moz-opacity: 0.5; opacity: 0.5; background-color: #EEEEEE; width: 469px; height: 355px;"></div>
    <div id="tastoconfdel" style="display:none; position:absolute;background: #ffffff; border : 1px solid #000000; top:110px; right:0px; width: 0px; height: 50px; ">
    <div style="position:absolute; top:7px; left:10px; color:#000000">Confermi cancellazione fattura ?</div><div style="position:absolute; top:25px; left:50px; width: 25px; height: 20px; background: #336600; color=#FFFFFF;text-align:center;">
    <a href="#" style="text-decoration : none; color: #FFFFFF;" onclick="location.href='venditeFRfatddt.aspx?actddtfat=delfatddt&IDc=<%= Request.QueryString("IDc") %>&IDOrd=<%= Request.QueryString("IDOrd")%>&IDfat='+iffatdel;">SI</a></div><div style="position:absolute; top:25px; left:100px; width: 25px; height: 20px ;background: #800000;text-align:center;">
    <a href="#" style="text-decoration : none; color: #FFFFFF;" onclick="$('#tastoconfdel').animate({ width:'0'}, 1000, function() {$('#tastodisadel').css('display','none'); $('#tastoconfdel').css('display','none');});">NO</a></div>
    </div>

    <iframe name="FREDflash" id="FREDflash" src="" style="width: 100px; height: 50px;"></iframe>

</body>
</html>
