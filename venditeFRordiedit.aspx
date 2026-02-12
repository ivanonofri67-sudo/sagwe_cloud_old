<%@ Import Namespace="System.Data.Common" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SQLClient" %>
<%@ Page Language="VB" Debug="true" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<script runat="server">
    Sub Page_Load(ByVal Sender As Object, ByVal E As EventArgs)
        Dim IDc As Integer = Request.QueryString("IDc")
        Dim IDord As Long = Request.QueryString("IDord")
        Dim act As String = Request.QueryString("act")
        If ("" & Session("IDAz")) = "" Then
            Response.Redirect("redirect.aspx?target=top&link=menusag.aspx")
        End If
        Dim IDAz As Long = Session("IDAz")
        

        If act = "editordi" Then
            divtiteditordi.Attributes.Add("style", "background-color:#008000;color:#ffffff;")
            divtiteditordi.InnerText = "Modifica ordine n°" & IDord
            If IsPostBack Then
                Dim TXvalidate As Boolean = True
                If Not IsDate(Request.Form("TXdataordine")) Then
                    TXvalidate = False
                    TXdataordine.Attributes.Add("Style", "border-color: #FF0000")
                ElseIf Not IsNumeric(Request.Form("TXimponoiv")) Then
                    TXvalidate = False
                    TXimponoiv.Attributes.Add("Style", "border-color: #FF0000")
                ElseIf Not IsNumeric(Request.Form("TXimpordine")) Then
                    TXvalidate = False
                    TXimpordine.Attributes.Add("Style", "border-color: #FF0000")
                End If
                If TXvalidate Then
                    Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim sqlcomm As New SqlCommand
                        sqlcomm.Connection = sqlconnection
                        sqlcomm.CommandText = ("UPDATE Scheda SET Scheda.Data = @MyData1,Scheda.[Note Ordine]= @MyData2,Scheda.noteriga= @MyData3, Scheda.Dare = @MyData4, Scheda.impnoiv= @MyData5 WHERE (((Scheda.IdRiga)=" & IDord & "));")
                        sqlcomm.Parameters.AddWithValue("@MyData1", DateForSQL(Request.Form("TXdataordine")))
                        sqlcomm.Parameters.AddWithValue("@MyData2", Trim(Replace(Request.Form("TXnoteordi"), "'", "''")).ToString)
                        sqlcomm.Parameters.AddWithValue("@MyData3", Trim(Replace(Request.Form("TXnoteriga"), "'", "''")).ToString)
                        sqlcomm.Parameters.AddWithValue("@MyData4", Replace(Int(CSng(Request.Form("TXimpordine")) * 100) / 100, ",", "."))
                        sqlcomm.Parameters.AddWithValue("@MyData5", Replace(Int(CSng(Request.Form("TXimponoiv")) * 100) / 100, ",", "."))
                        sqlconnection.Open()
                        sqlcomm.ExecuteNonQuery()
                        sqlconnection.Close()
                        sqlconnection.Dispose()
                        Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("vendite.aspx?IDc=" & IDc & "&retIDord=" & IDord), "&", "~"), "?", "|"))
                    End Using
                    
                End If
            End If
            
            Dim queryString As String = "SELECT IdRiga, IDCliente, Numero, Data, Operazione, ISNULL(Dare, 0) AS Dare, ISNULL(Impnoiv, 0) AS Impnoiv, ISNULL([Note Ordine],'') AS noteordi, ISNULL(noteriga,'') AS noteriga, IDDipendente, Genere FROM Scheda WHERE  (IdRiga = " & IDord & ")"
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                Try
                    While reader.Read()
                        Dim vdataord As Date = reader("Data")
                        Dim vimpordine As Single = reader("Dare")
                        Dim impnoiv As Single = reader("Impnoiv")
                        Dim vNumOrd As Long = reader("Numero")
                        Dim vnoteordine As String = Trim(reader("noteordi"))
                        Dim vnoteriga As String = Trim(reader("noteriga"))
                        TXdataordine.Text = vdataord
                        TXimponoiv.Text = impnoiv
                        TXimpordine.Text = vimpordine
                        TXnoteriga.Text = vnoteriga
                        TXnoteordi.Text = vnoteordine

                    End While
                Finally
                    reader.Close()
                End Try
            End Using
        Else
            divtiteditordi.Attributes.Add("style", "background-color:#990000;color:#ffffff;")
            divtiteditordi.InnerText = "Inserimento nuovo ordine"
            If IsPostBack Then
                Dim vNumOrdine As Long
                Dim vAnno As Integer
                Dim vNeeNum As Integer
                Dim vNumOrd As Integer
                Dim queryString As String = "SELECT ISNULL(NumOrdine, 0) AS NumOrdine FROM Proggressivi WHERE (IDAz=" & IDaz & ")"
                Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                    Dim command As New SqlCommand(queryString, connection)
                    connection.Open()
                    Dim reader As SqlDataReader = command.ExecuteReader()
                    Try
                        While reader.Read()
                            vNumOrdine = reader("NumOrdine")
                            If vNumOrdine = 0 Then
                                vAnno = Year(Now.Date)
                                vNeeNum = 1
                            Else
                                vAnno = CInt(Left(vNumOrdine, 5))
                                vNeeNum = vNumOrdine + 1 - CInt(Left(vNumOrdine, 5)) * 10000
                            End If
                            vNumOrd = (vAnno * 10000) + vNeeNum
                        End While
                    Finally
                        reader.Close()
                    End Try
                End Using

                Dim TXvalidate As Boolean = True
                If Not IsDate(Request.Form("TXdataordine")) Then
                    TXvalidate = False
                    TXdataordine.Attributes.Add("Style", "border-color: #FF0000")
                ElseIf Not IsNumeric(Request.Form("TXimponoiv")) Then
                    TXvalidate = False
                    TXimponoiv.Attributes.Add("Style", "border-color: #FF0000")
                ElseIf Not IsNumeric(Request.Form("TXimpordine")) Then
                    TXvalidate = False
                    TXimpordine.Attributes.Add("Style", "border-color: #FF0000")
                End If
                If TXvalidate Then
                    Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim sqlcomm As New SqlCommand
                        sqlcomm.Connection = sqlconnection
                        sqlcomm.CommandText = ("INSERT INTO Scheda ( Numero, Data, Dare, impnoiv, Operazione, Genere, IDCliente, [Note Ordine], noteriga , IDAz ) VALUES ( @MyData1, @MyData2, @MyData3, @MyData4, 1, 0, @MyData7, @MyData8, @MyData9, @MyData10);")
                        sqlcomm.Parameters.AddWithValue("@MyData1", vNumOrd)
                        sqlcomm.Parameters.AddWithValue("@MyData2", DateForSQL(Request.Form("TXdataordine")))
                        sqlcomm.Parameters.AddWithValue("@MyData3", Replace(Int(CSng(Request.Form("TXimpordine")) * 100) / 100, ",", "."))
                        sqlcomm.Parameters.AddWithValue("@MyData4", Replace(Int(CSng(Request.Form("TXimponoiv")) * 100) / 100, ",", "."))
                        sqlcomm.Parameters.AddWithValue("@MyData7", IDc)
                        sqlcomm.Parameters.AddWithValue("@MyData8", Trim(Replace(Request.Form("TXnoteordi"), "'", "''")).ToString)
                        sqlcomm.Parameters.AddWithValue("@MyData9", Trim(Replace(Request.Form("TXnoteriga"), "'", "''")).ToString)
                        sqlcomm.Parameters.AddWithValue("@MyData10", IDaz)
                        sqlconnection.Open()
                        sqlcomm.ExecuteNonQuery()
                        sqlconnection.Close()
                        sqlconnection.Dispose()
                    End Using
                    Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim sqlcomm As New SqlCommand
                        sqlcomm.Connection = sqlconnection
                        sqlcomm.CommandText = ("UPDATE Proggressivi SET Proggressivi.NumOrdine = @MyData1 WHERE (IDAz=" & IDaz & ")")
                        sqlcomm.Parameters.AddWithValue("@MyData1", (vAnno * 10000) + vNeeNum)
                        sqlconnection.Open()
                        sqlcomm.ExecuteNonQuery()
                        sqlconnection.Close()
                        sqlconnection.Dispose()
                        
                    End Using
                    Dim ccod As Long
                    Dim queryString2 As String = "SELECT Max(Scheda.IdRiga) AS MMax FROM Scheda;"
                    Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim command As New SqlCommand(queryString2, connection)
                        connection.Open()
                        Dim reader As SqlDataReader = command.ExecuteReader()
                        Try
                            While reader.Read()
                                ccod = reader("MMax")
                            End While
                        Finally
                            reader.Close()
                        End Try
                        Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("vendite.aspx?IDc=" & IDc & "&retIDord=" & ccod), "&", "~"), "?", "|"))
                    End Using
                End If
            End If
            Dim vdatanow As Date = Now.Date
            TXdataordine.Text = vdatanow
            TXimponoiv.Text = 0
            TXimpordine.Text = 0
            TXnoteriga.Text = ""
            TXnoteordi.Text = ""
        End If

                
        
    End Sub
    Function DateForSQL(data As Date) As String
        DateForSQL = Year(data) & Right("00" & Month(data), 2) & Right("00" & Day(data), 2)
    End Function
