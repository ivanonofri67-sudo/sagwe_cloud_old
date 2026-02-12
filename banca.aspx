<%@ Import Namespace="System.Data.Common" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SQLClient" %>
<%@ Page Language="VB" Debug="true" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd"><html xmlns="http://www.w3.org/1999/xhtml">
<script runat="server">
    Sub Page_Load(ByVal Sender As Object, ByVal E As EventArgs)
        If Request.QueryString("IDB") = "" Then
            Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("banca.aspx?IDB=" & Session("PredBanca")), "&", "~"), "?", "|"))
        End If
        Dim IDB As Long = CInt("0" & Request.QueryString("IDB"))
        If ("" & Session("IDAz")) = "" Then
            Response.Redirect("redirect.aspx?target=top&link=menusag.aspx")
        End If
        Dim IDAz As Long = Session("IDAz")
        Dim queryString As String
        Dim dataini As String = Request.QueryString("dataini")
        Dim datafine As String = Request.QueryString("datafine")
        If dataini = "" Then
            dataini = "01/01/1980"
            
        End If
        If datafine = "" Then
            datafine = "" & Date.Now.ToShortDateString()
            
        End If
        TXDataini.Text = dataini
        TXDatafine.Text = datafine
        Dim dateestra As String = Request.QueryString("dateestra")
        If dateestra <> "" Then
            ' MsgBox(dateestra)
            Dim retIDBan As Long = Request.QueryString("retIDBan")
            Dim retope As Integer = Request.QueryString("retope")
            Dim vestra As Integer
            If Request.QueryString("estra") Then
                vestra = 0
            Else
                vestra = 1
            End If
            
            queryString = "SELECT Proggressivi.OrdBanc FROM Proggressivi WHERE (IDAz=" & IDAz & ")"
            Dim vOrdBan As Long
            Dim vOperazione As Integer = CInt(Request.Form("vOperazione"))
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                Try
                    While reader.Read()
                        vOrdBan = CLng("0" & reader("OrdBanc")) + 1
                    End While
                Finally
                    reader.Close()
                End Try
            End Using
            If (retope > 0 And retope < 4) Then
                queryString = "UPDATE Banca2 SET Banca2.Data = @MyData1, Banca2.Estratto = " & vestra & ", Banca2.OrdBan = @MyData2 WHERE (((Banca2.IDBanca2)=" & retIDBan & "));"
            End If
            If (retope > 3 And retope < 19) Then
                queryString = "UPDATE Banca1 SET Banca1.Data = @MyData1, Banca1.OrdBan = @MyData2 WHERE (((Banca1.IDBanca1)=" & retIDBan & "));"
            End If
            Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim sqlcomm As New SqlCommand
                sqlcomm.Connection = sqlconnection
                sqlcomm.CommandText = (queryString)
                sqlcomm.Parameters.AddWithValue("@MyData1", DateForSQL(dateestra))
                sqlcomm.Parameters.AddWithValue("@MyData2", vOrdBan)
                sqlconnection.Open()
                sqlcomm.ExecuteNonQuery()
                sqlconnection.Close()
                sqlconnection.Dispose()
            End Using
            Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim sqlcomm As New SqlCommand
                sqlcomm.Connection = sqlconnection
                sqlcomm.CommandText = ("UPDATE Proggressivi SET Proggressivi.OrdBanc = @MyData1 WHERE (IDAz=" & IDAz & ")")
                sqlcomm.Parameters.AddWithValue("@MyData1", vOrdBan)
                sqlconnection.Open()
                sqlcomm.ExecuteNonQuery()
                sqlconnection.Close()
                sqlconnection.Dispose()
            End Using
            Session("sesdataestra") = dateestra
                
                
        End If
        
        
        If IsPostBack Then
            
            If CLng(Request.QueryString("IDB")) <> CLng("0" & Request.Form("CBBanca")) Then
                Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("banca.aspx?IDF=" & CLng("0" & Request.Form("CBBanca"))), "&", "~"), "?", "|"))
            End If
            Dim Hibancaact As String = Request.Form("Hibancaact")
            Dim TXvalidate As Boolean = True
            If Hibancaact = "mod" Then
                If Len(Trim(Request.Form("TXBanca"))) = 0 Then
                    TXvalidate = False
                    TXBanca.Attributes.Add("Style", "border-color: #FF0000")
                End If
                If TXvalidate Then
                    Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim sqlcomm As New SqlCommand
                        sqlcomm.Connection = sqlconnection
                        sqlcomm.CommandText = ("UPDATE Banca SET Banca.Banca = @MyData1, Banca.[C/C]= @MyData2, Banca.Telefono =  @MyData3 WHERE (((Banca.IDBanca)=" & IDB & "))")
                        sqlcomm.Parameters.AddWithValue("@MyData1", Trim(Replace(Request.Form("TXBanca"), "'", "''")).ToString)
                        sqlcomm.Parameters.AddWithValue("@MyData2", Trim(Replace(Request.Form("TXcc"), "'", "''")).ToString)
                        sqlcomm.Parameters.AddWithValue("@MyData3", Trim(Replace(Request.Form("TXtelbanca"), "'", "''")).ToString)
                        sqlconnection.Open()
                        sqlcomm.ExecuteNonQuery()
                        sqlconnection.Close()
                        sqlconnection.Dispose()
                    End Using
                    Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("banca.aspx?IDB=" & IDB), "&", "~"), "?", "|"))
                End If
            End If
            If Hibancaact = "add" Then
                If Len(Trim(Request.Form("TXBancaadd"))) = 0 Then
                    TXvalidate = False
                    TXBanca.Attributes.Add("Style", "border-color: #FF0000")
                End If
                If TXvalidate Then
                    Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim sqlcomm As New SqlCommand
                        sqlcomm.Connection = sqlconnection
                        sqlcomm.CommandText = ("INSERT INTO Banca (Banca, [C/C], Telefono, IDAz) VALUES(@MyData1, @MyData2, @MyData3, " & IDAz & ")")
                        sqlcomm.Parameters.AddWithValue("@MyData1", Trim(Replace(Request.Form("TXBancaadd"), "'", "''")).ToString)
                        sqlcomm.Parameters.AddWithValue("@MyData2", Trim(Replace(Request.Form("TXccadd"), "'", "''")).ToString)
                        sqlcomm.Parameters.AddWithValue("@MyData3", Trim(Replace(Request.Form("TXtelbancaadd"), "'", "''")).ToString)
                        sqlconnection.Open()
                        sqlcomm.ExecuteNonQuery()
                        sqlconnection.Close()
                        sqlconnection.Dispose()
                    End Using
                    Dim Mmax As Long
                    queryString = "SELECT MAX(IDBanca) AS Mmax FROM Banca"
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
                    Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("banca.aspx?IDB=" & Mmax), "&", "~"), "?", "|"))
                End If
            End If
            
        End If

        queryString = "SELECT Banca.IDBanca, Banca.Banca FROM Banca WHERE (IDAz=" & IDAz & ")"
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            CBBanca.DataSource = reader
            CBBanca.DataBind()
        End Using
        CBBanca.SelectedValue = IDB
        queryString = "SELECT Banca, [C/C], Telefono FROM Banca WHERE (IDBanca = " & IDB & ")"
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            Try
                While reader.Read()
                    CType(FindControl("Lbcc"), Label).Text = reader("C/C")
                    CType(FindControl("Lbtelbanca"), Label).Text = reader("Telefono")
                    TXBanca.Text = reader("Banca")
                    TXcc.Text = reader("C/C")
                    TXtelbanca.Text = reader("Telefono")
                End While
            Finally
                reader.Close()
            End Try
        End Using
        queryString = "SELECT Banca1.IDBanca1, Banca1.Data, Banca1.Descrizione, Banca1.Operazione, Banca1.Dare , Banca1.Avere, Banca1.IDBanca, Banca1.Data AS Expr1, '     ' AS Expr2, Null AS Expr3, Null AS Expr4, 1 AS Estratto, Banca1.OrdBan FROM Banca1 WHERE (((Banca1.IDBanca)=" & IDB & ") and (Banca1.Data between '" & DateForSQL(CDate(dataini)) & "' and '" & DateForSQL(CDate(datafine)) & "')) UNION SELECT Banca2.IDBanca2, Banca2.Data, Banca2.Descrizione, Banca2.Operazione, 0 AS Expr1, Banca2.Importo, Banca2.IDBanca, Banca2.DataEmissione, Banca2.Numero, Ditte.Ditta, Banca2.IDDitta,  ISNULL(Banca2.Estratto, 0) AS Estratto, Banca2.OrdBan FROM Banca2 INNER JOIN Ditte ON Banca2.IDDitta = Ditte.IDDitta WHERE (((Banca2.IDBanca)=" & IDB & ") and (Banca2.Data between '" & DateForSQL(CDate(dataini)) & "' and '" & DateForSQL(CDate(datafine)) & "')) ORDER BY Data, OrdBan;"
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            RPbanca.DataSource = reader
            RPbanca.DataBind()
        End Using
        queryString = "SELECT { fn IFNULL(SUM(Dare), 0) } AS Totdare, { fn IFNULL(SUM(Avere), 0) } AS Totavere FROM (SELECT Banca1.IDBanca1, Banca1.Data, Banca1.Descrizione, Banca1.Operazione, Banca1.Dare , Banca1.Avere, Banca1.IDBanca, Banca1.Data AS Expr1, '     ' AS Expr2, Null AS Expr3, Null AS Expr4, 1 AS Estratto, Banca1.OrdBan FROM Banca1 WHERE (((Banca1.IDBanca)=" & IDB & ")) UNION SELECT Banca2.IDBanca2, Banca2.Data, Banca2.Descrizione, Banca2.Operazione, 0 AS Expr1, Banca2.Importo, Banca2.IDBanca, Banca2.DataEmissione, Banca2.Numero, Ditte.Ditta, Banca2.IDDitta,  ISNULL(Banca2.Estratto, 0) AS Estratto, Banca2.OrdBan FROM Banca2 INNER JOIN Ditte ON Banca2.IDDitta = Ditte.IDDitta WHERE ((Banca2.IDBanca)=" & IDB & ")) AS derivedtbl_1 WHERE (Data between '" & DateForSQL(CDate(dataini)) & "' and '" & DateForSQL(CDate(datafine)) & "')"
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            Try
                While reader.Read()
                    CType(FindControl("LbTotdare"), Label).Text = String.Format("{0:N}", reader("Totdare"))
                    CType(FindControl("LbTotavere"), Label).Text = String.Format("{0:N}", reader("Totavere"))
                    If reader("Totdare") - reader("Totavere") < 0 Then
                        CType(FindControl("LBsaldotot"), Label).ForeColor = Drawing.Color.Red
                    End If
                    CType(FindControl("LBsaldotot"), Label).Text = String.Format("{0:N}", reader("Totdare") - reader("Totavere"))
                End While
            Finally
                reader.Close()
            End Try
        End Using
        queryString = "SELECT { fn IFNULL(SUM(Dare), 0) } AS Totdare, { fn IFNULL(SUM(Avere), 0) } AS Totavere FROM (SELECT Banca1.IDBanca1, Banca1.Data, Banca1.Descrizione, Banca1.Operazione, Banca1.Dare , Banca1.Avere, Banca1.IDBanca, Banca1.Data AS Expr1, '     ' AS Expr2, Null AS Expr3, Null AS Expr4, 1 AS Estratto, Banca1.OrdBan FROM Banca1 WHERE (((Banca1.IDBanca)=" & IDB & ")) UNION SELECT Banca2.IDBanca2, Banca2.Data, Banca2.Descrizione, Banca2.Operazione, 0 AS Expr1, Banca2.Importo, Banca2.IDBanca, Banca2.DataEmissione, Banca2.Numero, Ditte.Ditta, Banca2.IDDitta,  ISNULL(Banca2.Estratto, 0) AS Estratto, Banca2.OrdBan FROM Banca2 INNER JOIN Ditte ON Banca2.IDDitta = Ditte.IDDitta WHERE ((Banca2.IDBanca)=" & IDB & ")) AS derivedtbl_1 WHERE (Estratto = 1) AND (Data between '" & DateForSQL(CDate(dataini)) & "' and '" & DateForSQL(CDate(datafine)) & "')"
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            Try
                While reader.Read()
                    CType(FindControl("LBTotestraavere"), Label).Text = String.Format("{0:N}", reader("Totavere"))
                    If reader("Totdare") - reader("Totavere") < 0 Then
                        CType(FindControl("LBsaldotot"), Label).ForeColor = Drawing.Color.Red
                    End If
                    CType(FindControl("LBsaldoestratto"), Label).Text = String.Format("{0:N}", reader("Totdare") - reader("Totavere"))
                    
                End While
            Finally
                reader.Close()
            End Try
        End Using
    
    End Sub
    

    Sub it_RPbanca(Sender As Object, e As RepeaterItemEventArgs)
        If (e.Item.ItemType = ListItemType.Item) Or (e.Item.ItemType = ListItemType.AlternatingItem) Then
            Dim deflinea As String = DataBinder.Eval(e.Item.DataItem, "Operazione").ToString
            Select Case deflinea
                Case "1"
                    deflinea = "Ass.n°" & DataBinder.Eval(e.Item.DataItem, "Expr2").ToString & " (" & DataBinder.Eval(e.Item.DataItem, "Expr1").toShortDateString() & ") " & DataBinder.Eval(e.Item.DataItem, "Expr3").ToString & " : " & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "2"
                    deflinea = "RiBa" & " (" & DataBinder.Eval(e.Item.DataItem, "Expr1").toShortDateString() & ") " & DataBinder.Eval(e.Item.DataItem, "Expr3").ToString & " : " & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "3"
                    deflinea = "Bonifico : " & DataBinder.Eval(e.Item.DataItem, "Expr3").ToString & " : " & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "4"
                    deflinea = "Versamento : " & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "5"
                    deflinea = "Prelievo : " & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "7"
                    deflinea = "Pos : " & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "9"
                    deflinea = "Vers.Cessioni: " & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "10"
                    deflinea = "Effetti Scontati: " & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "11"
                    deflinea = DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "12"
                    deflinea = "Accred.Riba : " & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
                Case "18"
                    deflinea = "Accred.Bonif.: " & DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
            End Select
            CType(e.Item.FindControl("LbDescri"), Label).Text = deflinea
            CType(e.Item.FindControl("LbData"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Data").toShortDateString()
            CType(e.Item.FindControl("LbDare"), Label).Text = String.Format("{0:N}", DataBinder.Eval(e.Item.DataItem, "Dare"))
            CType(e.Item.FindControl("LbAvere"), Label).Text = String.Format("{0:N}", DataBinder.Eval(e.Item.DataItem, "Avere"))
            'If DataBinder.Eval(e.Item.DataItem, "Estratto") Then
            '  CType(e.Item.FindControl("or" & DataBinder.Eval(e.Item.DataItem, "Operazione") & "-" & DataBinder.Eval(e.Item.DataItem, "IDBanca1")), HtmlGenericControl).Attributes.Add("class", "gridaavmark")

            'End If
            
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


        $("#<%= TXDataini.ClientID %>").datepicker();
        $("#<%= TXDatafine.ClientID %>").datepicker();


        retIDBan = getUrlVar("retIDBan");
        retope = getUrlVar("retope");
        estra = getUrlVar("estra");
        if (retIDBan > 0) {
            if (estra == "False") {
                expadiv(2, $("#or" + retope + "-" + retIDBan));
            } else {
                expadiv(1, $("#or" + retope + "-" + retIDBan));
            }
            FREDbanca.location.href = 'bancaFRedit.aspx?IDBan=' + retIDBan + '&IDB=' + getUrlVar("IDB") + "&opesel=" + retope + "&scrtp=" + $('#Divordgri').scrollTop()
        }

        scrtp = getUrlVar("scrtp");
        if (scrtp > 0) {
            $("#Divordgri").scrollTop(scrtp);
        };
    });


    function expadiv(clk, oj) {

        if (ojsele != "") {

            $(ojsele).removeClass('gridaavsel');
            if (ojsele2 == 2) { $(ojsele).addClass('gridaavmark'); };
        };
        ojsele = oj;
        ojsele2 = clk;
        $(ojsele).addClass('gridaavsel');
        if (ojsele2 == 2) { $(ojsele).removeClass('gridaavmark'); };
        
        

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
                    SAGWEB <span class="style1" style="font-size: small">ver 3.0</span> - Conti Correnti
                </h1>
            </div>
        </div>
        <div class="main">

        <div id="divbancaview" style="border: 1px solid #C0C0C0; position: absolute; width: 160px; top: 155px; height: 387px">
            <div class="DVTXimpu" style="top:0px; left:0px; width:155px; height:45px;" >Banca&nbsp;<div class="DVTXimpusub" style="top:20px; left:0px;">
                <asp:DropDownList ID="CBBanca" runat="server"  DataTextField="Banca" DataValueField="IDBanca" AppendDataBoundItems="True" AutoPostBack="True"><asp:ListItem Text="Seleziona ..." Value="0"></asp:ListItem></asp:DropDownList></div></div>
            <div class="DVTXimpu" style="top:45px; left:0px; width:155px; height:40px;" >
                N.Conto<br /><asp:Label ID="LBcc" runat="server" Text="" ForeColor="Black"></asp:Label>
            </div>
            <div class="DVTXimpu" style="top:85px; left:0px; width:155px; height:40px;" >
                Telefono<br /><asp:Label ID="LBtelbanca" runat="server" Text="" ForeColor="Black"></asp:Label>
            </div>
            <div style="position: absolute; top:127px; width: 155px; height: 25px">
            <div class="tastocartella" id="TCnewbanca" onclick="Hibancaact.value='add'; $('#divbancaview').css('display','none'); $('#divbancaadd').css('display','block');">New Banca</div>
            <div class="tastocartella" id="TCmodbanca" onclick="Hibancaact.value='mod'; $('#divbancaview').css('display','none'); $('#divbancamod').css('display','block');">Modif.Banca</div>
            </div>
        </div>
        <div id="divbancamod" style="border: 1px solid #C0C0C0; position: absolute; width: 160px; top: 155px; height: 387px; display:none;">
            <div class="DVTXimpu" style="top:0px; left:0px; width:155px; height:40px; color: #008000;" >Modifica Banca</div>
            <div id="DivTXBanca" class="DVTXimpu" style="top:40px; left:0px; width:155px;" >Banca<br /><div class="DVTXimpusub" style="left:0px;"><asp:TextBox ID="TXBanca" runat="server" Text="" MaxLength="50" Width="140"></asp:TextBox></div></div>
            <div id="DivTXcc" class="DVTXimpu" style="top:66px; left:0px; width:155px;" >n.Conto<br /><div class="DVTXimpusub" style="left:0px;"><asp:TextBox ID="TXcc" runat="server" Text="" Columns="8" MaxLength="15" Width="100"></asp:TextBox></div></div>
            <div id="DivTXtelbanca" class="DVTXimpu" style="top:92px; left:0px; width:155px;" >Banca<br /><div class="DVTXimpusub" style="left:0px;"><asp:TextBox ID="TXtelbanca" runat="server" Text="" Columns="8" MaxLength="11" Width="100"></asp:TextBox></div></div>
            <div style="position: absolute; top:118px; width: 155px; height: 25px">
                <asp:Button ID="Button1" runat="server" Text="Salva" CommandName="submit()"  />
            </div>
            <div style="position: absolute; top:144px; width: 155px; height: 25px">
                <div class="tastocartella"  onclick="Hibancaact.value=''; $('#divbancamod').css('display','none'); $('#divbancaview').css('display','block');">Annulla</div>
            </div>
        </div>    
        <div id="divbancaadd" style="border: 1px solid #C0C0C0; position: absolute; width: 160px; top: 155px; height: 387px; display:none;">
            <div class="DVTXimpu" 
                style="top:0px; left:0px; width:155px; height:40px; color: #FF0000;" >Nuova Banca</div>
            <div id="DivTXBancaadd" class="DVTXimpu" style="top:40px; left:0px; width:155px;" >Banca<br /><div class="DVTXimpusub" style="left:0px;"><asp:TextBox ID="TXBancaadd" runat="server" Text="" MaxLength="50" Width="140"></asp:TextBox></div></div>
            <div id="DivTXccadd" class="DVTXimpu" style="top:66px; left:0px; width:155px;" >n.Conto<br /><div class="DVTXimpusub" style="left:0px;"><asp:TextBox ID="TXccadd" runat="server" Text="" Columns="8" MaxLength="15" Width="100"></asp:TextBox></div></div>
            <div id="DivTXtelbancaadd" class="DVTXimpu" style="top:92px; left:0px; width:155px;" >Banca<br /><div class="DVTXimpusub" style="left:0px;"><asp:TextBox ID="TXtelbancaadd" runat="server" Text="" Columns="8" MaxLength="11" Width="100"></asp:TextBox></div></div>
            <asp:Button ID="Button2" runat="server" Text="Button" CommandName="submit()"  />
            <div style="position: absolute; top:118px; width: 155px; height: 25px">
                <asp:Button ID="Button3" runat="server" Text="Salva" CommandName="submit()"  />
            </div>
            <div style="position: absolute; top:144px; width: 155px; height: 25px">
                <div class="tastocartella"  onclick="Hibancaact.value=''; $('#divbancaadd').css('display','none'); $('#divbancaview').css('display','block');">Annulla</div>
            </div>
        </div>    
        <asp:HiddenField ID="Hibancaact" runat="server" />
        
        <div id="divtotali" style="border: 1px solid #C0C0C0; position: absolute; width: 160px; top: 325px; height: 120px;">Totali
            <div class="DVTXimpu" style="top:20px; left:0px; width:155px;" >Dare<div class="DVTXimpusub" style="left:60px; width:90px; text-align: right;">
            <asp:Label ID="LBTotdare" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
            <div class="DVTXimpu" style="top:40px; left:0px; width:155px;" >Avere Tot.<div class="DVTXimpusub" style="left:60px; width:90px; text-align: right;">
            <asp:Label ID="LBTotavere" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
            <div class="DVTXimpu" style="top:60px; left:0px; width:155px;" >Avere estratto<div class="DVTXimpusub" style="left:60px; width:90px; text-align: right;">
            <asp:Label ID="LBTotestraavere" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
            <div class="DVTXimpu" style="top:80px; left:0px; width:155px;" >Saldo Tot.<div class="DVTXimpusub" style="left:60px; width:90px; text-align: right; font-weight: bold;">
            <asp:Label ID="LBsaldotot" runat="server" Text="0,00" ForeColor="Green"></asp:Label></div></div>
            <div class="DVTXimpu" style="top:100px; left:0px; width:155px;" >Saldo estratto<div class="DVTXimpusub" style="left:60px; width:90px; text-align: right; font-weight: bold;">
            <asp:Label ID="LBsaldoestratto" runat="server" Text="0,00" ForeColor="Green"></asp:Label></div></div>
        </div>
        <div id="div1" style="border: 1px solid #C0C0C0; position: absolute; width: 160px; top: 450px; height: 90px;">Filtro
            <div id="DivTXDataini" class="DVTXimpu" style="top:20px; left:0px; width:155px;" >Data inizio<div class="DVTXimpusub" style="left:60px;"><asp:TextBox ID="TXDataini" runat="server" Text="" MaxLength="8" Width="70"></asp:TextBox></div></div>
            <div id="DivTXDatafine" class="DVTXimpu" style="top:40px; left:0px; width:155px;" >Data fine<div class="DVTXimpusub" style="left:60px;"><asp:TextBox ID="TXDatafine" runat="server" Text="" MaxLength="8" Width="70"></asp:TextBox></div></div>
            <div style="top:65px; left:0px; width:155px; position: absolute;" >
                <div class="tastocartella"  onclick="location.href = 'banca.aspx?IDB=<%= Request.QueryString("IDB") %>&dataini=' + $('#TXDataini').val() + '&datafine='+ $('#TXDatafine').val()">Applica</div>
            </div>
        </div>
        <div id="divbanca">  
          <div id="Divordgri" style="position:absolute; overflow: auto; top:0px; left:0px; width: 460px; height: 540px;">

            <table cellpadding="3" cellspacing="0" border="1" width="100%" style="border-style:solid; border-width:1px; border-color:black">
                <tr>
                <td align="center" width="60">Data</td>
                <td align="center">Descrizione</td>
                <td align="center" width="60">Dare</td>
                <td align="center" width="60">Avere</td>
                </tr>
                <asp:Repeater ID="RPbanca" runat="server" OnItemDataBound="it_RPbanca"> 
                <ItemTemplate>
                    <tr id="or<%# DataBinder.Eval(Container.DataItem, "Operazione")%>-<%# DataBinder.Eval(Container.DataItem, "IDBanca1") %>" class="gridaav<%# iif(DataBinder.Eval(Container.DataItem, "Estratto")," gridaavmark","") %>" style="font-size: small; cursor: pointer; " onclick="expadiv(<%# iif(DataBinder.Eval(Container.DataItem, "Estratto"),"2","1") %>,$(this));FREDbanca.location.href='bancaFRedit.aspx?IDB=<%= request.querystring("IDB") %>&IDBan=<%# DataBinder.Eval(Container.DataItem, "IDBanca1")%>&opesel=<%# DataBinder.Eval(Container.DataItem, "Operazione")%>&scrtp='+ $('#Divordgri').scrollTop(); IDmastroAdd=<%# DataBinder.Eval(Container.DataItem, "IDBanca1")%>; ">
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
        <div id="diveditbanca">
            <div style="position: absolute; width: 300px; height: 20px">
            <div class="tastocartella" id="TCnewver" onclick="FREDbanca.location.href='bancaFRedit.aspx?IDBan=0&IDB=<%= Request.QueryString("IDB") %>&act=newver&opesel=4&scrtp='+ $('#Divordgri').scrollTop(); $(this).addClass('tastocartellasel');$('#TCnewope').removeClass('tastocartellasel');">New Versamento</div>
            <div class="tastocartella" id="TCnewope" onclick="FREDbanca.location.href='bancaFRedit.aspx?IDBan=0&IDB=<%= Request.QueryString("IDB") %>&act=newver&opesel=11&scrtp='+ $('#Divordgri').scrollTop(); $(this).addClass('tastocartellasel');$('#TCnewver').removeClass('tastocartellasel');">New Operazione</div>
            </div>
            <div style="position: absolute; top: 20px;">
        	    <iframe name="FREDbanca" id="FREDbanca" src="bancaFRedit.aspx" style="width: 300px; height: 515px;"></iframe>
            </div>
        </div>

        <!-- #INCLUDE FILE="zincmenu.inc" -->
        </div>
    </div>
    </form>
</body>
</html>
