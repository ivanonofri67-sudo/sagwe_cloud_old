<%@ Import Namespace="System.Data.Common" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SQLClient" %>
<%@ Page Language="VB" Debug="true" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<script runat="server">
    Sub Page_Load(ByVal Sender As Object, ByVal E As EventArgs)
        Dim IDD As Long = CLng("0" & Request.QueryString("IDD"))
        Dim IDFat As Long = CLng("0" & Request.QueryString("IDFat"))
        Dim IDEle As Long = CLng("0" & Request.QueryString("IDEle"))
        If ("" & Session("IDAz")) = "" Then
            Response.Redirect("redirect.aspx?target=top&link=menusag.aspx")
        End If
        Dim IDAz As Long = Session("IDAz")
        Dim TXvalidate As Boolean = True
        Dim queryString As String
        If IsPostBack Then
            If Request.Form("HIcontrol") = "cerca" Then
                Dim TXcerca As String = Trim(Request.Form("TXcerca"))
                queryString = "SELECT Elementi.IDELEMENTO, Elementi.ELEMENTO, Elementi.ARTcodice, Tipo.TIPO, Marca.Marca FROM Elementi LEFT OUTER JOIN Marca ON Elementi.IDMarca = Marca.IDMarca LEFT OUTER JOIN Tipo ON Elementi.IDTIPO = Tipo.IDTIPO WHERE ("
                If Trim(TXcerca) <> "" Then
                    queryString = queryString & "(Elementi.ELEMENTO LIKE N'%" & TXcerca & "%') or (Elementi.ARTcodice LIKE N'%" & TXcerca & "%')"
                End If
                queryString = queryString & ") AND (Elementi.IDAz = " & IDAz & ")"
                Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                    Dim command As New SqlCommand(queryString, connection)
                    connection.Open()
                    Dim reader As SqlDataReader = command.ExecuteReader()
                    catlist.DataSource = reader
                    catlist.DataBind()
                End Using
                If catlist.Items.Count = 0 Then
                    CType(FindControl("notrova"), Label).Text() = "Ricerca Fallita"
                End If
            End If
            If Request.Form("HIcontrol2") = "nuovo" Then
                'MsgBox("sdfsdf")
                Dim TXnewelemento As String = Trim(Request.Form("TXnewelemento"))
                Dim TXnewartcod As String = Trim(Request.Form("TXnewartcod"))
                queryString = "SELECT IDELEMENTO FROM Elementi WHERE (ELEMENTO = '" & Replace(TXnewelemento, "'", "''") & "')  AND (ARTcodice = '" & Replace(TXnewartcod, "'", "''") & "') and (IDAz=" & IDAz & ")"
                Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                    Dim command As New SqlCommand(queryString, connection)
                    connection.Open()
                    Dim reader As SqlDataReader = command.ExecuteReader()
                    Try
                        If reader.Read() Then
                            TXvalidate = False
                        End If
                    Finally
                        ' Always call Close when done reading.
                        reader.Close()
                    End Try
                End Using
                If TXvalidate Then
                    Dim CBnewTipo As Long = CLng("0" & Request.Form("CBnewTipo"))
                    Dim CBnewMarca As Long = CLng("0" & Request.Form("CBnewMarca"))
                    'Dim vnewtipo As String = ""
                    'Dim vnewMarca As String = ""
                    'queryString = "SELECT TIPO FROM Tipo WHERE (IDTIPO = " & CBnewTipo & ")"
                    'Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                    'Dim command As New SqlCommand(queryString, connection)
                    'connection.Open()
                    'Dim reader As SqlDataReader = command.ExecuteReader()
                    'Try
                    'While reader.Read()
                    ' vnewtipo = reader("TIPO")
                    'End While
                    'Finally
                    'reader.Close()
                    'End Try
                    'End Using
                    'queryString = "SELECT Marca FROM Marca WHERE (IDMarca = " & CBnewMarca & ")"
                    'Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                    'Dim command As New SqlCommand(queryString, connection)
                    'connection.Open()
                    'Dim reader As SqlDataReader = command.ExecuteReader()
                    'Try
                    'While reader.Read()
                    'vnewMarca = reader("Marca")
                    'End While
                    'Finally
                    'reader.Close()
                    'End Try
                    'End Using
                    Dim CHnewnocod As Boolean
                    If Request.Form("CHnewnocod") = "on" Then
                        CHnewnocod = 1
                    Else
                        CHnewnocod = 0
                    End If
                    Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim sqlcomm As New SqlCommand
                        sqlcomm.Connection = sqlconnection
                        sqlcomm.CommandText = ("INSERT INTO Elementi ( ELEMENTO,ARTcodice, IDMarca, IDTipo, NoCod, IDAz ) VALUES( @MyData1, @MyData2, @MyData3, @MyData4, @MyData5," & IDAz & ");")
                        sqlcomm.Parameters.AddWithValue("@MyData1", TXnewelemento)
                        sqlcomm.Parameters.AddWithValue("@MyData2", TXnewartcod)
                        sqlcomm.Parameters.AddWithValue("@MyData3", CBnewMarca)
                        sqlcomm.Parameters.AddWithValue("@MyData4", CBnewTipo)
                        sqlcomm.Parameters.AddWithValue("@MyData5", CHnewnocod)
                        'sqlcomm.Parameters.AddWithValue("@MyData6", vnewtipo)
                        'sqlcomm.Parameters.AddWithValue("@MyData7", vnewMarca)
                        sqlconnection.Open()
                        sqlcomm.ExecuteNonQuery()
                        sqlconnection.Close()
                        sqlconnection.Dispose()
                    End Using
                    Dim Mmax As Long
                    queryString = "SELECT MAX(IDELEMENTO) AS Mmax FROM Elementi"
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
                    Response.Redirect("redirect.aspx?target=&link=" & Replace(Replace(("forniFR2insarti.aspx?IDD=" & IDD & "&IDFat=" & IDFat & "&IDEle=" & Mmax), "&", "~"), "?", "|"))

                End If

            End If
            If Request.Form("HIcontrol3") = "add" Then
                Dim vCodic As Long
                queryString = "SELECT Proggressivi.CodMaga FROM Proggressivi WHERE (IDAz=" & IDAz & ")"
                Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                    Dim command As New SqlCommand(queryString, connection)
                    connection.Open()
                    Dim reader As SqlDataReader = command.ExecuteReader()
                    Try
                        While reader.Read()
                            vCodic = CLng("0" & reader("CodMaga"))
                        End While
                    Finally
                        reader.Close()
                    End Try
                End Using
                
                Dim vqta As Integer = CInt("0" & Request.Form("TXQta"))
                Dim vnocod As Boolean
                vnocod = Request.Form("Hinocod")
                Dim t As Integer = 1
                Do While t < vqta + 1
                    If vnocod Then
                        queryString = "INSERT INTO Merce ( IDFat, Codice, TIPO, ELEMENTO, Importo, ivato, IDTIPO, IDELEMENTO, IDAz) VALUES(@MyData1, 0, @MyData2, @MyData3, @MyData4, @MyData5, @MyData6, @MyData7," & IDAz & ")"
                    Else
                        queryString = "INSERT INTO Merce ( IDFat, Codice, TIPO, ELEMENTO, Importo, ivato, IDTIPO, IDELEMENTO, IDAz) VALUES(@MyData1," & vCodic + t & ", @MyData2, @MyData3, @MyData4, @MyData5,@MyData6, @MyData7, " & IDAz & ")"
                    End If
                    Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim sqlcomm As New SqlCommand
                        sqlcomm.Connection = sqlconnection
                        sqlcomm.CommandText = (queryString)
                        sqlcomm.Parameters.AddWithValue("@MyData1", IDFat)
                        sqlcomm.Parameters.AddWithValue("@MyData2", Trim(Replace(Request.Form("HiaddTipo"), "'", "''")).ToString)
                        sqlcomm.Parameters.AddWithValue("@MyData3", Trim(Replace(Request.Form("Hiadddescrizione"), "'", "''")).ToString)
                        sqlcomm.Parameters.AddWithValue("@MyData4", Replace(Int(CSng(Request.Form("TXimponoiv")) * 100) / 100, ",", "."))
                        sqlcomm.Parameters.AddWithValue("@MyData5", Replace(Int(CSng(Request.Form("TXivato")) * 100) / 100, ",", "."))
                        sqlcomm.Parameters.AddWithValue("@MyData6", CLng(Request.Form("HiaddIDTipo")))
                        sqlcomm.Parameters.AddWithValue("@MyData7", CLng(Request.Form("HiaddIDEle")))
                        
                        sqlconnection.Open()
                        sqlcomm.ExecuteNonQuery()
                        sqlconnection.Close()
                        sqlconnection.Dispose()
                        'Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("forni.aspx?IDD=" & IDD & "&retIDfat=" & IDFat), "&", "~"), "?", "|"))
                    End Using
                    t = t + 1
                Loop
                If vnocod = False Then
                    Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim sqlcomm As New SqlCommand
                        sqlcomm.Connection = sqlconnection
                        sqlcomm.CommandText = ("UPDATE Proggressivi SET Proggressivi.CodMaga = " & (vCodic + t - 1) & " WHERE (IDAz=" & IDAz & ")")
                        sqlconnection.Open()
                        sqlcomm.ExecuteNonQuery()
                        sqlconnection.Close()
                        sqlconnection.Dispose()
                    End Using
                End If
                Dim vlistiold As Single = CSng("0" & Request.Form("Hilistiold"))
                Dim vlistino As Single = CSng("0" & Request.Form("TXlistino"))
                If vlistiold <> vlistino Then
                    Dim vidlistini As Long = CLng("0" & Request.Form("hiidlistini"))
                    If vidlistini = 0 Then
                        queryString = "INSERT INTO Listini ( IDDITTA, IDTIPO, IDELEMENTO, PREZZO, IDAz ) VALUES( @MyData1, @MyData2, @MyData3, @MyData4," & IDAz & ")"
                    Else
                        queryString = "UPDATE Listini SET Listini.IDDITTA = @MyData1, Listini.IDTIPO =@MyData2, Listini.IDELEMENTO=@MyData3, Listini.PREZZO=@MyData4 WHERE (IDLISTINI =" & vidlistini & ");"
                    End If
                    Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim sqlcomm As New SqlCommand
                        sqlcomm.Connection = sqlconnection
                        sqlcomm.CommandText = (queryString)
                        sqlcomm.Parameters.AddWithValue("@MyData1", IDD)
                        sqlcomm.Parameters.AddWithValue("@MyData2", CLng(Request.Form("HiaddIDTipo")))
                        sqlcomm.Parameters.AddWithValue("@MyData3", CLng(Request.Form("HiaddIDEle")))
                        sqlcomm.Parameters.AddWithValue("@MyData4", Replace(Int(vlistino * 100) / 100, ",", "."))
                        sqlconnection.Open()
                        sqlcomm.ExecuteNonQuery()
                        sqlconnection.Close()
                        sqlconnection.Dispose()
                    End Using
                    
                End If
                
                Response.Redirect("redirect.aspx?target=&link=" & Replace(Replace(("forniFR2insarti.aspx?IDD=" & IDD & "&IDFat=" & IDFat & "&refarti=1"), "&", "~"), "?", "|"))
                
                
                
                
                
                
                
                
                
                
                
            End If
 
        End If
        If Request.QueryString("act") = "newins" Then
            queryString = "SELECT Tipo.IDTIPO, Tipo.TIPO FROM Tipo WHERE (IDAz=" & IDAz & ")"
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                CBnewTipo.DataSource = reader
                CBnewTipo.DataBind()
            End Using
            queryString = "SELECT Marca.IDMarca, Marca.Marca FROM Marca WHERE (IDAz=" & IDAz & ") ORDER BY Marca"
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                CBnewMarca.DataSource = reader
                CBnewMarca.DataBind()
            End Using
            
            TXnewelemento.Text = Request.QueryString("strnewele")
            If Request.QueryString("actret") = "ret" Then
                TXnewelemento.Text = Request.QueryString("retTXnewelemento")
                TXnewartcod.Text = Request.QueryString("retTXnewartcod")
                CBnewTipo.SelectedValue = Request.QueryString("retCBnewTipo")
                CBnewMarca.SelectedValue = Request.QueryString("retCBnewMarca")
                If Request.QueryString("retCHnewnocod") = True Then
                    CHnewnocod.Checked = True
                Else
                    CHnewnocod.Checked = False
                End If
                
            End If
            
            
            
            
            
            
            
            
            
        End If
        If IDEle > 0 Then
            Dim vELEMENTO As String = ""
            Dim vIDMarca As Long = 0
            Dim vIDTIPO As Long = 0
            Dim vARTcodice As String = ""
            Dim vNoCod As Boolean = False
            Dim vMarca As String = ""
            Dim vTIPO As String = ""
            Dim vlistino As Long = 0
            Dim vidlistini As Long = 0
            Dim vricarico As Long = 0


            queryString = "SELECT { fn IFNULL(Elementi.ELEMENTO, '') } AS ELEMENTO, { fn IFNULL(Elementi.IDMarca, 0) } AS IDMarca, { fn IFNULL(Elementi.IDTIPO, 0) } AS IDTIPO, { fn IFNULL(Elementi.NoCod, 0) } AS NoCod, { fn IFNULL(Elementi.ARTcodice, '') } AS ARTcodice, { fn IFNULL(Marca.Marca, '') } AS Marca, { fn IFNULL(Tipo.TIPO, '') } AS TIPO FROM Elementi LEFT OUTER JOIN Tipo ON Elementi.IDTIPO = Tipo.IDTIPO LEFT OUTER JOIN Marca ON Elementi.IDMarca = Marca.IDMarca WHERE (Elementi.IDELEMENTO = " & IDEle & ")"
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                Try
                    While reader.Read()
                        vELEMENTO = Trim(reader("ELEMENTO"))
                        vIDMarca = CLng("0" & reader("IDMarca"))
                        vIDTIPO = CLng("0" & reader("IDTIPO"))
                        vARTcodice = Trim(reader("ARTcodice"))
                        If reader("NoCod") = True Then
                            vNoCod = 1
                        Else
                            vNoCod = 0
                        End If
                        vMarca = Trim(reader("Marca"))
                        vTIPO = Trim(reader("TIPO"))
 
                    End While
                Finally
                    reader.Close()
                End Try
            End Using
            queryString = "SELECT PREZZO, IDLISTINI FROM Listini WHERE (IDELEMENTO = " & IDEle & ")"
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                Try
                    While reader.Read()
                        vlistino = CSng(reader("PREZZO"))
                        vidlistini = CLng("0" & reader("IDLISTINI"))
                    End While
                Finally
                    reader.Close()
                End Try
            End Using
            queryString = "SELECT ricarico FROM Proggressivi WHERE (IDAz=" & IDAz & ")"
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                Try
                    While reader.Read()
                        vricarico = CSng(reader("ricarico"))
                    End While
                Finally
                    reader.Close()
                End Try
            End Using
            ' MsgBox(vNoCod)
            CType(FindControl("LBadddescrizione"), Label).Text() = vELEMENTO
            CType(FindControl("LBaddartcodice"), Label).Text() = vARTcodice
            CType(FindControl("LBnocod"), Label).Text() = IIf(vNoCod, "Si", "No")
            CType(FindControl("LBaddTipo"), Label).Text() = vTIPO
            CType(FindControl("LBaddmarca"), Label).Text() = vMarca
            
            Hiadddescrizione.Value = vELEMENTO
            Hiaddartcodice.Value = vARTcodice
            Hinocod.Value = vNoCod
            HiaddTipo.Value = vTIPO
            Hiaddmarca.Value = vMarca
            HiaddIDTipo.Value = vIDTIPO
            HiaddIDmarca.Value = vIDMarca
            Hilistiold.Value = vlistino
            hiidlistini.Value = vidlistini
            HiaddIDEle.Value = IDEle
            TXlistino.Text = vlistino
            Hiricarico.Value = vricarico
            LBcalcricarico.Text = vricarico
            Hiivabase.Value = Session("ivabase")
            Lbivabase.Text = CInt("0" & Session("ivabase"))
            
        End If
        
        
        
    End Sub
