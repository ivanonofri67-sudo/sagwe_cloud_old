
<%@ Import Namespace="System.Data.Common" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SQLClient" %>
<%@ Page Language="VB" Debug="true" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<script runat="server">
    Sub Page_Load(ByVal Sender As Object, ByVal E As EventArgs)
        Dim IDc As Integer = Request.QueryString("IDc")
        Dim IDsel As Long = Request.QueryString("IDsel")
        Dim act As String = Request.QueryString("act")
        Dim opesel As Integer = Request.QueryString("opesel")
        If ("" & Session("IDAz")) = "" Then
            Response.Redirect("redirect.aspx?target=top&link=menusag.aspx")
        End If
        Dim IDAz As Long = Session("IDAz")
        txtest.Text = Request.Form("TXFinanziaria")
        Dim queryString As String
        Dim IDfina As Long
        Dim TXvalidate As Boolean = True
        If act = "editdaav" And IDsel > 0 Then
            divtiteditdaav.Attributes.Add("style", "background-color:#008000;color:#ffffff;")
            divtiteditdaav.InnerText = "Modifica pagamento n°" & IDsel
            If IsPostBack Then
                Dim ccod As Long
                Dim opeselnew As Long = Request.Form("TXtipopaga")

                If opeselnew = 11 Then
                    If Not IsDate(Request.Form("TXdatadaav")) Then
                        TXvalidate = False
                        TXdatadaav.Attributes.Add("Style", "border-color: #FF0000")
                    ElseIf Not IsNumeric(Request.Form("TXimpo")) Then
                        TXvalidate = False
                        TXimpo.Attributes.Add("Style", "border-color: #FF0000")
                    ElseIf Not IsDate(Request.Form("TXdatascad")) And (opeselnew > 2 And opeselnew < 7) Then
                        TXvalidate = False
                        TXdatascad.Attributes.Add("Style", "border-color: #FF0000")
                    ElseIf Not IsNumeric(Request.Form("TXdare")) And (opeselnew = 8) Then
                        TXvalidate = False
                        TXdare.Attributes.Add("Style", "border-color: #FF0000")
                    ElseIf Not IsNumeric(Request.Form("TXavere")) And (opeselnew = 8) Then
                        TXvalidate = False
                        TXavere.Attributes.Add("Style", "border-color: #FF0000")
                    End If
                    If opesel = 11 And TXvalidate = True Then
                        Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                            Dim sqlcomm As New SqlCommand
                            sqlcomm.Connection = sqlconnection
                            sqlcomm.CommandText = ("UPDATE Finanziamenti SET Finanziamenti.Data = @MyData1, Finanziamenti.Importo = @MyData2, Finanziamenti.IDFinanziaria = @MyData3 WHERE (((Finanziamenti.IDFinanziamento)=" & IDsel & "));")
                            sqlcomm.Parameters.AddWithValue("@MyData1", DateForSQL(Request.Form("TXdatadaav")))
                            sqlcomm.Parameters.AddWithValue("@MyData2", Replace(Int(CSng(Request.Form("TXimpo")) * 100) / 100, ",", "."))
                            sqlcomm.Parameters.AddWithValue("@MyData3", Request.Form("TXFinanziaria"))
                            sqlconnection.Open()
                            sqlcomm.ExecuteNonQuery()
                            sqlconnection.Close()
                            sqlconnection.Dispose()
                            ccod = IDsel
                            'Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("vendite.aspx?IDc=" & IDc & "&retIDord=" & IDord), "&", "~"), "?", "|"))
                        End Using
                    Else
                        Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                            Dim sqlcomm As New SqlCommand
                            sqlcomm.Connection = sqlconnection
                            sqlcomm.CommandText = ("INSERT INTO Finanziamenti ( IDCliente, Data, Importo, Operazione, IDFinanziaria,IDAz ) VALUES(" & IDc & ", @MyData1, @MyData2, 0, @MyData3," & IDaz & " );")
                            sqlcomm.Parameters.AddWithValue("@MyData1", DateForSQL(Request.Form("TXdatadaav")))
                            sqlcomm.Parameters.AddWithValue("@MyData2", Replace(Int(CSng(Request.Form("TXimpo")) * 100) / 100, ",", "."))
                            sqlcomm.Parameters.AddWithValue("@MyData3", Request.Form("TXFinanziaria"))
                            sqlconnection.Open()
                            sqlcomm.ExecuteNonQuery()
                            sqlconnection.Close()
                            sqlconnection.Dispose()
                            'Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("vendite.aspx?IDc=" & IDc & "&retIDord=" & IDord), "&", "~"), "?", "|"))
                        End Using
                        Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                            Dim sqlcomm As New SqlCommand
                            sqlcomm.Connection = sqlconnection
                            sqlcomm.CommandText = ("DELETE FROM DaAv WHERE (IDDaAv=" & IDsel & ");")
                            sqlconnection.Open()
                            sqlcomm.ExecuteNonQuery()
                            sqlconnection.Close()
                            sqlconnection.Dispose()
                            'Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("vendite.aspx?IDc=" & IDc & "&retIDord=" & IDord), "&", "~"), "?", "|"))
                        End Using
                        queryString = "SELECT Max(Finanziamenti.IDFinanziamento) AS MMax FROM Finanziamenti;"
                        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                            
                            Dim command As New SqlCommand(queryString, connection)
                            connection.Open()
                            Dim reader As SqlDataReader = command.ExecuteReader()
                            Try
                                While reader.Read()
                                    ccod = reader("MMax")
                                End While
                            Finally
                                reader.Close()
                            End Try
                            'Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("vendite.aspx?IDc=" & IDc & "&retIDord=" & ccod), "&", "~"), "?", "|"))
                        End Using
                        
                    End If
                    Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("vendite.aspx?IDc=" & IDc & "&retIDdaav=" & ccod & "&retopesel=" & opeselnew & "&scrtp=" & Request.QueryString("scrtp")), "&", "~"), "?", "|"))
                Else
                    If opesel = 11 Then
                        If Not IsDate(Request.Form("TXdatadaav")) Then
                            TXvalidate = False
                            TXdatadaav.Attributes.Add("Style", "border-color: #FF0000")
                        ElseIf Not IsNumeric(Request.Form("TXimpo")) Then
                            TXvalidate = False
                            TXimpo.Attributes.Add("Style", "border-color: #FF0000")
                        ElseIf Not IsDate(Request.Form("TXdatascad")) And (opeselnew > 2 And opeselnew < 7) Then
                            TXvalidate = False
                            TXdatascad.Attributes.Add("Style", "border-color: #FF0000")
                        ElseIf Not IsNumeric(Request.Form("TXdare")) And (opeselnew = 8) Then
                            TXvalidate = False
                            TXdare.Attributes.Add("Style", "border-color: #FF0000")
                        ElseIf Not IsNumeric(Request.Form("TXavere")) And (opeselnew = 8) Then
                            TXvalidate = False
                            TXavere.Attributes.Add("Style", "border-color: #FF0000")
                        End If
                        Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                            Dim sqlcomm As New SqlCommand
                            sqlcomm.Connection = sqlconnection
                            sqlcomm.CommandText = ("DELETE FROM Finanziamenti WHERE (IDFinanziamento=" & IDsel & ");")
                            sqlconnection.Open()
                            sqlcomm.ExecuteNonQuery()
                            sqlconnection.Close()
                            sqlconnection.Dispose()
                            'Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("vendite.aspx?IDc=" & IDc & "&retIDord=" & IDord), "&", "~"), "?", "|"))
                        End Using
                        Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                            Dim sqlcomm As New SqlCommand
                            sqlcomm.Connection = sqlconnection
                            Select Case opeselnew
                                Case 2, 7, 12, 18
                                    sqlcomm.CommandText = ("INSERT INTO DaAv ( IDCliente, Data, Operazione, Descrizione, Dare, Avere, IDAz ) VALUES(" & IDc & ", @MyData1, " & opeselnew & ", @MyData2, 0, @MyData3," & IDaz & ")")
                                    sqlcomm.Parameters.AddWithValue("@MyData1", DateForSQL(Request.Form("TXdatadaav")))
                                    sqlcomm.Parameters.AddWithValue("@MyData2", Request.Form("TXdescrizione"))
                                    sqlcomm.Parameters.AddWithValue("@MyData3", Replace(Int(CSng(Request.Form("TXimpo")) * 100) / 100, ",", "."))
                                Case 3, 4
                                    sqlcomm.CommandText = ("INSERT INTO DaAv ( IDCliente, Data, Operazione, Descrizione, Dare, Avere, [Data Scadenza], [Banca Appoggio], Firmatario, CC, Numero, IDAz ) VALUES(" & IDc & ", @MyData1, " & opeselnew & ", @MyData2, 0, @MyData3, @MyData4, @MyData5, @MyData6, @MyData7, @MyData8," & IDaz & ")")
                                    sqlcomm.Parameters.AddWithValue("@MyData1", DateForSQL(Request.Form("TXdatadaav")))
                                    sqlcomm.Parameters.AddWithValue("@MyData2", Request.Form("TXdescrizione"))
                                    sqlcomm.Parameters.AddWithValue("@MyData3", Replace(Int(CSng(Request.Form("TXimpo")) * 100) / 100, ",", "."))
                                    sqlcomm.Parameters.AddWithValue("@MyData4", DateForSQL(Request.Form("TXdatascad")))
                                    sqlcomm.Parameters.AddWithValue("@MyData5", Request.Form("TXbanca"))
                                    sqlcomm.Parameters.AddWithValue("@MyData6", Request.Form("TXfirma"))
                                    sqlcomm.Parameters.AddWithValue("@MyData7", Request.Form("TXCC"))
                                    sqlcomm.Parameters.AddWithValue("@MyData8", Request.Form("TXnumass"))
                                Case 5, 6
                                    sqlcomm.CommandText = ("INSERT INTO DaAv ( IDCliente, Data, Operazione, Descrizione, Dare, Avere, [Data Scadenza], [Banca Appoggio], Firmatario, IDAz ) VALUES(" & IDc & ", @MyData1, " & opeselnew & ", @MyData2, 0, @MyData3, @MyData4, @MyData5, @MyData6," & IDaz & ")")
                                    sqlcomm.Parameters.AddWithValue("@MyData1", DateForSQL(Request.Form("TXdatadaav")))
                                    sqlcomm.Parameters.AddWithValue("@MyData2", Request.Form("TXdescrizione"))
                                    sqlcomm.Parameters.AddWithValue("@MyData3", Replace(Int(CSng(Request.Form("TXimpo")) * 100) / 100, ",", "."))
                                    sqlcomm.Parameters.AddWithValue("@MyData4", DateForSQL(Request.Form("TXdatascad")))
                                    sqlcomm.Parameters.AddWithValue("@MyData5", Request.Form("TXbanca"))
                                    sqlcomm.Parameters.AddWithValue("@MyData6", Request.Form("TXfirma"))
                                Case 8
                                    sqlcomm.CommandText = ("INSERT INTO DaAv ( IDCliente, Data, Operazione, Descrizione, Dare, Avere, IDAz ) VALUES(" & IDc & ", @MyData1, " & opeselnew & ", @MyData2, @MyData3, @MyData4," & IDaz & " )")
                                    sqlcomm.Parameters.AddWithValue("@MyData1", DateForSQL(Request.Form("TXdatadaav")))
                                    sqlcomm.Parameters.AddWithValue("@MyData2", Request.Form("TXdescrizione"))
                                    sqlcomm.Parameters.AddWithValue("@MyData3", Replace(Int(CSng(Request.Form("TXdare")) * 100) / 100, ",", "."))
                                    sqlcomm.Parameters.AddWithValue("@MyData4", Replace(Int(CSng(Request.Form("TXavere")) * 100) / 100, ",", "."))
                            End Select
                            sqlconnection.Open()
                            sqlcomm.ExecuteNonQuery()
                            sqlconnection.Close()
                            sqlconnection.Dispose()
                            'Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("vendite.aspx?IDc=" & IDc & "&retIDord=" & IDord), "&", "~"), "?", "|"))
                        End Using
                        queryString = "SELECT Max(IDDaAv) AS MMax FROM DaAv;"
                        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                            
                            Dim command As New SqlCommand(queryString, connection)
                            connection.Open()
                            Dim reader As SqlDataReader = command.ExecuteReader()
                            Try
                                While reader.Read()
                                    ccod = reader("MMax")
                                End While
                            Finally
                                reader.Close()
                            End Try
                            'Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("vendite.aspx?IDc=" & IDc & "&retIDord=" & ccod), "&", "~"), "?", "|"))
                        End Using
                    Else
                        If Not IsDate(Request.Form("TXdatadaav")) Then
                            TXvalidate = False
                            TXdatadaav.Attributes.Add("Style", "border-color: #FF0000")
                        ElseIf Not IsNumeric(Request.Form("TXimpo")) Then
                            TXvalidate = False
                            TXimpo.Attributes.Add("Style", "border-color: #FF0000")
                        ElseIf Not IsDate(Request.Form("TXdatascad")) And (opeselnew > 2 And opeselnew < 7) Then
                            TXvalidate = False
                            TXdatascad.Attributes.Add("Style", "border-color: #FF0000")
                        ElseIf Not IsNumeric(Request.Form("TXdare")) And (opeselnew = 8) Then
                            TXvalidate = False
                            TXdare.Attributes.Add("Style", "border-color: #FF0000")
                        ElseIf Not IsNumeric(Request.Form("TXavere")) And (opeselnew = 8) Then
                            TXvalidate = False
                            TXavere.Attributes.Add("Style", "border-color: #FF0000")
                        End If
                        Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                            Dim sqlcomm As New SqlCommand
                            sqlcomm.Connection = sqlconnection
                            Select Case opeselnew
                                Case 2, 7, 12, 18
                                    sqlcomm.CommandText = ("UPDATE DaAv SET DaAv.Data = @MyData1, DaAv.Operazione = " & opeselnew & ", DaAv.Descrizione = @MyData2, DaAv.Dare = 0, DaAv.Avere = @MyData3 WHERE (((DaAv.IDDaAv)=" & IDsel & "));")
                                    sqlcomm.Parameters.AddWithValue("@MyData1", DateForSQL(Request.Form("TXdatadaav")))
                                    sqlcomm.Parameters.AddWithValue("@MyData2", Request.Form("TXdescrizione"))
                                    sqlcomm.Parameters.AddWithValue("@MyData3", Replace(Int(CSng(Request.Form("TXimpo")) * 100) / 100, ",", "."))
                                Case 3, 4
                                    sqlcomm.CommandText = ("UPDATE DaAv SET DaAv.Data = @MyData1, DaAv.Operazione = " & opeselnew & ", DaAv.Descrizione = @MyData2, DaAv.Dare = 0, DaAv.Avere = @MyData3, DaAv.[Data Scadenza] = @MyData4, DaAv.[Banca Appoggio] = @MyData5, DaAv.Firmatario = @MyData6, DaAv.CC = @MyData7, DaAv.Numero = @MyData8   WHERE (((DaAv.IDDaAv)=" & IDsel & "));")
                                    sqlcomm.Parameters.AddWithValue("@MyData1", DateForSQL(Request.Form("TXdatadaav")))
                                    sqlcomm.Parameters.AddWithValue("@MyData2", Request.Form("TXdescrizione"))
                                    sqlcomm.Parameters.AddWithValue("@MyData3", Replace(Int(CSng(Request.Form("TXimpo")) * 100) / 100, ",", "."))
                                    sqlcomm.Parameters.AddWithValue("@MyData4", DateForSQL(Request.Form("TXdatascad")))
                                    sqlcomm.Parameters.AddWithValue("@MyData5", Request.Form("TXbanca"))
                                    sqlcomm.Parameters.AddWithValue("@MyData6", Request.Form("TXfirma"))
                                    sqlcomm.Parameters.AddWithValue("@MyData7", Request.Form("TXCC"))
                                    sqlcomm.Parameters.AddWithValue("@MyData8", Request.Form("TXnumass"))
                                Case 5, 6
                                    sqlcomm.CommandText = ("UPDATE DaAv SET DaAv.Data = @MyData1, DaAv.Operazione = " & opeselnew & ", DaAv.Descrizione = @MyData2, DaAv.Dare = 0, DaAv.Avere = @MyData3, DaAv.[Data Scadenza] = @MyData4, DaAv.[Banca Appoggio] = @MyData5, DaAv.Firmatario = @MyData6 WHERE (((DaAv.IDDaAv)=" & IDsel & "));")
                                    sqlcomm.Parameters.AddWithValue("@MyData1", DateForSQL(Request.Form("TXdatadaav")))
                                    sqlcomm.Parameters.AddWithValue("@MyData2", Request.Form("TXdescrizione"))
                                    sqlcomm.Parameters.AddWithValue("@MyData3", Replace(Int(CSng(Request.Form("TXimpo")) * 100) / 100, ",", "."))
                                    sqlcomm.Parameters.AddWithValue("@MyData4", DateForSQL(Request.Form("TXdatascad")))
                                    sqlcomm.Parameters.AddWithValue("@MyData5", Request.Form("TXbanca"))
                                    sqlcomm.Parameters.AddWithValue("@MyData6", Request.Form("TXfirma"))
                                Case 8
                                    sqlcomm.CommandText = ("UPDATE DaAv SET DaAv.Data = @MyData1, DaAv.Operazione = " & opeselnew & ", DaAv.Descrizione = @MyData2, DaAv.Dare = @MyData3, DaAv.Avere = @MyData4 WHERE (((DaAv.IDDaAv)=" & IDsel & "));")
                                    sqlcomm.Parameters.AddWithValue("@MyData1", DateForSQL(Request.Form("TXdatadaav")))
                                    sqlcomm.Parameters.AddWithValue("@MyData2", Request.Form("TXdescrizione"))
                                    sqlcomm.Parameters.AddWithValue("@MyData3", Replace(Int(CSng(Request.Form("TXdare")) * 100) / 100, ",", "."))
                                    sqlcomm.Parameters.AddWithValue("@MyData4", Replace(Int(CSng(Request.Form("TXavere")) * 100) / 100, ",", "."))
                            End Select
                            sqlconnection.Open()
                            sqlcomm.ExecuteNonQuery()
                            sqlconnection.Close()
                            sqlconnection.Dispose()
                            ccod = IDsel
                            
                            'txtest.Text = opeselnew
                            
                            'Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("vendite.aspx?IDc=" & IDc & "&retIDord=" & IDord), "&", "~"), "?", "|"))
                        End Using
                    End If
                    Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("vendite.aspx?IDc=" & IDc & "&retIDdaav=" & ccod & "&retopesel=" & opeselnew), "&", "~"), "?", "|"))
                End If
            End If
            If opesel = 11 Then
                queryString = "SELECT Finanziamenti.* FROM Finanziamenti WHERE (((Finanziamenti.IDFinanziamento)=" & IDsel & "));"
                Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                    Dim command As New SqlCommand(queryString, connection)
                    connection.Open()
                    Dim reader As SqlDataReader = command.ExecuteReader()
                    Try
                        While reader.Read()
                            TXdatadaav.Text = reader("Data")
                            TXdatascad.Text = reader("Data")
                            TXimpo.Text = reader("importo")
                            TXdare.Text = 0
                            TXavere.Text = 0
                            TXnumass.Text = ""
                            TXcc.Text = ""
                            TXfirma.Text = ""
                            TXbanca.Text = ""
                            TXdescrizione.Text = ""
                            IDfina = reader("IDFinanziaria")
                        End While
                    Finally
                        reader.Close()
                    End Try
                End Using
            Else
                queryString = "SELECT IDDaAv, IDCliente, Data, Operazione, ISNULL(Descrizione,'') AS Descrizione, ISNULL(Dare, 0) AS Dare, ISNULL(Avere, 0) AS Avere, ISNULL([Data Scadenza], { fn NOW() }) AS [Data Scadenza],  ISNULL([Banca Appoggio],'') AS [Banca Appoggio], ISNULL(Firmatario,'') AS Firmatario, ISNULL(CC,'') AS CC, ISNULL(Numero,'') AS Numero, IDCesDit, IDCesBan, IDProt, Ced, IDAz FROM DaAv WHERE (IDDaAv=" & IDsel & ");"
                Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                    Dim command As New SqlCommand(queryString, connection)
                    connection.Open()
                    Dim reader As SqlDataReader = command.ExecuteReader()
                    Try
                        While reader.Read()
                            TXdatadaav.Text = reader("Data")
                            TXdatascad.Text = reader("Data Scadenza")
                            TXimpo.Text = reader("Avere")
                            TXdare.Text = reader("Dare")
                            TXavere.Text = reader("Avere")
                            TXnumass.Text = reader("Numero")
                            TXcc.Text = reader("CC")
                            TXfirma.Text = reader("Firmatario")
                            TXbanca.Text = reader("Banca Appoggio")
                            TXdescrizione.Text = reader("Descrizione")

                        End While
                    Finally
                        reader.Close()
                    End Try
                    connection.Close()
                End Using
                queryString = "SELECT CodMaga, NumAssistenza, NumOrdine, OrdBanc, Trasferimento, ricarico, PredBanca, PredFina, tipovistafat, tipovistafat2, ivabase FROM Proggressivi WHERE (IDAz = " & IDaz & ")"
                Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                    Dim command As New SqlCommand(queryString, connection)
                    connection.Open()
                    Dim reader As SqlDataReader = command.ExecuteReader()
                    Try
                        While reader.Read()
                            If reader("PredBanca") > 0 Then
                                IDfina = reader("PredBanca")
                            Else
                                IDfina = 1
                            End If
                        End While
                    Finally
                        ' Always call Close when done reading.
                        reader.Close()
                    End Try
                    connection.Close()
                End Using
            End If

        Else
            divtiteditdaav.Attributes.Add("style", "background-color:#990000;color:#ffffff;")
            divtiteditdaav.InnerText = "Inserimento nuovo pagamento"
            
            If IsPostBack Then
                Dim ccod As Long
                Dim opeselnew As Long = Request.Form("TXtipopaga")
                If Not IsDate(Request.Form("TXdatadaav")) Then
                    TXvalidate = False
                    TXdatadaav.Attributes.Add("Style", "border-color: #FF0000")
                ElseIf Not IsNumeric(Request.Form("TXimpo")) Then
                    TXvalidate = False
                    TXimpo.Attributes.Add("Style", "border-color: #FF0000")
                ElseIf Not IsDate(Request.Form("TXdatascad")) And (opeselnew > 2 And opeselnew < 7) Then
                    TXvalidate = False
                    TXdatascad.Attributes.Add("Style", "border-color: #FF0000")
                ElseIf Not IsNumeric(Request.Form("TXdare")) And (opeselnew = 8) Then
                    TXvalidate = False
                    TXdare.Attributes.Add("Style", "border-color: #FF0000")
                ElseIf Not IsNumeric(Request.Form("TXavere")) And (opeselnew = 8) Then
                    TXvalidate = False
                    TXavere.Attributes.Add("Style", "border-color: #FF0000")
                End If
                'txtest.Text = opeselnew
                If opeselnew = 11 Then
                    Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim sqlcomm As New SqlCommand
                        sqlcomm.Connection = sqlconnection
                        sqlcomm.CommandText = ("INSERT INTO Finanziamenti ( IDCliente, Data, Importo, Operazione, IDFinanziaria,IDAz ) VALUES(" & IDc & ", @MyData1, @MyData2, 0, @MyData3," & IDaz & " );")
                        sqlcomm.Parameters.AddWithValue("@MyData1", DateForSQL(Request.Form("TXdatadaav")))
                        sqlcomm.Parameters.AddWithValue("@MyData2", Replace(Int(CSng(Request.Form("TXimpo")) * 100) / 100, ",", "."))
                        sqlcomm.Parameters.AddWithValue("@MyData3", Request.Form("TXFinanziaria"))
                        sqlconnection.Open()
                        sqlcomm.ExecuteNonQuery()
                        sqlconnection.Close()
                        sqlconnection.Dispose()
                        'Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("vendite.aspx?IDc=" & IDc & "&retIDord=" & IDord), "&", "~"), "?", "|"))
                    End Using
                Else
                    Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim sqlcomm As New SqlCommand
                        sqlcomm.Connection = sqlconnection
                        Select Case opeselnew
                            Case 2, 7, 12, 18
                                sqlcomm.CommandText = ("INSERT INTO DaAv ( IDCliente, Data, Operazione, Descrizione, Dare, Avere, IDAz ) VALUES(" & IDc & ", @MyData1, " & opeselnew & ", @MyData2, 0, @MyData3," & IDaz & ")")
                                sqlcomm.Parameters.AddWithValue("@MyData1", DateForSQL(Request.Form("TXdatadaav")))
                                sqlcomm.Parameters.AddWithValue("@MyData2", Request.Form("TXdescrizione"))
                                sqlcomm.Parameters.AddWithValue("@MyData3", Replace(Int(CSng(Request.Form("TXimpo")) * 100) / 100, ",", "."))
                            Case 3, 4
                                sqlcomm.CommandText = ("INSERT INTO DaAv ( IDCliente, Data, Operazione, Descrizione, Dare, Avere, [Data Scadenza], [Banca Appoggio], Firmatario, CC, Numero, IDAz ) VALUES(" & IDc & ", @MyData1, " & opeselnew & ", @MyData2, 0, @MyData3, @MyData4, @MyData5, @MyData6, @MyData7, @MyData8," & IDaz & ")")
                                sqlcomm.Parameters.AddWithValue("@MyData1", DateForSQL(Request.Form("TXdatadaav")))
                                sqlcomm.Parameters.AddWithValue("@MyData2", Request.Form("TXdescrizione"))
                                sqlcomm.Parameters.AddWithValue("@MyData3", Replace(Int(CSng(Request.Form("TXimpo")) * 100) / 100, ",", "."))
                                sqlcomm.Parameters.AddWithValue("@MyData4", DateForSQL(Request.Form("TXdatascad")))
                                sqlcomm.Parameters.AddWithValue("@MyData5", Request.Form("TXbanca"))
                                sqlcomm.Parameters.AddWithValue("@MyData6", Request.Form("TXfirma"))
                                sqlcomm.Parameters.AddWithValue("@MyData7", Request.Form("TXCC"))
                                sqlcomm.Parameters.AddWithValue("@MyData8", Request.Form("TXnumass"))
                            Case 5, 6
                                sqlcomm.CommandText = ("INSERT INTO DaAv ( IDCliente, Data, Operazione, Descrizione, Dare, Avere, [Data Scadenza], [Banca Appoggio], Firmatario, IDAz ) VALUES(" & IDc & ", @MyData1, " & opeselnew & ", @MyData2, 0, @MyData3, @MyData4, @MyData5, @MyData6," & IDaz & ")")
                                sqlcomm.Parameters.AddWithValue("@MyData1", DateForSQL(Request.Form("TXdatadaav")))
                                sqlcomm.Parameters.AddWithValue("@MyData2", Request.Form("TXdescrizione"))
                                sqlcomm.Parameters.AddWithValue("@MyData3", Replace(Int(CSng(Request.Form("TXimpo")) * 100) / 100, ",", "."))
                                sqlcomm.Parameters.AddWithValue("@MyData4", DateForSQL(Request.Form("TXdatascad")))
                                sqlcomm.Parameters.AddWithValue("@MyData5", Request.Form("TXbanca"))
                                sqlcomm.Parameters.AddWithValue("@MyData6", Request.Form("TXfirma"))
                            Case 8
                                sqlcomm.CommandText = ("INSERT INTO DaAv ( IDCliente, Data, Operazione, Descrizione, Dare, Avere, IDAz ) VALUES(" & IDc & ", @MyData1, " & opeselnew & ", @MyData2, @MyData3, @MyData4," & IDaz & " )")
                                sqlcomm.Parameters.AddWithValue("@MyData1", DateForSQL(Request.Form("TXdatadaav")))
                                sqlcomm.Parameters.AddWithValue("@MyData2", Request.Form("TXdescrizione"))
                                sqlcomm.Parameters.AddWithValue("@MyData3", Replace(Int(CSng(Request.Form("TXdare")) * 100) / 100, ",", "."))
                                sqlcomm.Parameters.AddWithValue("@MyData4", Replace(Int(CSng(Request.Form("TXavere")) * 100) / 100, ",", "."))
                        End Select
                        sqlconnection.Open()
                        sqlcomm.ExecuteNonQuery()
                        sqlconnection.Close()
                        sqlconnection.Dispose()
                        'Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("vendite.aspx?IDc=" & IDc & "&retIDord=" & IDord), "&", "~"), "?", "|"))
                    End Using
                    queryString = "SELECT Max(IDDaAv) AS MMax FROM DaAv;"
                    Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                            
                        Dim command As New SqlCommand(queryString, connection)
                        connection.Open()
                        Dim reader As SqlDataReader = command.ExecuteReader()
                        Try
                            While reader.Read()
                                ccod = reader("MMax")
                            End While
                        Finally
                            reader.Close()
                        End Try
                        'Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("vendite.aspx?IDc=" & IDc & "&retIDord=" & ccod), "&", "~"), "?", "|"))
                    End Using
                End If
                Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("vendite.aspx?IDc=" & IDc & "&retIDdaav=" & ccod & "&retopesel=" & opeselnew), "&", "~"), "?", "|"))

            End If
            Dim queryStringB As String = "SELECT CodMaga, NumAssistenza, NumOrdine, OrdBanc, Trasferimento, ricarico, PredBanca, PredFina, tipovistafat, tipovistafat2, ivabase FROM Proggressivi WHERE (IDAz = " & IDaz & ")"
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryStringB, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                Try
                    While reader.Read()
                        If reader("PredBanca") > 0 Then
                            IDfina = reader("PredBanca")
                        Else
                            IDfina = 1
                        End If
                    End While
                Finally
                    ' Always call Close when done reading.
                    reader.Close()
                End Try
                connection.Close()
            End Using
            TXdatadaav.Text = Now.Date
            TXdatascad.Text = Now.Date
            TXimpo.Text = 0
            TXdare.Text = 0
            TXavere.Text = 0
            TXnumass.Text = ""
            TXcc.Text = ""
            TXfirma.Text = ""
            TXbanca.Text = ""
            TXdescrizione.Text = ""
        End If
        queryString = "SELECT IDFinanziaria, Finanziaria FROM Finanziarie WHERE (IDAz = " & IDaz & ")"
        
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            Try
                Dim isel As Integer = 0
                TXFinanziaria.Items.Clear()
                While (reader.Read())
                    
                    
                    TXFinanziaria.Items.Add(New ListItem(reader("Finanziaria"), reader("IDFinanziaria")))
                    If IDfina = reader("IDFinanziaria") Then
                        TXFinanziaria.SelectedIndex = isel
                    End If
                    isel = isel + 1
                                      
                End While
            Finally
                reader.Close()
            End Try
            'While reader.Read()
            'TXFinanziaria.Items.Add(New ListItem(reader(1), reader(0)))
            'End While

            'TXFinanziaria.DataSource = reader
            'TXFinanziaria.DataBind()
            'TXFinanziaria.SelectedIndex = 1
            'connection.Close()
        End Using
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
        $("#<%= TXdatadaav.ClientID %>").datepicker();
        $("#<%= TXdatascad.ClientID %>").datepicker();
        $("#<%= TXimpo.ClientID %>").attr('Onblur', 'TXimpconvalida(this);');
        $("#<%= TXdare.ClientID %>").attr('Onblur', 'TXimpconvalida(this);');
        $("#<%= TXavere.ClientID %>").attr('Onblur', 'TXimpconvalida(this);');

        opesel = getUrlVar("opesel");
        if (opesel == "") {
            opesel = 2;
        };
        FUNtipopaga(opesel);
        $('#selpag' + opesel).css('background-color', '#99FF33');
        $('#selpag' + opesel).prop('selected', true);


    });
    function TXimpconvalida(oj) {
        $(oj).val($(oj).val().replace('.', ','));

    };
    function FUNtipopaga(opetipo) {
        divtop = 74;
        $("#DVimpo").css("display", "none");
        $("#DVdare").css("display", "none");
        $("#DVavere").css("display", "none");
        $("#DVdatascad").css("display", "none");
        $("#DVbanca").css("display", "none");
        $("#DVfirma").css("display", "none");
        $("#DVcc").css("display", "none");
        $("#DVnumass").css("display", "none");
        $("#DVdescrizione").css("display", "none");
        $("#DVFinanziaria").css("display", "none");
        //divtop += 26;
        if (opetipo == 8) {
            $("#DVdare").css("display", "block");
            $("#DVavere").css("display", "block");
            // $("#DVdare").css("top", divtop);
            // $("#DVavere").css("top", divtop);

        } else {
            $("#DVimpo").css("display", "block");
            // $("#DVimpo").css("top", divtop);
        };
        if ((opetipo > 2) && (opetipo < 7)) {
            divtop = 100;
            $("#DVbanca").css("display", "block");
            $("#DVfirma").css("display", "block");
            // $("#DVbanca").css("top", divtop);
            // $("#DVfirma").css("top", divtop);
            if ((opetipo == 3) || (opetipo == 4)) {
                //divtop += 20;
                $("#DVdatascad").css("display", "block");
                $("#DVcc").css("display", "block");
                $("#DVnumass").css("display", "block");
                // $("#DVcc").css("top", divtop)
                // $("#DVnumass").css("top", divtop)
            };
        };
        if (opetipo != 11) {
            $("#DVdescrizione").css("display", "block");
            $("#DVdescrizione").css("top", divtop)
        } else {
            $("#DVFinanziaria").css("display", "block");
            // $("#DVFinanziaria").css("top", divtop)
        };
        divtop += 26;
        $("#DVtipopaga").css("top", divtop);
        if ((opetipo == 12) || (opetipo == 5)) {
            $("#DVdatascad").css("display", "block");
        };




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
<body bgcolor="#ffffff">
    <form id="form1" method="POST" runat="server">
    
        
    <div style="position:absolute; background-color: #FFFFFF; width: 469px; height: 175px;">
        <div class="divgrigio" runat="server" id="divtiteditdaav" style="top:0px; left:0px; width:469px; height:20px;" ></div>
        <div class="DVTXimpu" id="DVdatadaav" style="top:22px; left:5px; width:180px;" >Data pag.&nbsp;<div class="DVTXimpusub" style="left:90px;"><asp:TextBox ID="TXdatadaav" runat="server" Text="" Columns="8" MaxLength="8"></asp:TextBox></div></div>
        <div class="DVTXimpu" id="DVdatascad" style="top:22px; left:190px; width:180px;" >Data Scad.&nbsp;<div class="DVTXimpusub" style="left:90px;"><asp:TextBox ID="TXdatascad" runat="server" Text="" Columns="8" MaxLength="8"></asp:TextBox></div></div>
        <div class="DVTXimpu" id="DVimpo" style="top:48px; left:5px; width:180px;" >Importo&nbsp;<div class="DVTXimpusub" style="left:80px;"><asp:TextBox ID="TXimpo" runat="server" Text="0" Columns="10" MaxLength="12" style="text-align:right"></asp:TextBox></div></div>
        <div class="DVTXimpu" id="DVdare" style="top:48px; left:5px; width:180px;" >Dare&nbsp;<div class="DVTXimpusub" style="left:80px;"><asp:TextBox ID="TXdare" runat="server" Text="0" Columns="10" MaxLength="12" style="text-align:right"></asp:TextBox></div></div>
        <div class="DVTXimpu" id="DVavere" style="top:48px; left:190px; width:180px;" >Avere&nbsp;<div class="DVTXimpusub" style="left:80px;"><asp:TextBox ID="TXavere" runat="server" Text="0" Columns="10" MaxLength="12" style="text-align:right"></asp:TextBox></div></div>
        <div class="DVTXimpu" id="DVnumass" style="top:48px; left:190px; width:142px;" >Num.Ass.&nbsp;<div class="DVTXimpusub" style="left:60px;"><asp:TextBox ID="TXnumass" runat="server" Text="" Columns="7" MaxLength="10" style="text-align:left;"></asp:TextBox></div></div>
        <div class="DVTXimpu" id="DVcc" style="top:48px; left:340px; width:122px;" >C/C&nbsp;<div class="DVTXimpusub" style="left:40px;"><asp:TextBox ID="TXcc" runat="server" Text="" Columns="7" MaxLength="10" style="text-align:left;"></asp:TextBox></div></div>
        <div class="DVTXimpu" id="DVFinanziaria" style="top:74px; left:5px; width:455px;" >Finaziaria&nbsp;<div class="DVTXimpusub" style="left:80px;">
        <asp:DropDownList ID="TXFinanziaria" runat="server" DataTextField="finanziaria" DataValueField="IDFinanziaria">
        </asp:DropDownList>
        </div></div>
        <div class="DVTXimpu" id="DVbanca" style="top:74px; left:5px; width:225px;" >Banca&nbsp;<div class="DVTXimpusub" style="left:80px;"><asp:TextBox ID="TXbanca" runat="server" Text="" Columns="17" MaxLength="30" style="text-align:left;"></asp:TextBox></div></div>
        <div class="DVTXimpu" id="DVfirma" style="top:74px; left:235px; width:226px;" >Firmatario&nbsp;<div class="DVTXimpusub" style="left:80px;"><asp:TextBox ID="TXfirma" runat="server" Text="" Columns="17" MaxLength="30" style="text-align:left;"></asp:TextBox></div></div>
        <div class="DVTXimpu" id="DVdescrizione" style="top:100px; left:5px; width:455px;" >Descriz.&nbsp;<div class="DVTXimpusub" style="left:80px;"><asp:TextBox ID="TXdescrizione" runat="server" Text="" Columns="55" MaxLength="50"></asp:TextBox></div></div>
        <div class="DVTXimpu" id="DVtipopaga" style="top:126px; left:5px; width:455px;" >Tipo Pagamento.&nbsp;<div class="DVTXimpusub" style="left:100px;">
            <select id="TXtipopaga" name="TXtipopaga" onchange="FUNtipopaga(this.value)">
                <option id="selpag2" value="2">Contanti</option>
                <option id="selpag3" value="3">Assegni</option>
                <option id="selpag4" value="4">Effetti</option>
                <option id="selpag7" value="7">Pos/C.Cred.</option>
                <option id="selpag18" value="18">Bonifico</option>
                <option id="selpag12" value="12">Ri.Ba.</option>
                <option id="selpag11" value="11">Finanziamenti</option>
                <option id="selpag5" value="5">Pagherò</option>
                <option id="selpag8" value="8">Dare/Avere</option>
            </select><asp:label id="txtest" runat="server" text="Label"></asp:label></div></div>
        <div style="position:absolute;top:22px; left:380px;" ><asp:Button ID="BTSalvaordine" runat="server" CausesValidation="False" CommandName="submit()" Text="Salva" Visible="True" /></div>
        
    </div>
    <div style="position:absolute; background-color: #FFFFFF; top: 176px; width: 469px; height: 180px;">
    <iframe name="FRvendiPrNo" id="FRvendiPrNo" src="venditeFRdaavPrNo.aspx?IDc=<%= request.querystring("IDc") %>&IDsel=<%= request.querystring("IDSel") %>" style="width: 100%; height: 100%;"></iframe>
    </div>
    </form>
</body>

</html>
