<%@ Import Namespace="System.Data.Common" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SQLClient" %>
<%@ Page Language="VB" Debug="true" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd"><html xmlns="http://www.w3.org/1999/xhtml">
<script runat="server">
    Sub Page_Load(ByVal Sender As Object, ByVal E As EventArgs)
        If Request.QueryString("IDF") = "" Then
            Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("fina.aspx?IDF=" & Session("PredFina")), "&", "~"), "?", "|"))
        End If
        
        Dim IDF As Long = CLng("0" & Request.QueryString("IDF"))
        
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
        
        If IsPostBack Then

            If CLng(Request.QueryString("IDF")) <> CLng("0" & Request.Form("CBFina")) Then
                Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("fina.aspx?IDF=" & CLng("0" & Request.Form("CBFina"))), "&", "~"), "?", "|"))
            End If
            Dim Hifinaact As String = Request.Form("Hifinaact")
            Dim TXvalidate As Boolean = True
            If Hifinaact = "mod" Then
                If Len(Trim(Request.Form("TXfina"))) = 0 Then
                    TXvalidate = False
                    TXfina.Attributes.Add("Style", "border-color: #FF0000")
                End If
                If TXvalidate Then
                    Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim sqlcomm As New SqlCommand
                        sqlcomm.Connection = sqlconnection
                        sqlcomm.CommandText = ("UPDATE Finanziarie SET Finanziarie.Finanziaria = @MyData1 WHERE (((Finanziarie.IDFinanziaria)=" & IDF & "))")
                        sqlcomm.Parameters.AddWithValue("@MyData1", Trim(Replace(Request.Form("TXfina"), "'", "''")).ToString)
                        'sqlcomm.Parameters.AddWithValue("@MyData2", Trim(Replace(Request.Form("TXcc"), "'", "''")).ToString)
                        'sqlcomm.Parameters.AddWithValue("@MyData3", Trim(Replace(Request.Form("TXtelbanca"), "'", "''")).ToString)
                        sqlconnection.Open()
                        sqlcomm.ExecuteNonQuery()
                        sqlconnection.Close()
                        sqlconnection.Dispose()
                    End Using
                    Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("fina.aspx?IDF=" & IDF), "&", "~"), "?", "|"))
                End If
            End If
            If Hifinaact = "add" Then
                If Len(Trim(Request.Form("TXfinaadd"))) = 0 Then
                    TXvalidate = False
                    TXfina.Attributes.Add("Style", "border-color: #FF0000")
                End If
                If TXvalidate Then
                    Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim sqlcomm As New SqlCommand
                        sqlcomm.Connection = sqlconnection
                        sqlcomm.CommandText = ("INSERT INTO Finanziarie (Finanziaria, IDAz) VALUES(@MyData1, " & IDAz & ")")
                        sqlcomm.Parameters.AddWithValue("@MyData1", Trim(Replace(Request.Form("TXfinaadd"), "'", "''")).ToString)
                        'sqlcomm.Parameters.AddWithValue("@MyData2", Trim(Replace(Request.Form("TXemailfinaadd"), "'", "''")).ToString)
                        'sqlcomm.Parameters.AddWithValue("@MyData3", Trim(Replace(Request.Form("TXtelfinaadd"), "'", "''")).ToString)
                        sqlconnection.Open()
                        sqlcomm.ExecuteNonQuery()
                        sqlconnection.Close()
                        sqlconnection.Dispose()
                    End Using
                    Dim Mmax As Long
                    queryString = "SELECT MAX(IDFinanziaria) AS Mmax FROM Finanziarie"
                    Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim command As New SqlCommand(queryString, connection)
                        connection.Open()
                        Dim reader As SqlDataReader = command.ExecuteReader()
                        Try
                            While reader.Read()
                                Mmax = CLng("0" & reader("Mmax"))
                            End While
                        Finally
                            reader.Close()
                        End Try
                    End Using
                    Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("fina.aspx?IDF=" & Mmax), "&", "~"), "?", "|"))
                End If
            End If
        End If
        
        queryString = "SELECT IDFinanziaria, Finanziaria FROM Finanziarie WHERE (IDAz = " & IDAz & ")"
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            CBFina.DataSource = reader
            CBFina.DataBind()
        End Using
        CBFina.SelectedValue = IDF
        queryString = "SELECT IDFinanziaria, Finanziaria, PrNo FROM Finanziarie WHERE (IDFinanziaria = " & IDF & ")"
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            Try
                While reader.Read()
                    CType(FindControl("LBemailfina"), Label).Text = ""
                    CType(FindControl("LBtelfina"), Label).Text = ""
                    TXfina.Text = reader("Finanziaria")
                    TXemailfina.Text = ""
                    TXtelfina.Text = ""
                End While
            Finally
                reader.Close()
            End Try
        End Using
        queryString = "SELECT Finanziamenti.IDFinanziamento, Finanziamenti.Data, { fn IFNULL(Finanziamenti.Importo, 0) } AS Importo, Finanziamenti.Note, { fn IFNULL(Finanziamenti.Rate, 0) } AS Rate, { fn IFNULL(Finanziamenti.Operazione, 0) } AS Operazione,Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.Rivendi FROM Finanziamenti LEFT OUTER JOIN Anagrafico ON Finanziamenti.IDCliente = Anagrafico.IDClienti WHERE (Finanziamenti.IDAz = " & IDAz & ") AND (Finanziamenti.IDFinanziaria = " & IDF & ")"

        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            RPfina.DataSource = reader
            RPfina.DataBind()
        End Using
        
        
        
    End Sub
    
    
    Sub it_RPfina(Sender As Object, e As RepeaterItemEventArgs)
        If (e.Item.ItemType = ListItemType.Item) Or (e.Item.ItemType = ListItemType.AlternatingItem) Then
            Dim deflinea As String = DataBinder.Eval(e.Item.DataItem, "Operazione").ToString
            Select Case deflinea
                Case "0"
                    deflinea = "Richiesto"
                Case "1"
                    deflinea = "Pagato"
                Case "2"
                    deflinea = "Respinto"
            End Select

            CType(e.Item.FindControl("Lbstato"), Label).Text =deflinea
            CType(e.Item.FindControl("Lbintesta"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Cognome").ToString & " " & DataBinder.Eval(e.Item.DataItem, "Nome").ToString & DataBinder.Eval(e.Item.DataItem, "Rivendi").ToString
            CType(e.Item.FindControl("LbData"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Data").toShortDateString()
            CType(e.Item.FindControl("Lbimpo"), Label).Text = String.Format("{0:N}", DataBinder.Eval(e.Item.DataItem, "Importo"))
            CType(e.Item.FindControl("LbRate"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Rate")
            CType(e.Item.FindControl("Lbnote"), Label).Text = "" & DataBinder.Eval(e.Item.DataItem, "Note").ToString

        End If
        
    End Sub
</script>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<link href="style/sito.css" rel="stylesheet" type="text/css" />
<script src="Scripts/jquery-1.9.1.js" type="text/javascript"></script>
<script type="text/javascript">
    IDmastroAdd = 0;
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


        scrtp = getUrlVar("scrtp");
        if (scrtp > 0) {
            $("#Divordgri").scrollTop(scrtp);
        };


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
                    SAGWEB <span class="style1" style="font-size: small">ver 3.0</span> - Gestione Finanziarie
                </h1>
            </div>
        </div>
        <div class="main">
        <div id="divfinaview" style="border: 1px solid #C0C0C0; position: absolute; width: 160px; top: 155px; height: 387px">
            <div class="DVTXimpu" style="top:0px; left:0px; width:155px; height:45px;" >Finanziaria&nbsp;<div class="DVTXimpusub" style="top:20px; left:0px;">
                <asp:DropDownList ID="CBFina" runat="server"  DataTextField="Finanziaria" DataValueField="IDFinanziaria" AppendDataBoundItems="True" AutoPostBack="True"><asp:ListItem Text="Seleziona ..." Value="0"></asp:ListItem></asp:DropDownList></div></div>
            <div class="DVTXimpu" style="top:45px; left:0px; width:155px; height:40px;" >
                email<br /><asp:Label ID="LBemailfina" runat="server" Text="" ForeColor="Black"></asp:Label>
            </div>
            <div class="DVTXimpu" style="top:85px; left:0px; width:155px; height:40px;" >
                Telefono<br /><asp:Label ID="LBtelfina" runat="server" Text="" ForeColor="Black"></asp:Label>
            </div>
            <div style="position: absolute; top:127px; width: 155px; height: 25px">
            <div class="tastocartella" id="TCnewfina" onclick="Hifinaact.value='add'; $('#divfinaview').css('display','none'); $('#divfinaadd').css('display','block');">New finanz.</div>
            <div class="tastocartella" id="TCmodfina" onclick="Hifinaact.value='mod'; $('#divfinaview').css('display','none'); $('#divfinamod').css('display','block');">Modif.finanz.</div>
            </div>
        </div>
        <div id="divfinamod" style="border: 1px solid #C0C0C0; position: absolute; width: 160px; top: 155px; height: 387px; display:none;">
            <div class="DVTXimpu" style="top:0px; left:0px; width:155px; height:40px; color: #008000;" >Mod. Finanziaria</div>
            <div id="DivTXfina" class="DVTXimpu" style="top:40px; left:0px; width:155px;" >Finanz.<br /><div class="DVTXimpusub" style="left:0px;"><asp:TextBox ID="TXfina" runat="server" Text="" MaxLength="50" Width="140"></asp:TextBox></div></div>
            <div id="DivTXemailfina" class="DVTXimpu" style="top:66px; left:0px; width:155px;" >emailbr /><div class="DVTXimpusub" style="left:0px;"><asp:TextBox ID="TXemailfina" runat="server" Text="" Columns="8" MaxLength="15" Width="100"></asp:TextBox></div></div>
            <div id="DivTXtelfina" class="DVTXimpu" style="top:92px; left:0px; width:155px;" >tel.<br /><div class="DVTXimpusub" style="left:0px;"><asp:TextBox ID="TXtelfina" runat="server" Text="" Columns="8" MaxLength="11" Width="100"></asp:TextBox></div></div>
            <div style="position: absolute; top:118px; width: 155px; height: 25px">
                <asp:Button ID="Button1" runat="server" Text="Salva" CommandName="submit()"  />
            </div>
            <div style="position: absolute; top:144px; width: 155px; height: 25px">
                <div class="tastocartella"  onclick="Hifinaact.value=''; $('#divfinamod').css('display','none'); $('#divfinaview').css('display','block');">Annulla</div>
            </div>
        </div>    
        <div id="divfinaadd" style="border: 1px solid #C0C0C0; position: absolute; width: 160px; top: 155px; height: 387px; display:none;">
            <div class="DVTXimpu" 
                style="top:0px; left:0px; width:155px; height:40px; color: #FF0000;" >Nuova finanz.</div>
            <div id="DivTXfinaadd" class="DVTXimpu" style="top:40px; left:0px; width:155px;" >finanz.<br /><div class="DVTXimpusub" style="left:0px;"><asp:TextBox ID="TXfinaadd" runat="server" Text="" MaxLength="50" Width="140"></asp:TextBox></div></div>
            <div id="DivTXemailfinaadd" class="DVTXimpu" style="top:66px; left:0px; width:155px;" >email<br /><div class="DVTXimpusub" style="left:0px;"><asp:TextBox ID="TXemailfinaadd" runat="server" Text="" Columns="8" MaxLength="15" Width="100"></asp:TextBox></div></div>
            <div id="DivTXtelfinaadd" class="DVTXimpu" style="top:92px; left:0px; width:155px;" >telefono<br /><div class="DVTXimpusub" style="left:0px;"><asp:TextBox ID="TXtelfinaadd" runat="server" Text="" Columns="8" MaxLength="11" Width="100"></asp:TextBox></div></div>
            <asp:Button ID="Button2" runat="server" Text="Button" CommandName="submit()"  />
            <div style="position: absolute; top:118px; width: 155px; height: 25px">
                <asp:Button ID="Button3" runat="server" Text="Salva" CommandName="submit()"  />
            </div>
            <div style="position: absolute; top:144px; width: 155px; height: 25px">
                <div class="tastocartella"  onclick="Hifinaact.value=''; $('#divfinaadd').css('display','none'); $('#divfinaview').css('display','block');">Annulla</div>
            </div>
        </div>    
        <asp:HiddenField ID="Hifinaact" runat="server" />
        
        <div id="divfina">  
          <div id="Divordgri" style="position:absolute; overflow: auto; top:0px; left:0px; width: 100%; height: 100%;">

            <table cellpadding="3" cellspacing="0" border="1" width="100%" style="border-style:solid; border-width:1px; border-color:black">
                <tr>
                <td align="center" width="60">Data</td>
                <td align="center" width="150">Interstatario</td>
                <td align="center" width="60">Importo</td>
                <td align="center" width="60">Rate</td>
                <td align="center" width="60">Stato</td>
                <td align="center">Note</td>
                </tr>
                <asp:Repeater ID="RPfina" runat="server" OnItemDataBound="it_RPfina"> 
                <ItemTemplate>
                    <tr id="or<%# DataBinder.Eval(Container.DataItem, "IDFinanziamento") %>" class="gridaav<%# iif(DataBinder.Eval(Container.DataItem, "operazione")=1," grigreenmark","") %><%# iif(DataBinder.Eval(Container.DataItem, "operazione")=2," griredmark","") %>" style="font-size: small; cursor: pointer; " onclick="expadiv(1,$(this));FREDfina.location.href='finaFRedit.aspx?IDfina=<%# DataBinder.Eval(Container.DataItem, "IDFinanziamento") %>&IDF=<%= request.querystring("IDF") %>&scrtp='+ $('#Divordgri').scrollTop(); ">
                    <td width="60" ><asp:Label id="LbData" Text='' Runat="server"/></td>
                    <td width="150"><asp:Label id="Lbintesta" Text='' Runat="server"/></td>
                    <td width="60" style="text-align: right"><asp:Label id="Lbimpo" Text='' Runat="server"/></td>
                    <td width="60" style="text-align: right"><asp:Label id="LbRate" Text='' Runat="server"/></td>
                    <td width="60" style="text-align: right"><asp:Label id="Lbstato" Text='' Runat="server"/></td>
                    <td ><asp:Label id="Lbnote" Text='' Runat="server"/></td>
                </tr>
 
                </ItemTemplate>
                </asp:Repeater>
            </table>
          </div>
        </div> 
        <div id="diveditfina">
            <iframe name="FREDfina" id="FREDfina" src="finaFRedit.aspx" style="width: 100%; height: 100%;"></iframe>
        </div>
        
        <!-- #INCLUDE FILE="zincmenu.inc" -->
        </div>
    </div>
    </form>
</body>
</html>
