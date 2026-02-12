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
        Dim dataini As String = Request.QueryString("dataini")
        Dim datafine As String = Request.QueryString("datafine")
        Dim ordinamento As Integer = CInt("0" & Request.QueryString("ordinamento"))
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
        
        Dim filtxt As String = ""
        Select Case ordinamento
            Case 1
                filtxt = filtxt & " ORDER BY Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.Rivendi "
            Case 2
                filtxt = filtxt & " ORDER BY Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.Rivendi DESC "
            Case 3
                filtxt = filtxt & " ORDER BY daretot "
            Case 4
                filtxt = filtxt & " ORDER BY daretot DESC "
            Case 5
                filtxt = filtxt & " ORDER BY Saveretot "
            Case 6
                filtxt = filtxt & " ORDER BY averetot DESC "
            Case 7
                filtxt = filtxt & " ORDER BY saldotot "
            Case 8
                filtxt = filtxt & " ORDER BY saldotot DESC "
        End Select

        
        
        queryString = "SELECT Anagrafico.IDClienti, Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.Rivendi, ISNULL(SUM(derivedtbl_1.darex), 0) AS daretot, ISNULL(SUM(derivedtbl_1.averex), 0) AS averetot, ISNULL(SUM(derivedtbl_1.darex), 0) - ISNULL(SUM(derivedtbl_1.averex), 0) AS saldotot FROM Anagrafico LEFT OUTER JOIN (SELECT IdRiga, IDCliente, ISNULL(Dare, 0) AS darex, 0 AS averex FROM Scheda WHERE (Data BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') UNION SELECT IDDaAv, IDCliente, { fn IFNULL(Dare, 0) } AS darex, { fn IFNULL(Avere, 0) } AS averex FROM DaAv WHERE (Data BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') UNION SELECT IDFinanziamento, IDCliente, 0 AS Expr2, Importo AS Expr1 FROM Finanziamenti WHERE (Operazione = 1) AND (Data BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "')) AS derivedtbl_1 ON Anagrafico.IDClienti = derivedtbl_1.IDCliente WHERE (Anagrafico.IDAz = " & IDAz & ") GROUP BY Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.Rivendi, Anagrafico.IDClienti " & filtxt
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            RPreport.DataSource = reader
            RPreport.DataBind()
        End Using
        
        queryString = "SELECT ISNULL(SUM(derivedtbl_1.darex), 0) AS daretot, ISNULL(SUM(derivedtbl_1.averex), 0) AS averetot FROM Anagrafico LEFT OUTER JOIN (SELECT IdRiga, IDCliente, ISNULL(Dare, 0) AS darex, 0 AS averex FROM Scheda WHERE (Data BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') UNION SELECT IDDaAv, IDCliente, { fn IFNULL(Dare, 0) } AS darex, { fn IFNULL(Avere, 0) } AS averex FROM DaAv WHERE (Data BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') UNION SELECT IDFinanziamento, IDCliente, 0 AS Expr2, Importo AS Expr1 FROM Finanziamenti WHERE (Operazione = 1) AND (Data BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "')) AS derivedtbl_1 ON Anagrafico.IDClienti = derivedtbl_1.IDCliente WHERE (Anagrafico.IDAz = " & IDAz & ") "
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            Try
                While reader.Read()
                    Dim vtotdare As Single = CSng(reader("daretot"))
                    Dim vtotavere As Single = CSng(reader("averetot"))

                    CType(FindControl("LBtotdare"), Label).Text = String.Format("{0:N}", vtotdare)
                    CType(FindControl("LBtotavere"), Label).Text = String.Format("{0:N}", vtotavere)
                    CType(FindControl("LBtotsaldo"), Label).Text = String.Format("{0:N}", vtotdare - vtotavere)


                End While
            Finally
                reader.Close()
            End Try
        End Using
        
        
        
    End Sub
    
    Sub it_RPreport(Sender As Object, e As RepeaterItemEventArgs)
        If (e.Item.ItemType = ListItemType.Item) Or (e.Item.ItemType = ListItemType.AlternatingItem) Then
            
            CType(e.Item.FindControl("LbCliente"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Cognome").ToString & " " & DataBinder.Eval(e.Item.DataItem, "Nome").ToString & DataBinder.Eval(e.Item.DataItem, "Rivendi").ToString
          
            CType(e.Item.FindControl("Lbdare"), Label).Text = String.Format("{0:N}", CSng(DataBinder.Eval(e.Item.DataItem, "daretot")))
            CType(e.Item.FindControl("Lbavere"), Label).Text = String.Format("{0:N}", CSng(DataBinder.Eval(e.Item.DataItem, "averetot")))
            CType(e.Item.FindControl("Lbsaldo"), Label).Text = String.Format("{0:N}", CSng(DataBinder.Eval(e.Item.DataItem, "daretot")) - CSng(DataBinder.Eval(e.Item.DataItem, "averetot")))

            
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
                    SAGWEB <span class="style1" style="font-size: small">ver 3.0</span> - Report Dare/Avere Clienti
                </h1>
            </div>
        </div>

        <div class="main">

        <div id="divmagafiltri" style="border: 1px solid #C0C0C0; position: absolute; width: 160px; top: 155px; height: 287px">Filtro
            <div class="DVTXimpu" style="top:20px; left:0px; width:155px;" >Data inizio<div class="DVTXimpusub" style="left:60px;"><asp:TextBox ID="TXDataini" runat="server" Text="" MaxLength="8" Width="70"></asp:TextBox></div></div>
            <div class="DVTXimpu" style="top:40px; left:0px; width:155px;" >Data fine<div class="DVTXimpusub" style="left:60px;"><asp:TextBox ID="TXDatafine" runat="server" Text="" MaxLength="8" Width="70"></asp:TextBox></div></div>
            
            
            <div style="top:145px; left:0px; width:155px; position: absolute;" >
                <div class="tastocartella"  onclick="location.href = 'repdareavere.aspx?dataini=' + $('#TXDataini').val() + '&datafine='+ $('#TXDatafine').val() ">Applica</div>
            </div>

        </div>
        
        <div id="div1" style="border: 1px solid #C0C0C0; position: absolute; width: 950px; top: 450px; height: 105px">
        <div class="DVTXimpu" style="top:0px; left:0px; width:205px;" >Tot.Dare<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBtotdare" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
        <div class="DVTXimpu" style="top:20px; left:0px; width:205px;" >Tot.Avere<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBtotavere" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
        <div class="DVTXimpu" style="top:40px; left:0px; width:205px;" >Saldo<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBtotsaldo" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
        
        <div style="border: 1px solid #808080; top:0px; left:630px; width:305px; position: absolute; height: 30px; cursor: pointer;" onclick=" $('#divgraph1').css('display','block');"><img src="images/icograph.jpg" alt="Apri Grafico" /><div class="DVTXimpusub" style="top:0px; left:45px; width:205px; text-align: left;">Grafico</div></div>


        </div>
        
         


        
        <div id="divreport">  
        <div id="Divordgri" style="position:absolute; overflow: auto; top:0px; left:0px; width: 100%; height: 100%;">

            <table cellpadding="3" cellspacing="0" border="1" width="100%" style="border-style:solid; border-width:1px; border-color:black">
                <tr>
                <td align="center">
                <%If Request.QueryString("ordinamento") = "1" Then%>
                <div style="float: left"><img src="images/fredw.gif" alt="ordina crescente" /></div><div class="rpbilaordtit" onclick="location.href = 'repdareavere.aspx?dataini=' + $('#TXDataini').val() + '&datafine='+ $('#TXDatafine').val() + '&ordinamento=2'">Cliente</div>
                <%ElseIf Request.QueryString("ordinamento") = "2" Then%>
                <div style="float: left"><img src="images/freup.gif" alt="ordina decrescente" /></div><div class="rpbilaordtit" onclick="location.href = 'repdareavere.aspx?dataini=' + $('#TXDataini').val() + '&datafine='+ $('#TXDatafine').val() ">Cliente</div>
                <%Else%>
                <div class="rpbilaordtit" onclick="location.href = 'repdareavere.aspx?dataini=' + $('#TXDataini').val() + '&datafine='+ $('#TXDatafine').val() + '&ordinamento=1'">Cliente</div>
                <%End If%>
                </td>
                <td align="center" width="60">
                <%If Request.QueryString("ordinamento") = "3" Then%>
                <div style="float: left"><img src="images/fredw.gif" alt="ordina crescente" /></div><div class="rpbilaordtit" onclick="location.href = 'repdareavere.aspx?dataini=' + $('#TXDataini').val() + '&datafine='+ $('#TXDatafine').val() + '&ordinamento=4'">Dare</div>
                <%ElseIf Request.QueryString("ordinamento") = "4" Then%>
                <div style="float: left"><img src="images/freup.gif" alt="ordina decrescente" /></div><div class="rpbilaordtit" onclick="location.href = 'repdareavere.aspx?dataini=' + $('#TXDataini').val() + '&datafine='+ $('#TXDatafine').val() ">Dare</div>
                <%Else%>
                <div class="rpbilaordtit" onclick="location.href = 'repdareavere.aspx?dataini=' + $('#TXDataini').val() + '&datafine='+ $('#TXDatafine').val() + '&ordinamento=3'">Dare</div>
                <%End If%>
                </td>
                <td align="center" width="60">
                <%If Request.QueryString("ordinamento") = "5" Then%>
                <div style="float: left"><img src="images/fredw.gif" alt="ordina crescente" /></div><div class="rpbilaordtit" onclick="location.href = 'repdareavere.aspx?dataini=' + $('#TXDataini').val() + '&datafine='+ $('#TXDatafine').val() + '&ordinamento=6'">Avere</div>
                <%ElseIf Request.QueryString("ordinamento") = "6" Then%>
                <div style="float: left"><img src="images/freup.gif" alt="ordina decrescente" /></div><div class="rpbilaordtit" onclick="location.href = 'repdareavere.aspx?dataini=' + $('#TXDataini').val() + '&datafine='+ $('#TXDatafine').val() ">Avere</div>
                <%Else%>
                <div class="rpbilaordtit" onclick="location.href = 'repdareavere.aspx?dataini=' + $('#TXDataini').val() + '&datafine='+ $('#TXDatafine').val() + '&ordinamento=5'">Avere</div>
                <%End If%>
                </td>
                <td align="center" width="60">
                <%If Request.QueryString("ordinamento") = "7" Then%>
                <div style="float: left"><img src="images/fredw.gif" alt="ordina crescente" /></div><div class="rpbilaordtit" onclick="location.href = 'repdareavere.aspx?dataini=' + $('#TXDataini').val() + '&datafine='+ $('#TXDatafine').val() + '&ordinamento=8'">Saldo</div>
                <%ElseIf Request.QueryString("ordinamento") = "8" Then%>
                <div style="float: left"><img src="images/freup.gif" alt="ordina decrescente" /></div><div class="rpbilaordtit" onclick="location.href = 'repdareavere.aspx?dataini=' + $('#TXDataini').val() + '&datafine='+ $('#TXDatafine').val() ">Saldo</div>
                <%Else%>
                <div class="rpbilaordtit" onclick="location.href = 'repdareavere.aspx?dataini=' + $('#TXDataini').val() + '&datafine='+ $('#TXDatafine').val() + '&ordinamento=7'">Saldo</div>
                <%End If%>
                </td>
                </tr>
                <asp:Repeater ID="RPreport" runat="server" OnItemDataBound="it_RPreport"> 
                <ItemTemplate>
                    <tr id="or<%# DataBinder.Eval(Container.DataItem, "IDClienti")%>" class="gridaav" style="font-size: small; cursor: pointer; " onclick="expadiv(1,$(this));">
                    
                    <td ><asp:Label id="LbCliente" Text='' Runat="server"/></td>
                    <td width="60" style="text-align: right"><asp:Label id="Lbdare" Text='' Runat="server"/></td>
                    <td width="60" style="text-align: right"><asp:Label id="Lbavere" Text='' Runat="server"/></td>
                    <td width="60" style="text-align: right"><asp:Label id="Lbsaldo" Text='' Runat="server"/></td>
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