</script>

<link href="style/sito.css" rel="stylesheet" type="text/css" />
<link href="style/south-street/jquery-ui-1.10.2.custom.css" rel="stylesheet">
<script src="Scripts/jquery-1.9.1.js" type="text/javascript"></script>
<script src="Scripts/jquery-ui-1.10.3.custom.js" type="text/javascript"></script>
<script src="Scripts/jquery.ui.datepicker-it.js" type="text/javascript"></script>

<script type="text/javascript">

    $(function () {
        //$.datepicker.setDefaults($.datepicker.regional['it']);
        $("#<%= TXdataordine.ClientID %>").datepicker($.datepicker.regional['it']);
        $("#<%= TXimponoiv.ClientID %>").attr('Onblur', 'TXimpconvalida(this); calciva2(<%=Session("ivabase") %>,1)');
        $("#<%= TXimponoiv.ClientID %>").attr('onDblClick', 'TXimpconvalida(this); calciva3(<%=Session("ivabase") %>,1)');
        $("#<%= TXimpordine.ClientID %>").attr('Onblur', 'TXimpconvalida(this); calciva2(<%=Session("ivabase") %>,2)');
        $("#<%= TXimpordine.ClientID %>").attr('onDblClick', 'TXimpconvalida(this); calciva3(<%=Session("ivabase") %>,2)');

        IDord = getUrlVar("IDord");
        act = getUrlVar("act");

        if ((IDord > 0) && (act == 'editordi')) {
            //alert(act)
            $('#divFRsub1').css('display', 'block');
         FRsub1.location.href = 'venditeFRordieditSub.aspx?IDord=' + IDord + '&IDc=' + getUrlVar("IDc") + '&act=editordi'
        };
       



    });
    function TXimpconvalida(oj) {
        $(oj).val($(oj).val().replace('.', ','));
        
    };
    function calciva2(ivabase, ope) {
        //alert($('#TXimpordine').val().replace(',', '.'));
        if (ope == 1) {

            if (parseInt($('#TXimpordine').val().replace(',', '.')) == 0) {
                var impo = '' + Math.round($('#TXimponoiv').val().replace(',', '.') * ((ivabase / 100) + 1) * 100) / 100
                $('#TXimpordine').val(impo.replace('.', ','));
            } else {
                if (Math.round($('#TXimpordine').val().replace(',', '.') * 100) / 100 != Math.round($('#TXimponoiv').val().replace(',', '.') * ((ivabase / 100) + 1) * 100) / 100) {
                    $('#TXimpordine').css('background', '#FF3300');
                    $('#TXimpordine').css('cursor', 'pointer');
                }
            };
        } else {
            if (parseInt($('#TXimponoiv').val().replace(',', '.')) == 0) {
                var impo = '' + Math.round($('#TXimpordine').val().replace(',', '.') / ((ivabase / 100) + 1) * 100) / 100
                $('#TXimponoiv').val(impo.replace('.', ','));
            } else {
                if (Math.round($('#TXimponoiv').val().replace(',', '.') * 100) / 100 != Math.round($('#TXimpordine').val().replace(',', '.') / ((ivabase / 100) + 1) * 100) / 100) {
                    $('#TXimponoiv').css('background', '#FF3300');
                    $('#TXimponoiv').css('cursor', 'pointer');
                }
            };
        }
    };
    function calciva3(ivabase, ope) {
        //alert(ope);
        if (ope == 1) {
            var impo = '' + Math.round($('#TXimpordine').val().replace(',', '.') / ((ivabase / 100) + 1) * 100) / 100
            $('#TXimponoiv').val(impo.replace('.', ','));
            $('#TXimponoiv').css('background', '#ffffff'); 
            $('#TXimponoiv').css('cursor', 'text');
        } else {
            var impo = '' + Math.round($('#TXimponoiv').val().replace(',', '.') * ((ivabase / 100) + 1) * 100) / 100
            $('#TXimpordine').val(impo.replace('.', ','));
            $('#TXimpordine').css('background', '#ffffff');
            $('#TXimpordine').css('cursor', 'text');
        }
    };
    function getUrlVar( param_name ) {   
        param_name = param_name.replace(/[\[]/,"\\\[").replace(/[\]]/,"\\\]");   
        var regex = new RegExp( "[\\?&]"+param_name+"=([^&#]*)" );   
        var rMatch = regex.exec( window.location.href );   
        if( rMatch == null ) {   
            return "";   
        } else {   
            return rMatch[1];   
        }   
    }
