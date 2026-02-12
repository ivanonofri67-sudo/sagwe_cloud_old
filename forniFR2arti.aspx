<%@ Import Namespace="System.Data.Common" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SQLClient" %>
<%@ Page Language="VB" Debug="true" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<script runat="server">
    Sub Page_Load(ByVal Sender As Object, ByVal E As EventArgs)
        Dim IDD As Integer = Request.QueryString("IDD")
        Dim IDFat As Long = Request.QueryString("IDFat")
        If ("" & Session("IDAz")) = "" Then
            Response.Redirect("redirect.aspx?target=top&link=menusag.aspx")
        End If
        Dim IDAz As Long = Session("IDAz")

        If IDFat > 0 Then
            Dim IDmagaAdd As Long = CLng("0" & Request.QueryString("IDmagaAdd"))
            If Request.QueryString("actdel") = "1" And IDmagaAdd > 0 Then
                Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                    Dim sqlcomm As New SqlCommand
                    sqlcomm.Connection = sqlconnection
                    sqlcomm.CommandText = ("DELETE FROM Merce WHERE (IDmagazzino=" & IDmagaAdd & ");")
                    sqlconnection.Open()
                    sqlcomm.ExecuteNonQuery()
                    sqlconnection.Close()
                    sqlconnection.Dispose()
                    'Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("vendite.aspx?IDc=" & IDc & "&retIDord=" & IDord), "&", "~"), "?", "|"))
                End Using
            End If
            
            If IsPostBack Then
                Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                    Dim sqlcomm As New SqlCommand
                    sqlcomm.Connection = sqlconnection
                    sqlcomm.CommandText = ("UPDATE Merce SET Merce.Importo = @MyData1,Merce.ivato = @MyData2 WHERE ((Merce.IDmagazzino)=@MyData3);")
                    sqlcomm.Parameters.AddWithValue("@MyData1", Replace(Int(CSng(Request.Form("TXimpnoiv")) * 100) / 100, ",", "."))
                    sqlcomm.Parameters.AddWithValue("@MyData2", Replace(Int(CSng(Request.Form("TXivato")) * 100) / 100, ",", "."))
                    
                    sqlcomm.Parameters.AddWithValue("@MyData3", CLng(Request.Form("HiIDmaga")))
                    sqlconnection.Open()
                    sqlcomm.ExecuteNonQuery()
                    sqlconnection.Close()
                    sqlconnection.Dispose()
                End Using
            End If

            Dim queryString As String
            queryString = "SELECT Merce.IDmagazzino, Merce.Codice, Merce.TIPO, Merce.ELEMENTO, Merce.Importo, Merce.IDFat, Marca.Marca, Merce.ivato FROM Marca INNER JOIN Elementi ON Marca.IDMarca = Elementi.IDMarca RIGHT OUTER JOIN Merce ON Elementi.IDELEMENTO = Merce.IDElemento WHERE (Merce.IDFat = " & IDFat & ");"
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                catlist.DataSource = reader
                catlist.DataBind()
            End Using
        End If
    End Sub
</script>
<link href="style/sito.css" rel="stylesheet" type="text/css" />
<link href="style/south-street/jquery-ui-1.10.2.custom.css" rel="stylesheet">
<script src="Scripts/jquery-1.9.1.js" type="text/javascript"></script>
<script src="Scripts/jquery-ui-1.10.3.custom.js" type="text/javascript"></script>
<script src="Scripts/jquery.ui.datepicker-it.js" type="text/javascript"></script>

