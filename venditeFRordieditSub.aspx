<%@ Import Namespace="System.Data.Common" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SQLClient" %>
<%@ Page Language="VB" Debug="true" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<script runat="server">
    Sub Page_Load(ByVal Sender As Object, ByVal E As EventArgs)
        Dim IDc As Long = CLng("0" & Request.QueryString("IDc"))
        Dim IDord As Long = CLng("0" & Request.QueryString("IDord"))
        Dim act As String = Request.QueryString("act")
        If ("" & Session("IDAz")) = "" Then
            Response.Redirect("redirect.aspx?target=top&link=menusag.aspx")
        End If
        Dim IDAz As Long = Session("IDAz")
        If IsPostBack Then
            ' FRsub1.LinkFrame.Attributes.Add()
            Dim xFRsub1 As HtmlControl = CType(Me.FindControl("FRsub1"), HtmlControl)
            xFRsub1.Attributes("src") = "venditeFRordieditSubart.aspx?elesrc=" & Trim(Replace(Request.Form("TXvelemento"), "'", "''")).ToString & "&codsrc=" & Trim(Replace(Request.Form("TXvcodins"), "'", "''")).ToString & "&nocodsrc=" & Request.Form("CHvnocod") & "&IDc=" & IDc & "&IDOrd=" & IDord

        End If
        
        
    End Sub
</script>

<link href="style/sito.css" rel="stylesheet" type="text/css" />
<script src="Scripts/jquery-1.9.1.js" type="text/javascript"></script>


<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>

</head>
<body>
    <form id="form1" method="POST" runat="server">
    <div style="position:absolute; background-color: #FFFFFF; width: 469px; height: 50px;">
    <div style="top:0px; left:0px; width:469px; height:20px; position: absolute; background-color:#008000;color:#ffffff;" >Ricerca articolo magazzino</div>
    <div class="DVTXimpu" style="top:22px; left:5px; width:90px;" >cod.&nbsp;<div class="DVTXimpusub" style="left:30px;"><asp:TextBox ID="TXvcodins" runat="server" Text="" Columns="8" MaxLength="8"></asp:TextBox></div></div>
    <div class="DVTXimpu" style="top:22px; left:100px; width:227px;" >Desc.&nbsp;<div class="DVTXimpusub" style="left:35px;"><asp:TextBox ID="TXvelemento" runat="server" Text="" Columns="30" MaxLength="50"></asp:TextBox></div></div>
    <div class="DVTXimpu" style="top:22px; left:331px; width:65px;" >NoCod&nbsp;<div class="DVTXimpusub" style="left:45px;"><asp:CheckBox ID="CHvnocod" runat="server" /></div></div>
    <div style="position:absolute;top:22px; left:410px; width:50px;" ><asp:Button ID="BTCerca" runat="server" CausesValidation="False" CommandName="submit()" Text="Cerca" Visible="True" /></div>   
    </div>
    <div style="position:absolute; overflow: hidden; background-color: #FFFFFF; top:55px; width: 469px; height: 120px;">
    <iframe id="FRsub1" name="FRsub1" runat="server" width="100%" height="100%" src="venditeFRordieditSubart.aspx?IDc=0&IDord=0" marginwidth="1" marginheight="1" align="top" border="0" frameborder="0" scrolling="auto"></iframe>
 
    </div>
    
    </form>

</body>
</html>
