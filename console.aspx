<%@ Import Namespace="System.Data.Common" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SQLClient" %>
<%@ Page Language="VB" Debug="true" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd"><html xmlns="http://www.w3.org/1999/xhtml">
<script runat="server">
    Sub Page_Load(ByVal Sender As Object, ByVal E As EventArgs)
        Dim act As Integer = CInt("0" & Request.QueryString("act"))
        Dim start As String = "" & Request.QueryString("start")
        'Dim IDD As Long = CLng("0" & Request.QueryString("IDD"))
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
        
        
        Select Case act
            Case 1
                LBtitoloconsole.Text = "Gestione Parametri Azienda"
                If IsPostBack Then
                    Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim sqlcomm As New SqlCommand
                        sqlcomm.Connection = sqlconnection
                        sqlcomm.CommandText = ("UPDATE Proggressivi SET Proggressivi.ricarico= @MyData1, Proggressivi.ivabase= @MyData2, Proggressivi.PredBanca= @MyData3, Proggressivi.PredFina= @MyData4 WHERE (((Proggressivi.IDAz)=" & IDAz & "));")
                        sqlcomm.Parameters.AddWithValue("@MyData1", CInt("0" & Request.Form("TXricarico")))
                        sqlcomm.Parameters.AddWithValue("@MyData2", CInt("0" & Request.Form("TXivabase")))
                        sqlcomm.Parameters.AddWithValue("@MyData3", Request.Form("CBPredBanca"))
                        sqlcomm.Parameters.AddWithValue("@MyData4", Request.Form("CBPredFina"))
                        sqlconnection.Open()
                        sqlcomm.ExecuteNonQuery()
                        sqlconnection.Close()
                        sqlconnection.Dispose()
                    End Using
                    Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("console.aspx?act=" & act), "&", "~"), "?", "|"))
                End If
                queryString = "SELECT Banca.IDBanca, Banca.Banca FROM Banca WHERE (IDAz=" & IDAz & ")"
                Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                    Dim command As New SqlCommand(queryString, connection)
                    connection.Open()
                    Dim reader As SqlDataReader = command.ExecuteReader()
                    CBPredBanca.DataSource = reader
                    CBPredBanca.DataBind()
                End Using
                queryString = "SELECT Finanziarie.IDFinanziaria, Finanziarie.Finanziaria FROM Finanziarie WHERE (IDAz=" & IDAz & ")"
                Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                    Dim command As New SqlCommand(queryString, connection)
                    connection.Open()
                    Dim reader As SqlDataReader = command.ExecuteReader()
                    CBPredFina.DataSource = reader
                    CBPredFina.DataBind()
                End Using
                queryString = "SELECT ISNULL(ricarico, 0) as ricarico, ISNULL(ivabase, 0) AS ivabase, ISNULL(PredBanca, 0) AS PredBanca, ISNULL(PredFina, 0) AS PredFina FROM Proggressivi WHERE (IDAz = " & IDAz & ")"
                Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                    Dim command As New SqlCommand(queryString, connection)
                    connection.Open()
                    Dim reader As SqlDataReader = command.ExecuteReader()
                    Try
                        While reader.Read()
                            TXricarico.Text = reader("ricarico")
                            TXivabase.Text = reader("ivabase")
                            CBPredBanca.SelectedValue = reader("PredBanca")
                            CBPredFina.SelectedValue = reader("PredFina")
                            
                        End While
                    Finally
                        reader.Close()
                    End Try
                End Using
                
                
                
                
        End Select
        
        If start = "start" Then
            If act = 1000 Then
                Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                    Dim sqlcomm As New SqlCommand
                    sqlcomm.Connection = sqlconnection
                    sqlcomm.CommandText = ("UPDATE  Scheda  SET  Impnoiv = Dare/1.2")
                    ' sqlcomm.Parameters.AddWithValue("@MyData1", Trim(Replace(Request.Form("TXBanca"), "'", "''")).ToString)
                    sqlconnection.Open()
                    sqlcomm.ExecuteNonQuery()
                    sqlconnection.Close()
                    sqlconnection.Dispose()
                End Using
            End If
            Response.Redirect("menusag.aspx")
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
                    SAGWEB <span class="style1" style="font-size: small">ver 3.0</span> - Console
                </h1>
            </div>
        </div>
        <div class="main">
            <div style="border: 1px solid #C0C0C0; position: absolute; width: 160px; top: 155px; height: 387px">
            Console:
            <div class="menusub" onclick="location.href = 'console.aspx?act=1'" style="display: block;">Parametri</div>
            </div>
            <div style="top: 0px;left: 170px;width: 780px;height: 542px;position: absolute;">
                <div style="top:0px; left:0px; width:750px; height: 40px; color: #FFFFFF; background-color: #4b6c9e; position: absolute;padding: 0px 0px 0px 20px;" ><asp:Label ID="LBtitoloconsole" runat="server" Text="Label" Font-Size="X-Large"></asp:Label></div>
                <div class="DVTXimpu" style="top:45px; left:0px; width:355px; height:22px;" >Ricarico Base : <div class="DVTXimpusub" style="top:0px; left:150px;">
                <asp:TextBox ID="TXricarico" runat="server" MaxLength="5" Columns="1" Text="0"></asp:TextBox>%</div></div>
                <div class="DVTXimpu" style="top:70px; left:0px; width:355px; height:22px;" >IVA Base : <div class="DVTXimpusub" style="top:0px; left:150px;">
                <asp:TextBox ID="TXivabase" runat="server" MaxLength="5" Columns="1" Text="0"></asp:TextBox>%</div></div>
                <div class="DVTXimpu" style="top:95px; left:0px; width:355px; height:22px;" >Banca Principale : <div class="DVTXimpusub" style="top:0px; left:150px;">
                <asp:DropDownList ID="CBPredBanca" runat="server"  DataTextField="Banca" DataValueField="IDBanca" AppendDataBoundItems="True" AutoPostBack="True"><asp:ListItem Text="Seleziona ..." Value="0"></asp:ListItem></asp:DropDownList></div></div>
                <div class="DVTXimpu" style="top:120px; left:0px; width:355px; height:22px;" >Finanziaria Principale : <div class="DVTXimpusub" style="top:0px; left:150px;">
                <asp:DropDownList ID="CBPredFina" runat="server"  DataTextField="Finanziaria" DataValueField="IDFinanziaria" AppendDataBoundItems="True" AutoPostBack="True"><asp:ListItem Text="Seleziona ..." Value="0"></asp:ListItem></asp:DropDownList></div></div>
                <div class="DVTXimpu" style="top:145px; left:0px; width:355px; height:22px;" ><div class="DVTXimpusub" style="top:0px; left:150px;">
                <div class="tastocartella" style="left:0px; top:0px;" onclick="submit()">Salva</div></div></div>


            </div>
         
        
        
        <!-- #INCLUDE FILE="zincmenu.inc" -->
        </div>
    </div>
    </form>
</body>
</html>
