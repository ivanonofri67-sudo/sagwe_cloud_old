<%@ Import Namespace="System.Data.Common" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SQLClient" %>
<%@ Page Language="VB" Debug="true" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<script runat="server">
    Sub Page_Load(ByVal Sender As Object, ByVal E As EventArgs)
        Dim IDc As Integer = Request.QueryString("IDc")
        Dim IDord As Integer = Request.QueryString("IDord")
        If ("" & Session("IDAz")) = "" Then
            Response.Redirect("redirect.aspx?target=top&link=menusag.aspx")
        End If
        Dim IDAz As Long = Session("IDAz")
        'CType(FindControl("vnoteordine"), TextBox).Text() = "kjhkjhk"
        If IsPostBack Then

            Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim sqlcomm As New SqlCommand
                sqlcomm.Connection = sqlconnection
                sqlcomm.CommandText = ("UPDATE Scheda SET Scheda.[Note Ordine]= @MyData1 WHERE (((Scheda.IdRiga)=" & IDord & "));")
                sqlcomm.Parameters.AddWithValue("@MyData1", Trim(Replace(Request.Form("vnoteordine"), "'", "''")).ToString)
                sqlconnection.Open()
                sqlcomm.ExecuteNonQuery()
                sqlconnection.Close()
                sqlconnection.Dispose()
            End Using
        End If
        Dim coddf As Long = 0
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand("SELECT FatClie1.IDFat FROM FatClie1 WHERE (((FatClie1.IDOrd)=" & IDord & "));", connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            Try
                While reader.Read()
                    coddf = reader("IDFat")
                    'CType(FindControl("Lbtotimpnoiv"), Label).Text() = String.Format("{0:N}", vtotimpnoiv)
                                        
                End While
            Finally
                reader.Close()
            End Try
        End Using
        Dim coddd As Long = 0
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand("SELECT DDTClie1.IDDDT FROM DDTClie1 WHERE (((DDTClie1.IDOrd)=" & IDord & "));", connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            Try
                While reader.Read()
                    coddd = reader("IDDDT")
                    'CType(FindControl("Lbtotimpnoiv"), Label).Text() = String.Format("{0:N}", vtotimpnoiv)
                                        
                End While
            Finally
                reader.Close()
            End Try
        End Using
        Dim vnoteordine As String = ""
        Dim vimporto As Single = 0
        Dim vimpnoiv As Single = 0
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand("SELECT [Note Ordine] as noteordi, Dare, impnoiv FROM Scheda WHERE (((Scheda.IdRiga)=" & IDord & "));", connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            Try
                While reader.Read()
                    vnoteordine = "" & reader("noteordi")
                    vimporto = reader("Dare")
                    vimpnoiv = reader("impnoiv")
                    CType(FindControl("vnoteordine"), TextBox).Text() = vnoteordine.ToString
                    'CType(FindControl("LBvnoteordine"), Label).Text() = vnoteordine.ToString
                End While
            Finally
                reader.Close()
            End Try
        End Using
        Dim vricarico As Single = 0
        Dim vivabase As Single = 0
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand("SELECT ricarico, ivabase FROM Proggressivi WHERE (IDAz =" & IDaz & ")", connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            Try
                While reader.Read()
                    vricarico = reader("ricarico")
                    vivabase = reader("ivabase")
                    'CType(FindControl("Lbtotimpnoiv"), Label).Text() = String.Format("{0:N}", vtotimpnoiv)

                End While
            Finally
                reader.Close()
            End Try
        End Using
        Dim vtotarti As Single
        vtotarti = 0
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand("SELECT SUM(Importo) AS totarti FROM Merce WHERE (IDOrdine = " & IDord & ")", connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            Try
                While reader.Read()
                    vtotarti = CSng("0" & reader("totarti"))
                    'CType(FindControl("Lbtotimpnoiv"), Label).Text() = String.Format("{0:N}", vtotimpnoiv)

                End While
            Finally
                reader.Close()
            End Try
        End Using
        Dim vtotartiiva As Single = vtotarti * ((vivabase / 100) + 1)
        Dim vricimp As Single = 0
        Dim xvricimp As Single = 0
        Dim vbarricimp As Single = 0
        Dim vriciva As Single = 0
        Dim xvriciva As Single = 0
        Dim vbarriciva As Single = 0
        If vtotarti = 0 Then
            vricimp = 100
        Else
            vricimp = ((vimpnoiv / vtotarti) - 1) * 100
        End If
        xvricimp = vricimp - vricarico
        If xvricimp > 100 Then
            xvricimp = 100
        End If
        If xvricimp < -95 Then
            xvricimp = -95
        End If
        vbarricimp = Int(xvricimp * 0.80000000000000004)
        If vbarricimp > 80 Then
            vbarricimp = 80
        End If

        If vtotartiiva = 0 Then
            vriciva = 100
        Else
            vriciva = ((vimporto / vtotartiiva) - 1) * 100
        End If
        xvriciva = vriciva - vricarico
        If xvriciva > 100 Then
            xvriciva = 100
        End If
        If xvriciva < -95 Then
            xvriciva = -95
        End If
        vbarriciva = Int(xvriciva * 0.80000000000000004)
        If vbarriciva > 80 Then
            vbarriciva = 80
        End If
        CType(FindControl("rpimpnoivord"), Label).Text() = String.Format("{0:N}", vimpnoiv)
        CType(FindControl("rpimpnoivart"), Label).Text() = String.Format("{0:N}", vtotarti)
        CType(FindControl("rpimpnoivricavo"), Label).Text() = String.Format("{0:N}", vimpnoiv - vtotarti)
        CType(FindControl("rpivabase"), Label).Text() = String.Format("{0:N}", vivabase)
        CType(FindControl("rpricbase"), Label).Text() = String.Format("{0:N}", vricarico)
        CType(FindControl("rpivatoordine"), Label).Text() = String.Format("{0:N}", vimporto)
        CType(FindControl("rpivatoart"), Label).Text() = String.Format("{0:N}", vtotartiiva)
        CType(FindControl("rpivatoricarico"), Label).Text() = String.Format("{0:N}", vimporto - vtotartiiva)
        CType(FindControl("rpimporicbase"), Label).Text() = String.Format("{0:N}", (vtotarti * ((vricarico / 100) + 1)))
        CType(FindControl("rpivatoricbase"), Label).Text() = String.Format("{0:N}", (vtotarti * ((vricarico / 100) + 1) * ((vivabase / 100) + 1)))
    End Sub

    Private Sub salvanote(Source As Object, e As EventArgs)
        'button1.Text = "You clicked me!"
        CType(FindControl("vnoteordine"), TextBox).Text() = Trim(Replace(vnoteordine.Text, "'", "''"))
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            'Dim command As New SqlCommand("UPDATE Scheda SET Scheda.[Note Ordine]= '" & Trim(Replace(Request.Form("vnoteordine"), "'", "''")) & "' WHERE (((Scheda.IdRiga)=" & Request.QueryString("IDord") & "));", connection)
            Dim command As New SqlCommand("UPDATE Scheda SET Scheda.[Note Ordine]= '" & Trim(Replace(vnoteordine.Text, "'", "''")) & "' WHERE (((Scheda.IdRiga)=" & Request.QueryString("IDord") & "));", connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            
        End Using
        '<form method="POST" id="formFRordi"  runat="server" action="venditeFRordi.aspx?IDord=<% =Request.QueryString("IDord") %>&IDc=<% =Request.QueryString("IDc") %>">
    End Sub

</script>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title></title>
</head>
<link href="style/sito.css" rel="stylesheet" type="text/css" />
<script src="Scripts/jquery-1.9.1.js" type="text/javascript"></script>

 
<body bgcolor="#ffffff">
    <div style="background-color: #FFFFFF; width: 469px; height: 175px;">
        <div class="tastocartella" style="left:0px; float: none;" onclick="location.href='venditeFRordiedit.aspx?IDord=<% =Request.QueryString("IDord") %>&IDc=<% =Request.QueryString("IDc") %>&act=editordi'">Mod.Ordine</div><div style="border: 1px solid #FFFFFF; position:absolute; background-color:#C0C0C0;color:#000000; top:0px; left:102px; width:360px; height:20px;text-align: left; text-indent: 5px;">Modifica ordine dati essenziali</div>
        <div class="tastocartella" style="left:0px; top:3px; float: none;" onclick="location.href='venditeFRordiedit.aspx?IDord=<% =Request.QueryString("IDord") %>&IDc=<% =Request.QueryString("IDc") %>&act=newordi'">New Ordine</div><div style="border: 1px solid #FFFFFF; position:absolute; background-color:#C0C0C0; color:#000000; top:25px; left:102px; width:360px; height:20px;text-align: left; text-indent: 5px;">Inserimento nuovo ordine</div>
        <div class="tastocartella" style="left:0px; top:6px; float: none;" onclick="">New D.D.T.</div><div style="border: 1px solid #FFFFFF; position:absolute; background-color:#C0C0C0; color:#000000; top:50px; left:102px; width:360px; height:20px;text-align: left; text-indent: 5px;">Creazione nuovo Documento di trasporto da articoli</div>
        <div class="tastocartella" style="left:0px; top:9px; float: none;" onclick="">New Fattura</div><div style="border: 1px solid #FFFFFF; position:absolute; background-color:#C0C0C0; color:#000000; top:75px; left:102px; width:360px; height:20px;text-align: left; text-indent: 5px;">Creazione nuovo fattura da articoli</div>
        <div class="tastocartella" style="left:0px; top:12px; float: none;" onclick="">New Ft da D.D.T.</div><div style="border: 1px solid #FFFFFF; position:absolute; background-color:#C0C0C0; color:#000000; top:100px; left:102px; width:360px; height:20px;text-align: left; text-indent: 5px;">Creazione nuovo fattura da D.D.T. preesistente</div>
        <div class="tastocartella" style="left:0px; top:15px; float: none;" onclick="">D.D.T da ordine</div><div style="border: 1px solid #FFFFFF; position:absolute; background-color:#C0C0C0; color:#000000; top:125px; left:102px; width:360px; height:20px;text-align: left; text-indent: 5px;">Visualizza D.D.T. creati da ordin</div>
        <div class="tastocartella" style="left:0px; top:18px; float: none;" onclick="">Fatt. da ordine</div><div style="border: 1px solid #FFFFFF; position:absolute; background-color:#C0C0C0; color:#000000; top:150px; left:102px; width:360px; height:20px; text-align: left; text-indent: 5px;">Visualizza Fatture create da ordine</div>

    </div>
    <div style="position:absolute; top:178px; left:0px;width: 469px; height: 60px;background-color: #FFFFFF; ">
	<form id="Modulo" method="POST" runat="server">
        <div style="position:absolute; top:0px; left:335px; width: 120px;">Annotazioni ordine</div>
	    <div id="divvnoteordine" style="position:absolute; top:2px; left:5px; right: 143px;">
	        <asp:TextBox id="vnoteordine" TextMode="multiline"  style="font-family: Arial; font-size: 1em; background-color:#99FFCC" Rows="3" Columns="50" runat="server"/>
        </div>
        <div class="tastocartella" style="left:350px; top:30px;" onclick="submit()">Salva</div>
	</form>
    </div>

    <div style="position:absolute; top:241px; left:0px;width: 469px; height: 115px;background-color: #FFFFFF; ">
        <div style="position:absolute; top:5px; left:5px;width: 100px; height: 18px;background-color: #C0C0C0; color:#000000; text-indent: 3px;">Impon.ordine</div>
        <div style="position:absolute; top:5px; left:105px;width: 60px; height: 18px;background-color: #C0C0C0; color:#000000; text-align: right;"><asp:Label id="rpimpnoivord" Text='0,00' Runat="server"/></div>
        <div style="position:absolute; top:26px; left:5px;width: 100px; height: 18px;background-color: #C0C0C0; color:#000000; text-indent: 3px;">Impon.art.</div>
        <div style="position:absolute; top:26px; left:105px;width: 60px; height: 18px;background-color: #C0C0C0; color:#000000; text-align: right;"><asp:Label id="rpimpnoivart" Text='0,00' Runat="server"/></div>
        <div style="position:absolute; top:47px; left:5px;width: 100px; height: 18px;background-color: #C0C0C0; color:#000000; text-indent: 3px;">Impon.ricavo</div>
        <div style="position:absolute; top:47px; left:105px;width: 60px; height: 18px;background-color: #C0C0C0; color:#000000; text-align: right;"><asp:Label id="rpimpnoivricavo" Text='0,00' Runat="server"/></div>

        <div style="position:absolute; top:26px; left:169px;width: 72px; height: 18px;background-color: #C0C0C0; color:#000000; text-indent: 3px;">IVA base</div>
        <div style="position:absolute; top:26px; left:241px;width: 40px; height: 18px;background-color: #C0C0C0; color:#000000; text-align: right; bottom: 71px;"><asp:Label id="rpivabase" Text='0,00' Runat="server"/></div>
        <div style="position:absolute; top:47px; left:169px;width: 72px; height: 18px;background-color: #C0C0C0; color:#000000; text-indent: 3px;">ricar.base</div>
        <div style="position:absolute; top:47px; left:241px;width: 40px; height: 18px;background-color: #C0C0C0; color:#000000; text-align: right;"><asp:Label id="rpricbase" Text='0,00' Runat="server"/></div>

        <div style="position:absolute; top:5px; left:285px;width: 100px; height: 18px;background-color: #C0C0C0; color:#000000; text-indent: 3px;">Ivato ordine</div>
        <div style="position:absolute; top:5px; left:385px;width: 60px; height: 18px;background-color: #C0C0C0; color:#000000; text-align: right;"><asp:Label id="rpivatoordine" Text='0,00' Runat="server"/></div>
        <div style="position:absolute; top:26px; left:285px;width: 100px; height: 18px;background-color: #C0C0C0; color:#000000; text-indent: 3px;">Ivato art.</div>
        <div style="position:absolute; top:26px; left:385px;width: 60px; height: 18px;background-color: #C0C0C0; color:#000000; text-align: right;"><asp:Label id="rpivatoart" Text='0,00' Runat="server"/></div>
        <div style="position:absolute; top:47px; left:285px;width: 100px; height: 18px;background-color: #C0C0C0; color:#000000; text-indent: 3px;">Ivato ricavo</div>
        <div style="position:absolute; top:47px; left:385px;width: 60px; height: 18px;background-color: #C0C0C0; color:#000000; text-align: right;"><asp:Label id="rpivatoricarico" Text='0,00' Runat="server"/></div>

         <div id="rpbarra1" style="position:absolute; top:68px; left:5px;width: 210px; height: 18px;background-color: #C0C0C0; color:#000000; text-align: right;" runat="server"></div>
        <div id="rpbarra2" style="position:absolute; top:68px; left:235px;width: 210px; height: 18px;background-color: #C0C0C0; color:#000000; text-align: right;" runat="server"></div>

        <div style="position:absolute; top:89px; left:5px;width: 170px; height: 18px;background-color: #C0C0C0; color:#000000; text-indent: 3px;">imponibile su ricarico base</div>
        <div style="position:absolute; top:89px; left:175px;width: 60px; height: 18px;background-color: #C0C0C0; color:#000000; text-align: right;"><asp:Label id="rpimporicbase" Text='0,00' Runat="server"/></div>
        <div style="position:absolute; top:89px; left:256px;width: 128px; height: 18px;background-color: #C0C0C0; color:#000000; text-indent: 3px;">ivato su ric.base</div>
        <div style="position:absolute; top:89px; left:385px;width: 60px; height: 18px;background-color: #C0C0C0; color:#000000; text-align: right;"><asp:Label id="rpivatoricbase" Text='0,00' Runat="server"/></div>
    </div>
</body>

</html>