</script>
<link href="style/sito.css" rel="stylesheet" type="text/css" />
<link href="style/south-street/jquery-ui-1.10.2.custom.css" rel="stylesheet">
<script src="Scripts/jquery-1.9.1.js" type="text/javascript"></script>
<script src="Scripts/jquery-ui-1.10.3.custom.js" type="text/javascript"></script>
<script src="Scripts/jquery.ui.datepicker-it.js" type="text/javascript"></script>

<script type="text/javascript">
    $(function () {
        $("#<%= TXimponoiv.ClientID %>").attr('Onblur', 'TXimpconvalida(this); calciva2ric(<%=Session("ivabase") %>,1)');
        $("#<%= TXimponoiv.ClientID %>").attr('onDblClick', 'TXimpconvalida(this); calciva3ric(<%=Session("ivabase") %>,1)');
        $("#<%= TXivato.ClientID %>").attr('Onblur', 'TXimpconvalida(this); calciva2ric(<%=Session("ivabase") %>,2)');
        $("#<%= TXivato.ClientID %>").attr('onDblClick', 'TXimpconvalida(this); calciva3ric(<%=Session("ivabase") %>,2)');
        $("#<%= TXlistino.ClientID %>").attr('onDblClick', 'TXimpconvalida(this); calciva3ric(<%=Session("ivabase") %>,3)');

        $("#<%= TXcalcnoiva.ClientID %>").attr('Onblur', 'TXimpconvalida(this); calcola(2)');
        $("#<%= TXcalcnoiva.ClientID %>").attr('onDblClick', 'TXimpconvalida(this); calcola(1)');
        $("#<%= TXcalcivato.ClientID %>").attr('Onblur', 'TXimpconvalida(this); calcola(3)');
        $("#<%= TXcalcivato.ClientID %>").attr('onDblClick', 'TXimpconvalida(this); calcola(1)');
        $("#<%= TXcalcricarico.ClientID %>").attr('Onblur', 'TXimpconvalida(this); calcola(4)');
        $("#<%= TXcalcricarico.ClientID %>").attr('onDblClick', 'TXimpconvalida(this); calcola(1)');

        var ricarico = $('#Hiricarico').val()
        $("#TXcalcricarico").val(ricarico);
        if (getUrlVar("refarti") == "1") {
            parent.FRordi.location.href = 'forniFR2arti.aspx?IDD=' + getUrlVar("IDD") + '&IDFat=' + getUrlVar("IDFat") + '&height=100';
        };




    });
    function calcola(ope) {
        var ivabase = $('#Hiivabase').val()
        var ricarico = $('#Hiricarico').val()
        var imponoiv = $('#TXimponoiv').val()
        if (ope == 1) {
            $("#TXcalcnoiva").val(imponoiv * (1 + (ricarico / 100)));
            $("#TXcalcivato").val(imponoiv * (1 + (ricarico / 100)) * (1 + (ivabase / 100)));
            $('#TXcalcnoiva').css('background', '#ffffff');
            $('#TXcalcnoiva').css('cursor', 'text');
            $('#TXcalcivato').css('background', '#ffffff');
            $('#TXcalcivato').css('cursor', 'text');        
        };
        if (ope == 2) {
            var calcivato = '' + Math.round($('#TXcalcnoiva').val().replace(',', '.') * ((ivabase / 100) + 1) * 100) / 100
            var calcricarico = '' + Math.round(($('#TXcalcnoiva').val().replace(',', '.') / imponoiv) * 100) - 100
            $("#TXcalcivato").val(calcivato);
            $("#TXcalcricarico").val(calcricarico);

        };
        if (ope == 3) {
            var calcnoiva = '' + Math.round($('#TXcalcivato').val().replace(',', '.') / ((ivabase / 100) + 1) * 100) / 100
            var calcricarico = '' + Math.round((calcnoiva / imponoiv) * 100) - 100
            $("#TXcalcnoiva").val(calcnoiva);
            $("#TXcalcricarico").val(calcricarico);

        };
        if (ope == 4) {
            var calcnoiva = '' + Math.round(imponoiv * (($('#TXcalcricarico').val().replace(',', '.') / 100) + 1) * 100) / 100
            var calcivato = '' + Math.round(calcnoiva * ((ivabase / 100) + 1) * 100) / 100
            $("#TXcalcnoiva").val(calcnoiva);
            $("#TXcalcivato").val(calcivato);

        };
    };
    function calciva2ric(ivabase, ope) {
        //alert($('#TXimpordine').val().replace(',', '.'));
        if (ope == 1) {
            if (parseInt($('#TXlistino').val().replace(',', '.')) == 0) {
                var ricarico = $('#Hiricarico').val()
                var listino = '' + Math.round($('#TXimponoiv').val().replace(',', '.') * ((ricarico / 100) + 1) * 100) / 100
                $('#TXlistino').val(listino.replace('.', ','));
                var calcricarico = $('#TXcalcricarico').val()
                var calcnoiva = '' + Math.round($('#TXimponoiv').val().replace(',', '.') * ((ricarico / 100) + 1) * 100) / 100
                $('#TXcalcnoiva').val(listino.replace('.', ','));
                var ivabase = $('#Hiivabase').val()
                var calcivato = '' + Math.round(calcnoiva * ((ivabase / 100) + 1) * 100) / 100
                $('#TXcalcnoiva').val(calcnoiva.replace('.', ','));
                $('#TXcalcivato').val(calcivato.replace('.', ','));
            } else {
                var ricarico = $('#Hiricarico').val()
                if (Math.round($('#TXlistino').val().replace(',', '.') * 100) / 100 != Math.round($('#TXimponoiv').val().replace(',', '.') * ((ricarico / 100) + 1) * 100) / 100) {
                    $('#TXlistino').css('background', '#FF3300');
                    $('#TXlistino').css('cursor', 'pointer');
                    $('#TXcalcnoiva').css('background', '#FF3300');
                    $('#TXcalcnoiva').css('cursor', 'pointer');
                    $('#TXcalcivato').css('background', '#FF3300');
                    $('#TXcalcivato').css('cursor', 'pointer');
                }          
            };
            if (parseInt($('#TXivato').val().replace(',', '.')) == 0) {
                var impo = '' + Math.round($('#TXimponoiv').val().replace(',', '.') * ((ivabase / 100) + 1) * 100) / 100
                $('#TXivato').val(impo.replace('.', ','));

            } else {
                if (Math.round($('#TXivato').val().replace(',', '.') * 100) / 100 != Math.round($('#TXimponoiv').val().replace(',', '.') * ((ivabase / 100) + 1) * 100) / 100) {
                    $('#TXivato').css('background', '#FF3300');
                    $('#TXivato').css('cursor', 'pointer');
                }
            };
        } else {
            if (parseInt($('#TXimponoiv').val().replace(',', '.')) == 0) {
                var impo = '' + Math.round($('#TXivato').val().replace(',', '.') / ((ivabase / 100) + 1) * 100) / 100
                $('#TXimponoiv').val(impo.replace('.', ','));
            } else {
                if (Math.round($('#TXimponoiv').val().replace(',', '.') * 100) / 100 != Math.round($('#TXivato').val().replace(',', '.') / ((ivabase / 100) + 1) * 100) / 100) {
                    $('#TXimponoiv').css('background', '#FF3300');
                    $('#TXimponoiv').css('cursor', 'pointer');
                    $('#TXlistino').css('background', '#FF3300');
                    $('#TXlistino').css('cursor', 'pointer');
                }
            };
        }
    };
    function calciva3ric(ivabase, ope) {
        //alert(ope);
        if (ope == 1) {
            var impo = '' + Math.round($('#TXivato').val().replace(',', '.') / ((ivabase / 100) + 1) * 100) / 100
            $('#TXimponoiv').val(impo.replace('.', ','));
            $('#TXimponoiv').css('background', '#ffffff');
            $('#TXimponoiv').css('cursor', 'text');
        } else {
            if (ope == 3) {
                var ricarico = $('#Hiricarico').val()
                var impo = '' + Math.round($('#TXimponoiv').val().replace(',', '.') * ((ricarico / 100) + 1) * 100) / 100
                $('#TXlistino').val(impo.replace('.', ','));
                $('#TXlistino').css('background', '#ffffff');
                $('#TXlistino').css('cursor', 'text');
            } else {
                var impo = '' + Math.round($('#TXimponoiv').val().replace(',', '.') * ((ivabase / 100) + 1) * 100) / 100
                $('#TXivato').val(impo.replace('.', ','));
                $('#TXivato').css('background', '#ffffff');
                $('#TXivato').css('cursor', 'text');
            }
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
</script>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div style="position:absolute; background-color: #FFFFFF; width: 457px; height: 120px;">
    <%  If Request.QueryString("act") = "newins" Then%>
        <div class="DVTXimpu" style="top:0px; left:5px; width:350px;" >Elemento&nbsp;<div class="DVTXimpusub" style="left:90px;"><asp:TextBox ID="TXnewelemento" runat="server" Text="" Columns="30" MaxLength="50"></asp:TextBox></div></div>
        <div class="DVTXimpu" style="top:23px; left:5px; width:250px;" >Cod.Articolo&nbsp;<div class="DVTXimpusub" style="left:90px;"><asp:TextBox ID="TXnewartcod" runat="server" Text="" Columns="20" MaxLength="50"></asp:TextBox></div></div>
        <div class="DVTXimpu" style="top:23px; left:255px; width:100px;" >No Cod.&nbsp;<div class="DVTXimpusub" style="left:50px;">
            <asp:CheckBox ID="CHnewnocod" runat="server" /></div></div>
        <div class="DVTXimpu" style="top:46px; left:5px; width:350px;" >Genere&nbsp;<div class="DVTXimpusub" style="left:60px;">
        <asp:DropDownList ID="CBnewTipo" runat="server"  DataTextField="TIPO" DataValueField="IDTIPO" AppendDataBoundItems="True"><asp:ListItem Text="Seleziona ..." Value="0"></asp:ListItem></asp:DropDownList></div></div>
        <div class="DVTXimpu" style="top:69px; left:5px; width:350px;" >Marca&nbsp;<div class="DVTXimpusub" style="left:60px;">
        <asp:DropDownList ID="CBnewMarca" runat="server"  DataTextField="Marca" DataValueField="IDMarca" AppendDataBoundItems="True" ><asp:ListItem Text="Seleziona ..." Value="0"></asp:ListItem></asp:DropDownList></div></div>
        <div style="position:absolute;top:0px; left:380px;" ><asp:Button ID="Button1" runat="server" CausesValidation="False" CommandName="submit()" Text="Salva" Visible="True" /></div>
        <div style="position:absolute;top:48px; left:250px;"><div class="tastocartella" style=" width: 100px; height: 16px; " id="TCgestitipo" onclick="$('#divSubedit', window.parent.document).css('display','block'); $('#divFReditblock', window.parent.document).css('display','block'); parent.FRSubedit.location='SubEditDB.aspx?IDD=<%= Request.QueryString("IDD") %>&IDFat=<%= Request.QueryString("IDFat") %>&act=tipo&retTXnewelemento='+ $('#TXnewelemento').val() + '&retTXnewartcod='+ $('#TXnewartcod').val() +'&retCBnewTipo='+ $('#CBnewTipo').val() +'&retCBnewMarca='+ $('#CBnewMarca').val()+'&retCHnewnocod='+ $('#CHnewnocod').prop('checked');">Gest.Genere</div></div>
        <div style="position:absolute;top:71px; left:250px;"><div class="tastocartella" style="width: 100px; height: 16px; " id="TCgestimarca" onclick="$('#divSubedit', window.parent.document).css('display','block'); $('#divFReditblock', window.parent.document).css('display','block'); parent.FRSubedit.location='SubEditDB.aspx?IDD=<%= Request.QueryString("IDD") %>&IDFat=<%= Request.QueryString("IDFat") %>&act=marca&retTXnewelemento='+ $('#TXnewelemento').val() + '&retTXnewartcod='+ $('#TXnewartcod').val() +'&retCBnewTipo='+ $('#CBnewTipo').val() +'&retCBnewMarca='+ $('#CBnewMarca').val()+'&retCHnewnocod='+ $('#CHnewnocod').prop('checked');">Gest.Marche</div></div>
        <asp:HiddenField ID="HIcontrol2" runat="server" Value="nuovo" />

        
        <% 
        Else
            If CLng("0" & Request.QueryString("IDEle")) = 0 Then
                %>
        <div class="DVTXimpu" style="top:0px; left:5px; width:350px;" >Cerca&nbsp;<div class="DVTXimpusub" style="left:90px;"><asp:TextBox ID="TXcerca" runat="server" Text="" Columns="30" MaxLength="50"></asp:TextBox></div></div>
        <div style="position:absolute;top:0px; left:380px;" ><asp:Button ID="BTSalvaordine" runat="server" CausesValidation="False" CommandName="submit()" Text="Cerca" Visible="True" />
        <asp:Label ID="Notrova" runat="server" Text="" ForeColor="Red"></asp:Label></div>
        <asp:HiddenField ID="HIcontrol" runat="server" Value="cerca" />
        <div style="position:absolute; overflow: auto; top:23px; left:5px; width: 350px; height: 97px; font-size:10px;">
            <table cellpadding="3" cellspacing="0" border="1" width="100%" style="border-style:solid; border-width:1px; border-color:black">
            <asp:Repeater ID="catlist" runat="server">
            <ItemTemplate>
                <tr class="gridaav" style="font-size: small; cursor: pointer; " onclick="location.href='forniFR2insarti.aspx?IDD=<%= Request.QueryString("IDD") %>&IDFat=<%= Request.QueryString("IDFat") %>&IDEle=<%# DataBinder.Eval(Container.DataItem, "IDELEMENTO")%>'">
                    <td ><%# DataBinder.Eval(Container.DataItem, "ELEMENTO")%></td>
                    <td width="60" ><%# DataBinder.Eval(Container.DataItem, "ARTcodice")%></td>
                </tr>
            </ItemTemplate>
            </asp:Repeater>
            </table>
        </div>
        <div style="position:absolute;top:70px; left:380px;">
            <div class="tastocartella" style="width: 70px; height: 16px; " id="TCNew" onclick="location.href='forniFR2insarti.aspx?IDD=<%= Request.QueryString("IDD") %>&IDFat=<%= Request.QueryString("IDFat") %>&act=newins&strnewele=' + $('#TXcerca').val()">Nuovo art.</div>
        </div>
        <%  Else%>

        <div class="DVTXimpu" style="top:0px; left:5px; width:350px; height:60px;">
        Descr.: <asp:Label ID="LBadddescrizione" runat="server" Text="sdfsf"></asp:Label><br />
        Codice Art. : <asp:Label ID="LBaddartcodice" runat="server" Text="sdfsdfsdf"></asp:Label> - No cod.:<asp:Label ID="LBnocod" runat="server" Text="ss"></asp:Label><br />
        Genere : <asp:Label ID="LBaddTipo" runat="server" Text="ddd"></asp:Label> - Marca : <asp:Label ID="LBaddmarca" runat="server" Text="fff"></asp:Label>
        </div>
        <div class="DVTXimpu" style="top:61px; left:5px; width:50px; height:45px;" >Q.tà
        <div class="DVTXimpusub" style="top:20px;"><asp:TextBox ID="TXQta" runat="server" Text="1" Columns="1" MaxLength="3"></asp:TextBox></div></div>
        <div class="DVTXimpu" style="top:61px; left:55px; width:100px; height:45px;" >Imponibile
        <div class="DVTXimpusub" style="top:20px;"><asp:TextBox ID="TXimponoiv" runat="server" Text="0" Columns="10" MaxLength="12" style="text-align:right"></asp:TextBox></div></div>
        <div class="DVTXimpu" style="top:61px; left:155px; width:100px; height:45px;" >Ivato (IVA:<asp:Label ID="Lbivabase" runat="server" Text=""></asp:Label>%)
        <div class="DVTXimpusub" style="top:20px;"><asp:TextBox ID="TXivato" runat="server" Text="0" Columns="10" MaxLength="12" style="text-align:right"></asp:TextBox></div></div>
        <div class="DVTXimpu" style="top:61px; left:255px; width:100px; height:45px;" >Listino
        <div class="DVTXimpusub" style="top:20px;"><asp:TextBox ID="TXlistino" runat="server" Text="0" Columns="10" MaxLength="12" style="text-align:right"></asp:TextBox></div></div>
        <div style="position:absolute;top:0px; left:380px;" ><asp:Button ID="Button2" runat="server" CausesValidation="False" CommandName="submit()" Text="Salva" Visible="True" /></div>

        <asp:HiddenField ID="Hiadddescrizione" runat="server" Value="" />
        <asp:HiddenField ID="Hiaddartcodice" runat="server" Value="" />
        <asp:HiddenField ID="Hinocod" runat="server" Value="0" />
        <asp:HiddenField ID="HiaddTipo" runat="server" Value="" />
        <asp:HiddenField ID="Hiaddmarca" runat="server" Value="" />
        <asp:HiddenField ID="HiaddIDTipo" runat="server" Value="0" />
        <asp:HiddenField ID="HiaddIDmarca" runat="server" Value="0" />
        <asp:HiddenField ID="HiaddIDEle" runat="server" Value="0" />
        <asp:HiddenField ID="Hilistiold" runat="server" Value="0" />
        <asp:HiddenField ID="hiidlistini" runat="server" Value="0" />
        
        <asp:HiddenField ID="Hiricarico" runat="server" Value="0" />
        <asp:HiddenField ID="Hiivabase" runat="server" Value="0" />
        <asp:HiddenField ID="HIcontrol3" runat="server" Value="add" />

        <div class="DVTXimpu" style="top:25px; left:360px; width:94px; height:80px; font-size: x-small; text-align: center;" >ricar.(<asp:Label ID="LBcalcricarico" runat="server" Text="Label"></asp:Label>%)
        <asp:TextBox ID="TXcalcricarico" runat="server" Text="0" MaxLength="3" style="text-align:right; width:20px;" Font-Size="X-Small"></asp:TextBox>
        list.noiva
        <asp:TextBox ID="TXcalcnoiva" runat="server" Text="0" Columns="5" MaxLength="12" style="text-align:right" Font-Size="X-Small"></asp:TextBox>
        list.Ivato
        <asp:TextBox ID="TXcalcivato" runat="server" Text="0" Columns="5" MaxLength="12" style="text-align:right" Font-Size="X-Small"></asp:TextBox>
        <div class="tastocartella" style="width: 92px; height: 16px;" id="TCdpclick" onclick="$('#TXlistino').val($('#TXcalcnoiva').val())"><--aggiorna</div>
        </div>
        <%  End If
        End If%>
    </div>
    </form>
</body>
</html>