<script type="text/javascript">
    IDmagaAdd = 0;
    totcosto = 0;
    totivato = 0;

    $(function () {
        $("#<%= TXimpnoiv.ClientID %>").attr('Onblur', 'TXimpconvalida(this); calciva2(<%=Session("ivabase") %>,1)');
        $("#<%= TXimpnoiv.ClientID %>").attr('onDblClick', 'TXimpconvalida(this); calciva3(<%=Session("ivabase") %>,1)');
        $("#<%= TXivato.ClientID %>").attr('Onblur', 'TXimpconvalida(this); calciva2(<%=Session("ivabase") %>,2)');
        $("#<%= TXivato.ClientID %>").attr('onDblClick', 'TXimpconvalida(this); calciva3(<%=Session("ivabase") %>,2)');
        height = getUrlVar("height");
        if (height == 100) {
            $("#listarti").css("height", "100");
        };
        $("#divtotcosto").html(totcosto.toFixed(2));
        $("#divtotivato").html(totivato.toFixed(2));
    });
    function calciva2(ivabase, ope) {
        //alert($('#TXimpordine').val().replace(',', '.'));
        if (ope == 1) {

            if (parseInt($('#TXivato').val().replace(',', '.')) == 0) {
                var impo = '' + Math.round($('#TXimpnoiv').val().replace(',', '.') * ((ivabase / 100) + 1) * 100) / 100
                $('#TXivato').val(impo.replace('.', ','));
            } else {
                if (Math.round($('#TXivato').val().replace(',', '.') * 100) / 100 != Math.round($('#TXimpnoiv').val().replace(',', '.') * ((ivabase / 100) + 1) * 100) / 100) {
                    $('#TXivato').css('background', '#FF3300');
                    $('#TXivato').css('cursor', 'pointer');
                }
            };
        } else {
            if (parseInt($('#TXimpnoiv').val().replace(',', '.')) == 0) {
                var impo = '' + Math.round($('#TXivato').val().replace(',', '.') / ((ivabase / 100) + 1) * 100) / 100
                $('#TXimpnoiv').val(impo.replace('.', ','));
            } else {
                if (Math.round($('#TXimpnoiv').val().replace(',', '.') * 100) / 100 != Math.round($('#TXivato').val().replace(',', '.') / ((ivabase / 100) + 1) * 100) / 100) {
                    $('#TXimpnoiv').css('background', '#FF3300');
                    $('#TXimpnoiv').css('cursor', 'pointer');
                }
            };
        }
    };
    function calciva3(ivabase, ope) {
        //alert(ope);
        if (ope == 1) {
            var impo = '' + Math.round($('#TXivato').val().replace(',', '.') / ((ivabase / 100) + 1) * 100) / 100
            $('#TXimpnoiv').val(impo.replace('.', ','));
            $('#TXimpnoiv').css('background', '#ffffff');
            $('#TXimpnoiv').css('cursor', 'text');
        } else {
            var impo = '' + Math.round($('#TXimpnoiv').val().replace(',', '.') * ((ivabase / 100) + 1) * 100) / 100
            $('#TXivato').val(impo.replace('.', ','));
            $('#TXivato').css('background', '#ffffff');
            $('#TXivato').css('cursor', 'text');
        }
    };
    function TXimpconvalida(oj) {
        $(oj).val($(oj).val().replace('.', ','));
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
    function clickrepla(vv) {
        var strs = vv + "";
        return strs.replace(".", ",");
    };
</script>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body style="background-color: #FFFFFF">
    <form id="form1" runat="server">
    <div id="listarti" style="position: absolute; width: 457px; height: 225px; overflow: auto;">
    <table cellpadding="3" cellspacing="0" border="1" width="100%" style="border-style:solid; border-width:1px; border-color:black">
    <asp:Repeater ID="catlist" runat="server">
    <HeaderTemplate>
       <tr style="font-size: small; background-color: #C0C0C0;">
            <td width="10" >Codice</td>
            <td >Elemento</td>
            <td width="45" >Costo</td>
            <td width="45" >Ivato</td>
           
        </tr>
    </HeaderTemplate>
    <ItemTemplate>
       <tr class="gridaav" style="font-size: small; cursor: pointer; " onclick="$('#TCartiblok').css('display','block');IDmagaAdd=<%# DataBinder.Eval(Container.DataItem, "IDmagazzino")%>;$('#HiIDmaga').val(IDmagaAdd); $('#TXimpnoiv').val(clickrepla(<%# replace(DataBinder.Eval(Container.DataItem, "Importo"),",",".")%>)); $('#TXivato').val(clickrepla(<%# replace(DataBinder.Eval(Container.DataItem, "ivato"),",",".")%>)); $('#TTtext').html('Art:<%# left(DataBinder.Eval(Container.DataItem, "ELEMENTO"),30)%>');">
            <td width="10" ><%# DataBinder.Eval(Container.DataItem, "Codice")%></td>
            <td ><%# DataBinder.Eval(Container.DataItem, "ELEMENTO")%></td>
            <td width="45" style="text-align: right"><%# String.Format("{0:N}", DataBinder.Eval(Container.DataItem, "Importo"))%></td>
            <td width="45" style="text-align: right"><%# String.Format("{0:N}", DataBinder.Eval(Container.DataItem, "ivato"))%></td>
        </tr>
    <script type="text/javascript">
        totcosto = totcosto + <%# replace("" & DataBinder.Eval(Container.DataItem, "Importo"),",",".")%>;
        totivato = totivato + <%# replace("" & DataBinder.Eval(Container.DataItem, "ivato"),",",".") %>;
    </script>
    </ItemTemplate>
        

    </asp:Repeater>
        <tr style="font-size: small; background-color: #C0C0C0;">
            <td width="10" colspan="2" ></td>
            <td width="45" ><div id="divtotcosto" style="text-align: right"></div></td>
            <td width="45" ><div id="divtotivato" style="text-align: right"></div></td>
           
        </tr>
    </table>
    
    
    </div>
    <div id="TCartiblok" style="display:none; background:#ffffff; opacity: 0.5; filter: alpha(opacity = 50); position: absolute; width: 470px; height: 400px;">
    <div style="border: 1px solid #000000; position: absolute; top:5px; left:20px; width:350px; height:65px; background-color: #FFFFFF;">
        <div id="TTtext" style="position: absolute; top:0px; left:5px; "></div>
        <div style="border: 1px solid #000000; position: absolute; top:20px; left:0px; width:100px; height:45px; background-color: #FFFFFF;">Elimina
            <div class="TTconfsino" style="top:20px; left:10px;background-color: #66FF33;" onclick="location.href='forniFR2arti.aspx?IDD=<% =Request.QueryString("IDD")%>&IDfat=<% =Request.QueryString("IDfat")%>&IDmagaAdd=' + IDmagaAdd +'&actdel=1';" >SI</div>
            <div class="TTconfsino" style="top:20px; right:10px;background-color: #FF3300;" onclick="$('#TCartiblok').css('display','none'); ">NO</div>
        </div>
        <div style="border: 1px solid #000000; position: absolute; top:20px; left:100px; width:250px; height:45px; background-color: #FFFFFF;">Mod.costo
            <asp:TextBox ID="TXimpnoiv" runat="server" Text="0" Columns="5" MaxLength="12" style="text-align:right"></asp:TextBox>
            <asp:TextBox ID="TXivato" runat="server" Text="0" Columns="5" MaxLength="12" style="text-align:right"></asp:TextBox>
            <asp:HiddenField ID="HiIDmaga" runat="server" Value="0" />
            <asp:Button ID="BTSalvaordine" runat="server" CausesValidation="False" CommandName="submit()" Text="Salva" Visible="True" />ivabase :<%= Session("ivabase") & "%"%>
        </div>
    </div>
    </div>
    </form>
</body>
</html>
