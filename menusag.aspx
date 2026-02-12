<%@ Import Namespace="System.Data.Common" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SQLClient" %>
<%@ Page Language="VB" Debug="true" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd"><html xmlns="http://www.w3.org/1999/xhtml" rows="0">
<script runat="server">
    Sub Page_Load(ByVal Sender As Object, ByVal E As EventArgs)
        Dim queryString As String
        'Dim IDord As Long = CLng("0" & Request.QueryString("IDord"))
        ' Dim actddtfat As String = Request.QueryString("actddtfat") & ""
        ' Dim tipdoc As String = Request.QueryString("tipdoc") & ""
        'Dim IDFat As Long = CLng("0" & Request.QueryString("IDFat"))
        If ("" & Request.QueryString("logout")) = "logout" Then
            Session.Contents.RemoveAll()
        End If
        
        TXpassword.TextMode = TextBoxMode.Password
        
        If ("" & Session("IDAz")) = "" Then
            'Session("IDAz") = 1
            Session.Timeout = 120
            
            
                

            Dim vIDSysUtenti As Integer = 0
            If IsPostBack Then
                Dim TXvalidate As Boolean = True
                If Len(Trim(Request.Form("TXutente").ToString)) = 0 Then
                    TXvalidate = False
                    TXutente.Attributes.Add("Style", "border-color: #FF0000")
                ElseIf Len(Request.Form("TXpassword").ToString) = 0 Then
                    TXvalidate = False
                    TXpassword.Attributes.Add("Style", "border-color: #FF0000")
                End If
                
                If TXvalidate Then
                    ' SysUtenti=database lista utenti con password
                    ' SysConnRel= relazione aziende abbinate a utente
                    If Request.Form("TXmempass") = "on" Then
                        Response.Cookies("www.sagweb.it")("memok") = "1"
                        Response.Cookies("www.sagweb.it")("memutente") = Trim(Request.Form("TXutente").ToString)
                        Response.Cookies("www.sagweb.it")("mempassword") = Trim(Request.Form("TXpassword").ToString)
                    Else
                        Response.Cookies("www.sagweb.it")("memok") = ""
                        Response.Cookies("www.sagweb.it")("memutente") = ""
                        Response.Cookies("www.sagweb.it")("mempassword") = ""
                    End If
                    
                    queryString = "SELECT SysUtenti.IDSysUtenti, SysUtenti.login, SysUtenti.password, ISNULL(COUNT(SysConnRel.IdSysConnRel), 0) AS totAz FROM SysConnRel RIGHT OUTER JOIN SysUtenti ON SysConnRel.IdSysUtenti = SysUtenti.IDSysUtenti GROUP BY SysUtenti.IDSysUtenti, SysUtenti.login, SysUtenti.password HAVING (SysUtenti.login = '" & Trim(Request.Form("TXutente").ToString) & "')"
                    Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim command As New SqlCommand(queryString, connection)
                        connection.Open()
                        Dim reader As SqlDataReader = command.ExecuteReader()
                        Try
                            TXvalidate = False
                            While reader.Read()
                                TXvalidate = True
                                Dim vpassword As String = Trim(reader("password").ToString)
                                Dim vtotAz As Integer = reader("totAz")
                                vIDSysUtenti = reader("IDSysUtenti")
                                If vpassword = Trim(Request.Form("TXpassword").ToString) Then
                                    If vtotAz > 0 Then
                                        Session("multiAz") = vtotAz
                                        Session("IDutente") = vIDSysUtenti
                                    End If
                                Else
                                    TXvalidate = False
                                    TXpassword.Attributes.Add("Style", "border-color: #FF0000")
                                End If
                            End While
                        Finally
                            reader.Close()
                        End Try
                    End Using
                End If
                If TXvalidate Then
                    queryString = "SELECT SysConn.IDSysConn AS IDaz, SysConn.SysConnName FROM SysConnRel INNER JOIN SysConn ON SysConnRel.IDSysConn = SysConn.IDSysConn WHERE (SysConnRel.IdSysUtenti = " & vIDSysUtenti & ") GROUP BY SysConn.SysConnName, SysConn.IDSysConn"
                    Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim command As New SqlCommand(queryString, connection)
                        connection.Open()
                        Dim reader As SqlDataReader = command.ExecuteReader()
                        Try
                            TXvalidate = True
                            While reader.Read() And TXvalidate
                                TXvalidate = False
                                Dim vIDAz As Long = reader("IDAz")
                                Dim vSysConnName As String = reader("SysConnName").ToString
                                Session("IDAz") = vIDAz
                                Session("nomeAz") = vSysConnName
                            End While
                        Finally
                            reader.Close()
                        End Try
                    End Using
                    Dim queryStringB As String = "SELECT CodMaga, NumAssistenza, NumOrdine, OrdBanc, Trasferimento, ricarico, PredBanca, PredFina, tipovistafat, tipovistafat2, ivabase FROM Proggressivi WHERE (IDAz = " & Session("IDAz") & ")"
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
            Else
                
                If (Request.Cookies("www.sagweb.it") IsNot Nothing) Then
                    If (Request.Cookies("www.sagweb.it")("memok") IsNot Nothing) Then
                        
                        If Trim("" & Request.Cookies("www.sagweb.it")("memok")) = "1" Then
                            TXutente.Text = Request.Cookies("www.sagweb.it")("memutente")
                            TXpassword.Attributes.Add("value", Request.Cookies("www.sagweb.it")("mempassword"))
                            'TXpassword.Text = Request.Cookies("www.sagweb.it")("mempassword")
                            TXmempass.Checked = True
                        End If
                    End If
                End If
                
            End If
        End If
        
        Dim SelIDAz As Long = CLng("0" & Request.QueryString("SelIDAz"))
        If SelIDAz > 0 Then
            queryString = "SELECT SysConnName FROM SysConn WHERE (IDSysConn = " & SelIDAz & ")"
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                Try
                    While reader.Read()
                        Dim vSysConnName As String = reader("SysConnName").ToString
                        Session("IDAz") = SelIDAz
                        Session("nomeAz") = vSysConnName
                    End While
                Finally
                    reader.Close()
                End Try
            End Using
            
        End If
        'LBnomeAz.Text = Request.Form("TXmempass")
        
        
        LBnomeAz.Text = Session("nomeAz")
        If Session("multiAz") > 1 Then
            queryString = "SELECT SysConn.IDSysConn, SysConn.SysConnName, SysConn.IDAz FROM SysConnRel INNER JOIN SysConn ON SysConnRel.IDSysConn = SysConn.IDSysConn WHERE (SysConnRel.IdSysUtenti = " & Session("IDutente") & ")"
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                RPAz.DataSource = reader
                RPAz.DataBind()
            End Using
        End If
        
        
        
        
        
    End Sub
    Sub it_RPAz(Sender As Object, e As RepeaterItemEventArgs)
        If (e.Item.ItemType = ListItemType.Item) Or (e.Item.ItemType = ListItemType.AlternatingItem) Then

            CType(e.Item.FindControl("LblisnomeAz"), Label).Text = DataBinder.Eval(e.Item.DataItem, "SysConnName").ToString

        End If
 
    End Sub