</script>


<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>



<body bgcolor="#ffffff">
    <form id="form1" method="POST" runat="server">
    
        
    <div style="position:absolute; background-color: #FFFFFF; width: 469px; height: 175px;">
        <div class="divgrigio" runat="server" id="divtiteditordi" style="top:0px; left:0px; width:469px; height:20px;" ></div>
        <div class="DVTXimpu" style="top:22px; left:5px; width:180px;" >Data ordine&nbsp;<div class="DVTXimpusub" style="left:90px;"><asp:TextBox ID="TXdataordine" runat="server" Text="" Columns="8" MaxLength="8"></asp:TextBox></div></div>
        <div class="DVTXimpu" style="top:48px; left:5px; width:180px;" >Imponibile&nbsp;<div class="DVTXimpusub" style="left:80px;"><asp:TextBox ID="TXimponoiv" runat="server" Text="0" Columns="10" MaxLength="12" style="text-align:right"></asp:TextBox></div></div>
        <div class="DVTXimpu" style="top:48px; left:190px; width:180px;" >Importo&nbsp;<div class="DVTXimpusub" style="left:80px;"><asp:TextBox ID="TXimpordine" runat="server" Text="0" Columns="10" MaxLength="12" style="text-align:right"></asp:TextBox></div></div>
        <div class="DVTXimpu" style="top:74px; left:5px; width:365px;" >Note riga&nbsp;<div class="DVTXimpusub" style="left:80px;"><asp:TextBox ID="TXnoteriga" runat="server" Text="" Columns="41" MaxLength="50"></asp:TextBox></div></div>
        <div class="DVTXimpu" style="top:100px; left:5px; width:455px;height:66px;" >Note Odine&nbsp;<div class="DVTXimpusub" style="left:80px;"><asp:TextBox ID="TXnoteordi" runat="server" Text="" Columns="41" MaxLength="50" Rows="3" TextMode="MultiLine"></asp:TextBox></div></div>
        <div style="position:absolute;top:22px; left:380px;" ><asp:Button ID="BTSalvaordine" runat="server" CausesValidation="False" CommandName="submit()" Text="Salva" Visible="True" /></div>
        
    </div>
    </form>
    <div id="divFRsub1" style="position:absolute; background-color: #FFFFFF; top:180px; width: 469px; height: 175px; display: none; overflow: hidden;">
	<iframe id="FRsub1" name="FRsub1" width="100%" height="100%" src="venditeFRordieditSub.aspx?IDc=&IDord=&FRtipo=1" marginwidth="1" marginheight="1" align="top" border="0" frameborder="0" scrolling="no"></iframe>
    
    </div>
</body>
</html>