</script>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>SAG WEB 3.0 - Menu</title>
</head>
<link href="style/sito.css" rel="stylesheet" type="text/css" />
<script src="Scripts/jquery-1.9.1.js" type="text/javascript"></script>
<script type="text/javascript">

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



        $('#or<%= session("IDAz") %>').addClass('gridaavsel');

    });
</script>
<body>
    <form id="form1" runat="server">
    <div class="page">
        <div class="header">
            <div class="title">
                <h1>
                    SAGWEB <span class="style1" style="font-size: small">ver 3.0</span> - Menu Princiaple
                </h1>
            </div>
            <div class="menusub" style="right: 10px; position: absolute;" onclick="location.href = 'menusag.aspx?logout=logout'">Logout</div>

        </div>
        <div class="main">

            <%If ("" & Session("IDAz")) = "" Then%>
            <div style="top: 0px;left: 0px;width: 950px;height: 542px;position: absolute;">
                <div class="DVTXimpu" style="top:40px; left:40px; width:265px;" >Accesso</div>
                <div class="DVTXimpu" style="top:63px; left:40px; width:265px;" >Nome utente<div class="DVTXimpusub" style="top:0px; left:100px; width:155px; text-align: right;">
                <asp:TextBox ID="TXutente" runat="server" MaxLength="20" ></asp:TextBox></div></div>
                <div class="DVTXimpu" style="top:86px; left:40px; width:265px;" >Password<div class="DVTXimpusub" style="top:0px; left:100px; width:155px; text-align: right;">
                <asp:TextBox ID="TXpassword" runat="server" MaxLength="20" TextMode="SingleLine"></asp:TextBox></div></div>
                <div class="DVTXimpu" style="top:109px; left:40px; width:265px; height:80px" >memorizza password<div class="DVTXimpusub" style="top:0px; left:100px; width:155px; text-align: right;">
                <asp:CheckBox runat="server" ID="TXmempass"></asp:CheckBox></div>

                <div class="DVTXimpusub" style="top:50px; left:100px; width:155px; text-align: right;">
                <asp:Button ID="Button1" runat="server" CausesValidation="False" CommandName="submit()" Text="Accedi" Visible="True" /></div>
                </div>

            </div>
            <%else%>   
            <div style="border: 1px solid #C0C0C0; position: absolute; width: 160px; top: 155px; height: 387px">
            Console:
            <div class="menusub" onclick="location.href = 'console.aspx?act=1'" style="display: block;">Parametri</div>
            </div>
            <div style="top: 0px;left: 170px;width: 780px;height: 542px;position: absolute;">
                <div style="top:0px; left:0px; width:750px; height: 40px; color: #FFFFFF; background-color: #4b6c9e; position: absolute;padding: 0px 0px 0px 20px;" ><asp:Label ID="LBnomeAz" runat="server" Text="Label" Font-Size="X-Large"></asp:Label></div>
                <%If Session("multiAz") > 1 Then%>
                <div id="Divordgri" style="position:absolute; overflow: auto; top:50px; left:0px; width: 300px; height: 100%;">

                <table cellpadding="3" cellspacing="0" border="1" width="100%" style="border-style:solid; border-width:1px; border-color:black">
                <tr>
                <td align="center">Aziende</td>
                </tr>
                <asp:Repeater ID="RPAz" runat="server" OnItemDataBound="it_RPAz"> 
                <ItemTemplate>
                <tr id="or<%# DataBinder.Eval(Container.DataItem, "IDSysConn")%>" class="gridaav" style="font-size: small; cursor: pointer; " onclick="location.href = 'menusag.aspx?SelIDAz=<%# DataBinder.Eval(Container.DataItem, "IDSysConn")%>'">
                    <td ><asp:Label id="LblisnomeAz" Text='' Runat="server"/></td>
                </tr>
 
                </ItemTemplate>
                </asp:Repeater>
                </table>
                </div>
                
                <%End If%>
            </div>
            


        <!-- #INCLUDE FILE="zincmenu.inc" -->
        <%End If%>
        </div>
    </div>
    </form>
</body>
</html>
<%
    '    <add name="SagDBConnectionString" connectionString="Data Source=BANCONE-PC\SQLEXPRESS;Initial Catalog=SagDB;Integrated Security=True" providerName="System.Data.SqlClient" />

    %>