<%@ Import Namespace="System.Data.Common" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SQLClient" %>
<%@ Page Language="VB" Debug="true" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<script runat="server">
    Sub Page_Load(ByVal Sender As Object, ByVal E As EventArgs)
        Dim IDD As Integer = CLng("0" & Request.QueryString("IDD"))
        Dim IDFat As Integer = CLng("0" & Request.QueryString("IDFat"))
        Dim act As String = Request.QueryString("act")
        Dim opesel As Integer = CInt("0" & Request.QueryString("opesel"))

        If ("" & Session("IDAz")) = "" Then
            Response.Redirect("redirect.aspx?target=top&link=menusag.aspx")
        End If
        Dim IDAz As Long = Session("IDAz")
        Dim queryString As String
        
        
        If opesel = 0 Then
            '***************** Fatture
            queryString = "SELECT IdFatGenere, Genere FROM FatGenere WHERE (IDAz = " & IDAz & ")"
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                CBGenere.DataSource = reader
                CBGenere.DataBind()
            End Using
            If IDFat > 0 Then
                divtiteditfat.Attributes.Add("style", "background-color:#008000;color:#ffffff;")
                divtiteditfat.InnerText = "Modifica Fattura ID:" & IDFat
                If IsPostBack Then
                    Dim TXvalidate As Boolean = True
                    Dim xTXbila = Trim(Request.Form("TXperiodoanno") & Request.Form("CBperiodo"))
                    If Not IsDate(Request.Form("TXdatafat")) Then
                        TXvalidate = False
                        TXdatafat.Attributes.Add("Style", "border-color: #FF0000")
                    ElseIf Not IsNumeric(Request.Form("TXimponoiv")) Then
                        TXvalidate = False
                        TXimponoiv.Attributes.Add("Style", "border-color: #FF0000")
                    ElseIf Not IsNumeric(Request.Form("TXimpofat")) Then
                        TXvalidate = False
                        TXimpofat.Attributes.Add("Style", "border-color: #FF0000")
                    ElseIf Not (Len(xTXbila) = 6 Or xTXbila = "") Then
                        TXvalidate = False
                        TXperiodoanno.Attributes.Add("Style", "border-color: #FF0000")
                        CBperiodo.Attributes.Add("Style", "border-color: #FF0000")
                    End If
                    If TXvalidate Then
                        Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                            Dim sqlcomm As New SqlCommand
                            sqlcomm.Connection = sqlconnection
                            sqlcomm.CommandText = ("UPDATE Fatture SET Fatture.NumeroFat = @MyData1, Fatture.impnoiv = @MyData2, Fatture.Importo = @MyData3, Fatture.Data = @MyData4, Fatture.Descrizione = @MyData5, Fatture.Genere = @MyData6, Fatture.bila = @MyData7 WHERE ((Fatture.IDMastro)=" & IDFat & ");")
                            sqlcomm.Parameters.AddWithValue("@MyData1", Trim(Replace(Request.Form("TXnumfat"), "'", "''")).ToString)
                            sqlcomm.Parameters.AddWithValue("@MyData2", Replace(Int(CSng(Request.Form("TXimponoiv")) * 100) / 100, ",", "."))
                            sqlcomm.Parameters.AddWithValue("@MyData3", Replace(Int(CSng(Request.Form("TXimpofat")) * 100) / 100, ",", "."))
                            sqlcomm.Parameters.AddWithValue("@MyData4", DateForSQL(Request.Form("TXdatafat")))
                            sqlcomm.Parameters.AddWithValue("@MyData5", Trim(Replace(Request.Form("TXdescrizione"), "'", "''")).ToString)
                            sqlcomm.Parameters.AddWithValue("@MyData6", CInt(Request.Form("CBGenere")))
                            sqlcomm.Parameters.AddWithValue("@MyData7", xTXbila)
                            sqlconnection.Open()
                            sqlcomm.ExecuteNonQuery()
                            sqlconnection.Close()
                            sqlconnection.Dispose()
                            Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("forni.aspx?IDD=" & IDD & "&retIDfat=" & IDFat & "&retope=0"), "&", "~"), "?", "|"))
                        End Using
                    
                    End If
                End If
                queryString = "SELECT Fatture.IDMastro, Fatture.NumeroFat, Fatture.Impnoiv, Fatture.Importo, Fatture.Data, Fatture.Descrizione, Fatture.Genere, Fatture.bila FROM Fatture WHERE (((Fatture.IDDitta)=" & IDD & ") and ((Fatture.IDMastro)=" & IDFat & "));"
                Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                    Dim command As New SqlCommand(queryString, connection)
                    connection.Open()
                    Dim reader As SqlDataReader = command.ExecuteReader()
                    Try
                        While reader.Read()
                            Dim vdatafat As Date = reader("Data")
                            Dim vimpofat As Single = reader("Importo")
                            Dim vimpnoiv As Single = reader("Impnoiv")
                            Dim vNumero As String = reader("NumeroFat")
                            Dim vDescrizione As String = Trim(reader("Descrizione"))
                            Dim vCBGenere As Integer = reader("Genere")
                            Dim vbila As String = "" & reader("bila")
                            TXdatafat.Text = vdatafat
                            TXnumfat.Text = vNumero
                            TXimponoiv.Text = vimpnoiv
                            TXimpofat.Text = vimpofat
                            TXdescrizione.Text = vDescrizione
                            CBGenere.SelectedValue = vCBGenere
                            If Trim(vbila) <> "" Then
                                CBperiodo.SelectedValue = Right(Trim(vbila), 2)
                                TXperiodoanno.Text = Left(Trim(vbila), 4)
                            Else
                                CBperiodo.SelectedValue = ""
                                TXperiodoanno.Text = ""
                            End If
                        End While
                    Finally
                        reader.Close()
                    End Try
                End Using
            End If
            If act = "newfat" Then
                divtiteditfat.Attributes.Add("style", "background-color:#990000;color:#ffffff;")
                divtiteditfat.InnerText = "Inserimento Nuova Fattura "
                If IsPostBack Then
                    Dim TXvalidate As Boolean = True
                    Dim xTXbila = Trim(Request.Form("TXperiodoanno") & Request.Form("CBperiodo"))
                    If Not IsDate(Request.Form("TXdatafat")) Then
                        TXvalidate = False
                        TXdatafat.Attributes.Add("Style", "border-color: #FF0000")
                    ElseIf Not IsNumeric(Request.Form("TXimponoiv")) Then
                        TXvalidate = False
                        TXimponoiv.Attributes.Add("Style", "border-color: #FF0000")
                    ElseIf Not IsNumeric(Request.Form("TXimpofat")) Then
                        TXvalidate = False
                        TXimpofat.Attributes.Add("Style", "border-color: #FF0000")
                    ElseIf Not (Len(xTXbila) = 6 Or xTXbila = "") Then
                        TXvalidate = False
                        TXperiodoanno.Attributes.Add("Style", "border-color: #FF0000")
                        CBperiodo.Attributes.Add("Style", "border-color: #FF0000")
                    End If
                    If TXvalidate Then
                        Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                            Dim sqlcomm As New SqlCommand
                            sqlcomm.Connection = sqlconnection
                            sqlcomm.CommandText = ("INSERT INTO Fatture ( IDDitta, Data, NumeroFat, impnoiv, Importo, Descrizione, Genere, bila, IDAz ) VALUES(@MyData1, @MyData2, @MyData3, @MyData4, @MyData5, @MyData6, @MyData7, @MyData8," & IDAz & ");")
                            sqlcomm.Parameters.AddWithValue("@MyData1", IDD)
                            sqlcomm.Parameters.AddWithValue("@MyData2", DateForSQL(Request.Form("TXdatafat")))
                            sqlcomm.Parameters.AddWithValue("@MyData3", Trim(Replace(Request.Form("TXnumfat"), "'", "''")).ToString)
                            sqlcomm.Parameters.AddWithValue("@MyData4", Replace(Int(CSng(Request.Form("TXimponoiv")) * 100) / 100, ",", "."))
                            sqlcomm.Parameters.AddWithValue("@MyData5", Replace(Int(CSng(Request.Form("TXimpofat")) * 100) / 100, ",", "."))
                            sqlcomm.Parameters.AddWithValue("@MyData6", Trim(Replace(Request.Form("TXdescrizione"), "'", "''")).ToString)
                            sqlcomm.Parameters.AddWithValue("@MyData7", CInt(Request.Form("CBGenere")))
                            sqlcomm.Parameters.AddWithValue("@MyData8", xTXbila)
                            sqlconnection.Open()
                            sqlcomm.ExecuteNonQuery()
                            sqlconnection.Close()
                            sqlconnection.Dispose()
                            'Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("forni.aspx?IDD=" & IDD & "&retIDfat=" & IDFat), "&", "~"), "?", "|"))
                        End Using
                        Dim Mmax As Long
                        queryString = "SELECT MAX(IDMastro) AS Mmax FROM Fatture"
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
                        Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("forni.aspx?IDD=" & IDD & "&retIDfat=" & Mmax & "&retope=0"), "&", "~"), "?", "|"))
                    End If
                End If
                TXdatafat.Text = Now.Date
                TXnumfat.Text = ""
                TXimponoiv.Text = 0
                TXimpofat.Text = 0
                TXdescrizione.Text = ""
                CBperiodo.SelectedValue = ""
                TXperiodoanno.Text = ""
                queryString = "SELECT Tipo FROM Ditte WHERE (IDDitta = " & IDD & ")"
                Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                    Dim command As New SqlCommand(queryString, connection)
                    connection.Open()
                    Dim reader As SqlDataReader = command.ExecuteReader()
                    Try
                        While reader.Read()
                            Dim vCBGenere As Integer = CInt("0" & reader("Tipo"))
                            CBGenere.SelectedValue = vCBGenere
                        End While
                    Finally
                        reader.Close()
                    End Try
                End Using
            End If
        Else
            '***************** Pagamenti
            Dim PredBanca As Long
            queryString = "SELECT { fn IFNULL(PredBanca, 0) } AS PredBanca FROM Proggressivi WHERE (IDAz = " & IDAz & ")"
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                Try
                    While reader.Read()
                        PredBanca = CLng(reader("PredBanca"))
                    End While
                Finally
                    reader.Close()
                End Try
            End Using
            queryString = "SELECT Banca.IDBanca, Banca.Banca FROM Banca WHERE (IDAz=" & IDAz & ")"
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                DLbancaPag.DataSource = reader
                DLbancaPag.DataBind()
            End Using
            DLbancaPag.SelectedValue = PredBanca
            Dim vOperazione As Integer
            If IDFat > 0 Then
                divtiteditpag.Attributes.Add("style", "background-color:#008000;color:#ffffff;")
                divtiteditpag.InnerText = "Modifica Pagamento ID:" & IDFat
                If IsPostBack Then
                    vOperazione = CInt(Request.Form("vOperazione"))
                    Dim TXvalidate As Boolean = True
                    If Not IsDate(Request.Form("TXDataemPag")) Then
                        TXvalidate = False
                        TXDataemPag.Attributes.Add("Style", "border-color: #FF0000")
                    ElseIf Not IsDate(Request.Form("TXDataPag")) Then
                        TXvalidate = False
                        TXDataPag.Attributes.Add("Style", "border-color: #FF0000")
                    ElseIf Not IsNumeric(Request.Form("TXimportoPag")) Then
                        TXvalidate = False
                        TXimportoPag.Attributes.Add("Style", "border-color: #FF0000")
                    ElseIf Not IsNumeric(Request.Form("TXdarePag")) Then
                        TXvalidate = False
                        TXdarePag.Attributes.Add("Style", "border-color: #FF0000")
                    ElseIf Not IsNumeric(Request.Form("TXaverePag")) Then
                        TXvalidate = False
                        TXaverePag.Attributes.Add("Style", "border-color: #FF0000")
                    ElseIf CInt("0" & Request.Form("DLbancaPag")) = 0 And vOperazione < 4 Then
                        TXvalidate = False
                        DLbancaPag.Attributes.Add("Style", "border-color: #FF0000")
                    End If
                    If TXvalidate Then
                        If vOperazione < 4 Then
                            If opesel > 3 Then
                                Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                                    Dim sqlcomm As New SqlCommand
                                    sqlcomm.Connection = sqlconnection
                                    sqlcomm.CommandText = ("DELETE FROM Mastro WHERE (((Mastro.IDMastro)=" & IDFat & "));")
                                    sqlconnection.Open()
                                    sqlcomm.ExecuteNonQuery()
                                    sqlconnection.Close()
                                    sqlconnection.Dispose()
                                End Using
                                Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                                    Dim sqlcomm As New SqlCommand
                                    sqlcomm.Connection = sqlconnection
                                    sqlcomm.CommandText = ("INSERT INTO Banca2 ( IDBanca, DataEmissione, Data, Importo, Numero, Descrizione, Operazione, IDDitta, IDAz ) VALUES (@MyData1, @MyData2, @MyData3, @MyData4, @MyData5, @MyData6, @MyData7, @MyData8," & IDAz & ");")
                                    sqlcomm.Parameters.AddWithValue("@MyData1", CInt(Request.Form("DLbancaPag")))
                                    sqlcomm.Parameters.AddWithValue("@MyData2", DateForSQL(Request.Form("TXDataemPag")))
                                    sqlcomm.Parameters.AddWithValue("@MyData3", DateForSQL(Request.Form("TXDataPag")))
                                    sqlcomm.Parameters.AddWithValue("@MyData4", Replace(Int(CSng(Request.Form("TXimportoPag")) * 100) / 100, ",", "."))
                                    sqlcomm.Parameters.AddWithValue("@MyData5", Trim(Replace(Request.Form("TXNumPag"), "'", "''")).ToString)
                                    sqlcomm.Parameters.AddWithValue("@MyData6", Trim(Replace(Request.Form("TXdescriPag"), "'", "''")).ToString)
                                    sqlcomm.Parameters.AddWithValue("@MyData7", vOperazione)
                                    sqlcomm.Parameters.AddWithValue("@MyData8", IDD)
                                    sqlconnection.Open()
                                    sqlcomm.ExecuteNonQuery()
                                    sqlconnection.Close()
                                    sqlconnection.Dispose()
                                End Using
                                Dim Mmax As Long
                                queryString = "SELECT MAX(IDBanca2) AS Mmax FROM Banca2"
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
                                Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("forni.aspx?IDD=" & IDD & "&retIDfat=" & Mmax & "&retope=" & vOperazione), "&", "~"), "?", "|"))
                            Else
                                Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                                    Dim sqlcomm As New SqlCommand
                                    sqlcomm.Connection = sqlconnection
                                    sqlcomm.CommandText = ("UPDATE Banca2 SET Banca2.IDBanca = @MyData1, Banca2.Data = @MyData3, Banca2.DataEmissione = @MyData2, Banca2.Descrizione = @MyData4, Banca2.Importo = @MyData5, Banca2.Operazione = @MyData6, Banca2.Numero = @MyData7, Banca2.IDDitta = @MyData8 WHERE (((Banca2.IDBanca2)=" & IDFat & "));")
                                    sqlcomm.Parameters.AddWithValue("@MyData1", CInt(Request.Form("DLbancaPag")))
                                    sqlcomm.Parameters.AddWithValue("@MyData2", DateForSQL(Request.Form("TXDataemPag")))
                                    sqlcomm.Parameters.AddWithValue("@MyData3", DateForSQL(Request.Form("TXDataPag")))
                                    sqlcomm.Parameters.AddWithValue("@MyData4", Trim(Replace(Request.Form("TXdescriPag"), "'", "''")).ToString)
                                    sqlcomm.Parameters.AddWithValue("@MyData5", Replace(Int(CSng(Request.Form("TXimportoPag")) * 100) / 100, ",", "."))
                                    sqlcomm.Parameters.AddWithValue("@MyData6", vOperazione)
                                    sqlcomm.Parameters.AddWithValue("@MyData7", Trim(Replace(Request.Form("TXNumPag"), "'", "''")).ToString)
                                    sqlcomm.Parameters.AddWithValue("@MyData8", IDD)
                                    sqlconnection.Open()
                                    sqlcomm.ExecuteNonQuery()
                                    sqlconnection.Close()
                                    sqlconnection.Dispose()
                                End Using
                                Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("forni.aspx?IDD=" & IDD & "&retIDfat=" & IDFat & "&retope=" & vOperazione), "&", "~"), "?", "|"))
                            End If
                        Else
                            If opesel < 4 Then
                                Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                                    Dim sqlcomm As New SqlCommand
                                    sqlcomm.Connection = sqlconnection
                                    sqlcomm.CommandText = ("DELETE FROM Banca2 WHERE (((Banca2.IDBanca2)=" & IDFat & "));")
                                    sqlconnection.Open()
                                    sqlcomm.ExecuteNonQuery()
                                    sqlconnection.Close()
                                    sqlconnection.Dispose()
                                End Using
                                Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                                    Dim sqlcomm As New SqlCommand
                                    sqlcomm.Connection = sqlconnection
                                    sqlcomm.CommandText = ("INSERT INTO Mastro ( Data, Dare, Avere, Descrizione, Operazione, IDDitta, IDAz ) VALUES (@MyData1, @MyData2, @MyData3, @MyData4, @MyData5, @MyData6," & IDAz & ");")
                                    sqlcomm.Parameters.AddWithValue("@MyData1", DateForSQL(Request.Form("TXDataemPag")))
                                    sqlcomm.Parameters.AddWithValue("@MyData2", Replace(Int(CSng(Request.Form("TXdarePag")) * 100) / 100, ",", "."))
                                    If vOperazione = 7 Then
                                        sqlcomm.Parameters.AddWithValue("@MyData3", Replace(Int(CSng(Request.Form("TXimportoPag")) * 100) / 100, ",", "."))
                                    Else
                                        sqlcomm.Parameters.AddWithValue("@MyData3", Replace(Int(CSng(Request.Form("TXaverePag")) * 100) / 100, ",", "."))
                                    End If
                                    sqlcomm.Parameters.AddWithValue("@MyData4", Trim(Replace(Request.Form("TXdescriPag"), "'", "''")).ToString)
                                    sqlcomm.Parameters.AddWithValue("@MyData5", vOperazione)
                                    sqlcomm.Parameters.AddWithValue("@MyData6", IDD)
                                    sqlconnection.Open()
                                    sqlcomm.ExecuteNonQuery()
                                    sqlconnection.Close()
                                    sqlconnection.Dispose()
                                End Using
                                Dim Mmax As Long
                                queryString = "SELECT MAX(IDMastro) AS Mmax FROM Mastro"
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
                                Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("forni.aspx?IDD=" & IDD & "&retIDfat=" & Mmax & "&retope=" & vOperazione), "&", "~"), "?", "|"))
                            Else
                                Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                                    Dim sqlcomm As New SqlCommand
                                    sqlcomm.Connection = sqlconnection
                                    sqlcomm.CommandText = ("UPDATE Mastro SET Mastro.Data = @MyData1, Mastro.Descrizione = @MyData2, Mastro.Dare = @MyData3, Mastro.Avere = @MyData4, Mastro.Operazione = @MyData5, Mastro.IDDitta = @MyData6 WHERE (((Mastro.IDMastro)=" & IDFat & "));")
                                    sqlcomm.Parameters.AddWithValue("@MyData1", DateForSQL(Request.Form("TXDataemPag")))
                                    sqlcomm.Parameters.AddWithValue("@MyData2", Trim(Replace(Request.Form("TXdescriPag"), "'", "''")).ToString)
                                    sqlcomm.Parameters.AddWithValue("@MyData3", Replace(Int(CSng(Request.Form("TXdarePag")) * 100) / 100, ",", "."))
                                    If vOperazione = 7 Then
                                        sqlcomm.Parameters.AddWithValue("@MyData4", Replace(Int(CSng(Request.Form("TXimportoPag")) * 100) / 100, ",", "."))
                                    Else
                                        sqlcomm.Parameters.AddWithValue("@MyData4", Replace(Int(CSng(Request.Form("TXaverePag")) * 100) / 100, ",", "."))
                                    End If
                                    sqlcomm.Parameters.AddWithValue("@MyData5", vOperazione)
                                    sqlcomm.Parameters.AddWithValue("@MyData6", IDD)
                                    sqlconnection.Open()
                                    sqlcomm.ExecuteNonQuery()
                                    sqlconnection.Close()
                                    sqlconnection.Dispose()
                                End Using
                                Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("forni.aspx?IDD=" & IDD & "&retIDfat=" & IDFat & "&retope=" & vOperazione), "&", "~"), "?", "|"))
                            End If
                        End If
                    End If
                End If
                If opesel < 4 Then
                    queryString = "SELECT Banca2.IDBanca, Banca2.Data, Banca2.Descrizione, Banca2.Operazione, Banca2.DataEmissione, Banca2.Importo, Banca2.Numero, Banca2.Estratto, Banca2.Mark, Banca2.OrdBan FROM Banca2 WHERE (((Banca2.IDBanca2)=" & IDFat & "));"
                    Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim command As New SqlCommand(queryString, connection)
                        connection.Open()
                        Dim reader As SqlDataReader = command.ExecuteReader()
                        Try
                            While reader.Read()
                                Dim vdataempag As Date = reader("DataEmissione")
                                Dim vdatapag As Date = reader("Data")
                                Dim vNumPag As String = reader("Numero")
                                Dim vimportoPag As Single = CSng(reader("Importo"))
                                Dim vDescrizione As String = Trim(reader("Descrizione"))
                                Dim vIDBanca As Long = CLng("0" & reader("IDBanca"))
                                TXDataemPag.Text = vdataempag
                                TXDataPag.Text = vdatapag
                                TXNumPag.Text = vNumPag
                                TXimportoPag.Text = vimportoPag
                                TXdarePag.Text = 0
                                TXaverePag.Text = vimportoPag
                                TXdescriPag.Text = vDescrizione
                                DLbancaPag.SelectedValue = vIDBanca

                            End While
                        Finally
                            reader.Close()
                        End Try
                    End Using
                Else
                    queryString = "SELECT Mastro.Operazione, Mastro.Data, Mastro.Descrizione, Mastro.Dare, Mastro.Avere, Mastro.IDDitta FROM Mastro WHERE (((Mastro.IDMastro)=" & IDFat & "));"
                    Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim command As New SqlCommand(queryString, connection)
                        connection.Open()
                        Dim reader As SqlDataReader = command.ExecuteReader()
                        Try
                            While reader.Read()
                                Dim vdataempag As Date = reader("Data")
                                Dim vdatapag As Date = reader("Data")
                                Dim vNumPag As String = ""
                                Dim vavere As Single = CSng(reader("Avere"))
                                Dim vdare As Single = CSng(reader("Dare"))
                                Dim vDescrizione As String = Trim(reader("Descrizione"))
                             
                                TXDataemPag.Text = vdataempag
                                TXDataPag.Text = vdatapag
                                TXNumPag.Text = vNumPag
                                TXimportoPag.Text = vavere
                                TXdarePag.Text = vdare
                                TXaverePag.Text = vavere
                                TXdescriPag.Text = vDescrizione
                                DLbancaPag.SelectedValue = 0

                            End While
                        Finally
                            reader.Close()
                        End Try
                    End Using
                End If

            
            
            
            End If
            If act = "newdaav" Then
                divtiteditpag.Attributes.Add("style", "background-color:#990000;color:#ffffff;")
                divtiteditpag.InnerText = "Inserimento Nuovo Pagamento "
                If IsPostBack Then
                    vOperazione = CInt(Request.Form("vOperazione"))
                    Dim TXvalidate As Boolean = True
                    If Not IsDate(Request.Form("TXDataemPag")) Then
                        TXvalidate = False
                        TXDataemPag.Attributes.Add("Style", "border-color: #FF0000")
                    ElseIf Not IsDate(Request.Form("TXDataPag")) Then
                        TXvalidate = False
                        TXDataPag.Attributes.Add("Style", "border-color: #FF0000")
                    ElseIf Not IsNumeric(Request.Form("TXimportoPag")) Then
                        TXvalidate = False
                        TXimportoPag.Attributes.Add("Style", "border-color: #FF0000")
                    ElseIf Not IsNumeric(Request.Form("TXdarePag")) Then
                        TXvalidate = False
                        TXdarePag.Attributes.Add("Style", "border-color: #FF0000")
                    ElseIf Not IsNumeric(Request.Form("TXaverePag")) Then
                        TXvalidate = False
                        TXaverePag.Attributes.Add("Style", "border-color: #FF0000")
                    ElseIf CInt("0" & Request.Form("DLbancaPag")) = 0 And vOperazione < 4 Then
                        TXvalidate = False
                        DLbancaPag.Attributes.Add("Style", "border-color: #FF0000")
                    End If
                    If TXvalidate Then
                        If vOperazione < 4 Then
                            Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                                Dim sqlcomm As New SqlCommand
                                sqlcomm.Connection = sqlconnection
                                sqlcomm.CommandText = ("INSERT INTO Banca2 ( IDBanca, Data, DataEmissione, Importo, Numero, Descrizione, Operazione, IDDitta, IDAz ) VALUES (@MyData1, @MyData2, @MyData3, @MyData4, @MyData5, @MyData6, @MyData7, @MyData8," & IDAz & ");")
                                sqlcomm.Parameters.AddWithValue("@MyData1", CInt(Request.Form("DLbancaPag")))
                                sqlcomm.Parameters.AddWithValue("@MyData2", DateForSQL(Request.Form("TXDataemPag")))
                                sqlcomm.Parameters.AddWithValue("@MyData3", DateForSQL(Request.Form("TXDataPag")))
                                sqlcomm.Parameters.AddWithValue("@MyData4", Replace(Int(CSng(Request.Form("TXimportoPag")) * 100) / 100, ",", "."))
                                sqlcomm.Parameters.AddWithValue("@MyData5", Trim(Replace(Request.Form("TXNumPag"), "'", "''")).ToString)
                                sqlcomm.Parameters.AddWithValue("@MyData6", Trim(Replace(Request.Form("TXdescriPag"), "'", "''")).ToString)
                                sqlcomm.Parameters.AddWithValue("@MyData7", vOperazione)
                                sqlcomm.Parameters.AddWithValue("@MyData8", IDD)
                                sqlconnection.Open()
                                sqlcomm.ExecuteNonQuery()
                                sqlconnection.Close()
                                sqlconnection.Dispose()
                            End Using
                            Dim Mmax As Long
                            queryString = "SELECT MAX(IDBanca2) AS Mmax FROM Banca2"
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
                            Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("forni.aspx?IDD=" & IDD & "&retIDfat=" & Mmax & "&retope=" & vOperazione), "&", "~"), "?", "|"))
                        Else
                            Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                                Dim sqlcomm As New SqlCommand
                                sqlcomm.Connection = sqlconnection
                                sqlcomm.CommandText = ("INSERT INTO Mastro ( Data, Dare, Avere, Descrizione, Operazione, IDDitta, IDAz ) VALUES (@MyData1, @MyData2, @MyData3, @MyData4, @MyData5, @MyData6," & IDAz & ");")
                                sqlcomm.Parameters.AddWithValue("@MyData1", DateForSQL(Request.Form("TXDataemPag")))
                                sqlcomm.Parameters.AddWithValue("@MyData2", Replace(Int(CSng(Request.Form("TXdarePag")) * 100) / 100, ",", "."))
                                If vOperazione = 7 Then
                                    sqlcomm.Parameters.AddWithValue("@MyData3", Replace(Int(CSng(Request.Form("TXimportoPag")) * 100) / 100, ",", "."))
                                Else
                                    sqlcomm.Parameters.AddWithValue("@MyData3", Replace(Int(CSng(Request.Form("TXaverePag")) * 100) / 100, ",", "."))
                                End If
                                sqlcomm.Parameters.AddWithValue("@MyData4", Trim(Replace(Request.Form("TXdescriPag"), "'", "''")).ToString)
                                sqlcomm.Parameters.AddWithValue("@MyData5", vOperazione)
                                sqlcomm.Parameters.AddWithValue("@MyData6", IDD)
                                sqlconnection.Open()
                                sqlcomm.ExecuteNonQuery()
                                sqlconnection.Close()
                                sqlconnection.Dispose()
                            End Using
                            Dim Mmax As Long
                            queryString = "SELECT MAX(IDMastro) AS Mmax FROM Mastro"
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
                            Response.Redirect("redirect.aspx?target=top&link=" & Replace(Replace(("forni.aspx?IDD=" & IDD & "&retIDfat=" & Mmax & "&retope=" & vOperazione), "&", "~"), "?", "|"))
                        End If
                    End If
                End If
                TXDataemPag.Text = Now.Date
                TXDataPag.Text = Now.Date
                TXNumPag.Text = ""
                TXimportoPag.Text = 0
                TXdarePag.Text = 0
                TXaverePag.Text = 0
                TXdescriPag.Text = ""
                'DLbancaPag.SelectedValue = 0
            End If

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
    IDmagaAdd = 0;
    totcosto = 0;
    memdivope = ""
    ydtfat=""
    $(function () {
        var opesel = getUrlVar("opesel");
        if (opesel == "0") {
            $("#<%= TXdatafat.ClientID %>").datepicker();
            $("#<%= TXimponoiv.ClientID %>").attr('Onblur', 'TXimpconvalida(this); calciva2(<%=Session("ivabase") %>,1)');
            $("#<%= TXimponoiv.ClientID %>").attr('onDblClick', 'TXimpconvalida(this); calciva3(<%=Session("ivabase") %>,1)');
            $("#<%= TXimpofat.ClientID %>").attr('Onblur', 'TXimpconvalida(this); calciva2(<%=Session("ivabase") %>,2)');
            $("#<%= TXimpofat.ClientID %>").attr('onDblClick', 'TXimpconvalida(this); calciva3(<%=Session("ivabase") %>,2)');

            ydtfat =  '<%= TXdatafat.text%>'.substring(10,6);
        } else {
            //alert(opesel);
            $("#<%= TXDataemPag.ClientID %>").datepicker();
            $("#<%= TXDataPag.ClientID %>").datepicker();
            $("#<%= TXDataemPag.ClientID %>").attr('Onchange', 'TXdatacopy($(this).val());');
            $("#<%= TXimportoPag.ClientID %>").attr('Onblur', 'TXimpconvalida(this);');
            $("#<%= TXdarePag.ClientID %>").attr('Onblur', 'TXimpconvalida(this);');
            $("#<%= TXaverePag.ClientID %>").attr('Onblur', 'TXimpconvalida(this);');

        };
        

    });
    function TXdatacopy(copp) {
        $("#TXDataPag").val(copp); 
     };
    function TXimpconvalida(oj) {
        $(oj).val($(oj).val().replace('.', ','));

    };
    function calciva2(ivabase, ope) {
        //alert($('#TXimpordine').val().replace(',', '.'));
        if (ope == 1) {

            if (parseInt($('#TXimpofat').val().replace(',', '.')) == 0) {
                var impo = '' + Math.round($('#TXimponoiv').val().replace(',', '.') * ((ivabase / 100) + 1) * 100) / 100
                $('#TXimpofat').val(impo.replace('.', ','));
            } else {
                if (Math.round($('#TXimpofat').val().replace(',', '.') * 100) / 100 != Math.round($('#TXimponoiv').val().replace(',', '.') * ((ivabase / 100) + 1) * 100) / 100) {
                    $('#TXimpofat').css('background', '#FF3300');
                    $('#TXimpofat').css('cursor', 'pointer');
                }
            };
        } else {
            if (parseInt($('#TXimponoiv').val().replace(',', '.')) == 0) {
                var impo = '' + Math.round($('#TXimpofat').val().replace(',', '.') / ((ivabase / 100) + 1) * 100) / 100
                $('#TXimponoiv').val(impo.replace('.', ','));
            } else {
                if (Math.round($('#TXimponoiv').val().replace(',', '.') * 100) / 100 != Math.round($('#TXimpofat').val().replace(',', '.') / ((ivabase / 100) + 1) * 100) / 100) {
                    $('#TXimponoiv').css('background', '#FF3300');
                    $('#TXimponoiv').css('cursor', 'pointer');
                }
            };
        }
    };
    function calciva3(ivabase, ope) {
        //alert(ope);
        if (ope == 1) {
            var impo = '' + Math.round($('#TXimpofat').val().replace(',', '.') / ((ivabase / 100) + 1) * 100) / 100
            $('#TXimponoiv').val(impo.replace('.', ','));
            $('#TXimponoiv').css('background', '#ffffff');
            $('#TXimponoiv').css('cursor', 'text');
        } else {
            var impo = '' + Math.round($('#TXimponoiv').val().replace(',', '.') * ((ivabase / 100) + 1) * 100) / 100
            $('#TXimpofat').val(impo.replace('.', ','));
            $('#TXimpofat').css('background', '#ffffff');
            $('#TXimpofat').css('cursor', 'text');
        }
    };
    function desnum(occ) {
        //alert(occ);
        $("#DivTXNumPag").css("display", "none");
        $("#DivTXDataPag").css("display", "none");
        $("#DivTXdarePag").css("display", "none");
        $("#DivTXaverePag").css("display", "none");
        $("#DivTXimportoPag").css("display", "block");
        $("#DivDLbancaPag").css("display", "block");
        $("#divvOperazione" + memdivope).css("background-color", "")
        $("#divvOperazione" + occ).css("background-color", "#CCFF66")
        memdivope = occ;
        if (occ == "1") {
            $("#DivTXNumPag").css("display", "block");
            $("#DivTXDataPag").css("display", "block");
        };
        if (occ == "2") {
            $("#DivTXDataPag").css("display", "block");
        };
        if (occ == "7") {
            $("#DivDLbancaPag").css("display", "none");
        }
        if (occ == "8") {
            $("#DivTXdarePag").css("display", "block");
            $("#DivTXaverePag").css("display", "block");
            $("#DivTXimportoPag").css("display", "none");
            $("#DivDLbancaPag").css("display", "none");
        }
    };

    function CBchangefun(cb,anf) {



        if (cb != "") {
            if ($("#TXperiodoanno").val() == "" || $("#TXperiodoanno").val() < 1980 || $("#TXperiodoanno").val() > 2200) {

                $("#TXperiodoanno").val(anf);
            }
        } else {
            $("#TXperiodoanno").val("")
        };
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
    }
</script>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>



<body>
    <form id="form1" method="POST" runat="server">

    <% If Request.QueryString("opesel") <> "" Then
            If CInt("0" & Request.QueryString("opesel")) = 0 Then%>
    <div style="position:absolute; background-color: #FFFFFF; width: 469px; height: 175px;">
        <div class="divgrigio" runat="server" id="divtiteditfat" style="top:0px; left:0px; width:469px; height:20px;" ></div>
        <div class="DVTXimpu" style="top:22px; left:5px; width:180px;" >Data&nbsp;<div class="DVTXimpusub" style="left:90px;"><asp:TextBox ID="TXdatafat" runat="server" Text="" Columns="8" MaxLength="8"></asp:TextBox></div></div>
        <div class="DVTXimpu" style="top:22px; left:190px; width:180px;" >Numero&nbsp;<div class="DVTXimpusub" style="left:90px;"><asp:TextBox ID="TXnumfat" runat="server" Text="" Columns="8" MaxLength="10"></asp:TextBox></div></div>
        <div class="DVTXimpu" style="top:48px; left:5px; width:180px;" >Imponibile&nbsp;<div class="DVTXimpusub" style="left:80px;"><asp:TextBox ID="TXimponoiv" runat="server" Text="0" Columns="10" MaxLength="12" style="text-align:right"></asp:TextBox></div></div>
        <div class="DVTXimpu" style="top:48px; left:190px; width:180px;" >Importo&nbsp;<div class="DVTXimpusub" style="left:80px;"><asp:TextBox ID="TXimpofat" runat="server" Text="0" Columns="10" MaxLength="12" style="text-align:right"></asp:TextBox></div></div>
        <div class="DVTXimpu" style="top:74px; left:5px; width:365px;" >Descrizione &nbsp;<div class="DVTXimpusub" style="left:80px;"><asp:TextBox ID="TXdescrizione" runat="server" Text="" Columns="41" MaxLength="50"></asp:TextBox></div></div>
        <div class="DVTXimpu" style="top:100px; left:5px; width:180px;" >Genere&nbsp;<div class="DVTXimpusub" style="left:80px;">
        <asp:DropDownList ID="CBGenere" runat="server"  DataTextField="Genere" DataValueField="IdFatGenere" AppendDataBoundItems="True"><asp:ListItem Text="Seleziona ..." Value="0"></asp:ListItem></asp:DropDownList></div></div>
        <div class="DVTXimpu" style="top:100px; left:190px; width:180px;" ><div class="DVTXimpusub" style="left:5px;">
        <asp:DropDownList ID="CBperiodo" runat="server"  AppendDataBoundItems="True" onchange="CBchangefun($(this).val(),ydtfat)">
        <asp:ListItem Text="Giorno data" Value=""></asp:ListItem>
        <asp:ListItem Text="Annuale" Value="a1"></asp:ListItem>
        <asp:ListItem Text="1°Semestre" Value="s1"></asp:ListItem>
        <asp:ListItem Text="2°Semestre" Value="s2"></asp:ListItem>
        <asp:ListItem Text="1°Quadrimes." Value="q1"></asp:ListItem>
        <asp:ListItem Text="2°Quadrimes." Value="q2"></asp:ListItem>
        <asp:ListItem Text="3°Quadrimes." Value="q3"></asp:ListItem>
        <asp:ListItem Text="1°Trimestre" Value="t1"></asp:ListItem>
        <asp:ListItem Text="2°Trimestre" Value="t2"></asp:ListItem>
        <asp:ListItem Text="3°Trimestre" Value="t3"></asp:ListItem>
        <asp:ListItem Text="4°Trimestre" Value="t4"></asp:ListItem>
        <asp:ListItem Text="1°Bimestre" Value="b1"></asp:ListItem>
        <asp:ListItem Text="2°Bimestre" Value="b2"></asp:ListItem>
        <asp:ListItem Text="3°Bimestre" Value="b3"></asp:ListItem>
        <asp:ListItem Text="4°Bimestre" Value="b4"></asp:ListItem>
        <asp:ListItem Text="5°Bimestre" Value="b5"></asp:ListItem>
        <asp:ListItem Text="6°Bimestre" Value="b6"></asp:ListItem>
        </asp:DropDownList></div>
        <div class="DVTXimpusub" style="left:130px;"><asp:TextBox ID="TXperiodoanno" runat="server" Text="" Columns="1" MaxLength="4"></asp:TextBox></div>
        </div>
        <div style="position:absolute;top:22px; left:380px;" ><asp:Button ID="BTSalvaordine" runat="server" CausesValidation="False" CommandName="submit()" Text="Salva" Visible="True" /></div>
        <% If CLng("0" & Request.QueryString("IDFat")) > 0 Then%>
        <div style="position:absolute;top:50px; left:380px;" >
            <div class="tastocartella" style="width: 80px; height: 16px;" id="TCCancella" onclick="location.href='foniFRedit.aspx?IDFat=<%= Request.QueryString("IDFat") %>&IDD=<%= Request.QueryString("IDD") %>&act=delfat&opesel=0';$(this).addClass('tastocartellasel');">Elimina</div>
            <div class="tastocartella" style="width: 80px; height: 16px;" id="TCcodebar" onclick="location.href='foniFRedit.aspx?IDFat=<%= Request.QueryString("IDFat") %>&IDD=<%= Request.QueryString("IDD") %>&act=delfat&opesel=0';$(this).addClass('tastocartellasel');">Cod.Barre</div>
            <div class="tastocartella" style="width: 80px; height: 16px;" id="TCarchfoto" onclick="location.href='foniFRedit.aspx?IDFat=<%= Request.QueryString("IDFat") %>&IDD=<%= Request.QueryString("IDD") %>&act=delfat&opesel=0';$(this).addClass('tastocartellasel');">Arch.foto</div>
            <div class="tastocartella" style="width: 80px; height: 16px;" id="TCarticoli" onclick="$(this).css('display','none');$('#TCartchiu').css('display','block');$('#artilist').css('top','255px'); $('#artilist').css('height','100px'); $('#artiins').css('display','block');FRordi.location.href='forniFR2arti.aspx?IDD=<%= Request.QueryString("IDD") %>&IDFat=<%= Request.QueryString("IDFat") %>&height=100'">Ins.Artic.</div>
            <div class="tastocartella" style="width: 80px; height: 16px; display:none;" id="TCartchiu" onclick="$(this).css('display','none');$('#TCarticoli').css('display','block');$('#artilist').css('top','130px'); $('#artilist').css('height','225px'); $('#artiins').css('display','none');FRordi.location.href='forniFR2arti.aspx?IDD=<%= Request.QueryString("IDD") %>&IDFat=<%= Request.QueryString("IDFat") %>'">chiudi art.</div>
        </div>

        <div id="artilist" style="position: absolute; top: 130px; width: 469px; height: 225px;">
    	    <iframe name="FRordi" id="FRordi" src="forniFR2arti.aspx?IDD=<%= Request.QueryString("IDD") %>&IDFat=<%= Request.QueryString("IDFat") %>" style="width:100%; height: 100%;" scrolling="no"></iframe>
        </div>
        <div id="artiins" style="position: absolute; top: 130px; width: 469px; height: 125px; display:none;">
    	    <iframe name="FRinsart" id="FRinsart" src="forniFR2insarti.aspx?IDD=<%= Request.QueryString("IDD") %>&IDFat=<%= Request.QueryString("IDFat") %>" style="width:100%; height: 100%;"></iframe>
        </div>
        <div id="divFReditblock" style="display:none; background:#ffffff; opacity: 0.5; filter: alpha(opacity = 50); position: absolute; width: 469px; height: 355px;"></div>
        <div id="divSubedit" style="position: absolute; top: 50px; left: 20px; width: 175px; height: 230px; display:none;">
    	    <iframe name="FRSubedit" id="FRSubedit" src="" style="width:100%; height: 100%;"></iframe>
        </div>
        <%End If%>
    </div>
    <%Else%>
    <div style="position:absolute; background-color: #FFFFFF; width: 469px; height: 175px;">
        <div class="divgrigio" runat="server" id="divtiteditpag" style="top:0px; left:0px; width:469px; height:20px;" ></div>
        <div id="DivTXDataemPag" class="DVTXimpu" style="top:22px; left:5px; width:180px;" >Data Emiss.&nbsp;<div class="DVTXimpusub" style="left:90px;"><asp:TextBox ID="TXDataemPag" runat="server" Text="" Columns="8" MaxLength="8"></asp:TextBox></div></div>
        <div id="DivTXDataPag" class="DVTXimpu" style="top:22px; left:190px; width:180px;" >Data scad.&nbsp;<div class="DVTXimpusub" style="left:90px;"><asp:TextBox ID="TXDataPag" runat="server" Text="" Columns="8" MaxLength="8"></asp:TextBox></div></div>
        <div id="DivTXimportoPag" class="DVTXimpu" style="top:48px; left:5px; width:180px;" >Importo&nbsp;<div class="DVTXimpusub" style="left:80px;"><asp:TextBox ID="TXimportoPag" runat="server" Text="0" Columns="10" MaxLength="12" style="text-align:right"></asp:TextBox></div></div>
        <div id="DivTXNumPag" class="DVTXimpu" style="top:48px; left:190px; width:180px;" >Num.Assegno&nbsp;<div class="DVTXimpusub" style="left:80px;"><asp:TextBox ID="TXNumPag" runat="server" Text="0" Columns="10" MaxLength="12" style="text-align:right"></asp:TextBox></div></div>
        <div id="DivTXdarePag" class="DVTXimpu" style="top:48px; left:5px; width:180px;" >Dare&nbsp;<div class="DVTXimpusub" style="left:80px;"><asp:TextBox ID="TXdarePag" runat="server" Text="0" Columns="10" MaxLength="12" style="text-align:right"></asp:TextBox></div></div>
        <div id="DivTXaverePag" class="DVTXimpu" style="top:48px; left:190px; width:180px;" >Avere&nbsp;<div class="DVTXimpusub" style="left:80px;"><asp:TextBox ID="TXaverePag" runat="server" Text="0" Columns="10" MaxLength="12" style="text-align:right"></asp:TextBox></div></div>
        <div id="DivTXdescriPag" class="DVTXimpu" style="top:74px; left:5px; width:365px;" >Descrizione &nbsp;<div class="DVTXimpusub" style="left:80px;"><asp:TextBox ID="TXdescriPag" runat="server" Text="" Columns="41" MaxLength="50"></asp:TextBox></div></div>
        <div id="DivDLbancaPag" class="DVTXimpu" style="top:100px; left:5px; width:365px;" >Banca&nbsp;<div class="DVTXimpusub" style="left:80px;">
        <asp:DropDownList ID="DLbancaPag" runat="server"  DataTextField="Banca" DataValueField="IDBanca" AppendDataBoundItems="True" ><asp:ListItem Text="Seleziona ..." Value="0"></asp:ListItem></asp:DropDownList></div></div>
        <div style="position:absolute;top:22px; left:380px;" ><asp:Button ID="Button1" runat="server" CausesValidation="False" CommandName="submit()" Text="Salva" Visible="True" /></div>


        <div id="divvOperazione" class="DVTXimpu" style="top:126px; left:5px; width: 365px; height: 45px;">
        	<div id="divvOperazione1" style="position:absolute; top:5px; left:0px; width: 73px; height: 20px; border : solid 1px #ffffff; font-size: x-small;"><input type="radio" value="1" <%= iif( Request.QueryString("opesel")="1","checked ","") %>name="vOperazione" id="vOperazione1" onclick="desnum('1');" style="float: left; width:12px; height:12px;"/>Assegno</div>
	        <div id="divvOperazione2" style="position:absolute; top:5px; left:73px; width: 73px; height: 20px; border : solid 1px #ffffff; font-size: x-small;"><input type="radio" value="2" <%= iif( request.querystring("opesel")="2","checked ","")  %>name="vOperazione" id="vOperazione2" onclick="desnum('2');" style="float: left; width:12px; height:12px"/>Ri.Ba.</div>
	        <div id="divvOperazione3" style="position:absolute; top:5px; left:146px; width: 73px; height: 20px; border : solid 1px #ffffff; font-size: x-small;"><input type="radio" value="3" <%= iif( request.querystring("opesel")="3","checked ","") %>name="vOperazione" id="vOperazione3" onclick="desnum('3');" style="float: left; width:12px; height:12px"/>Bonifico</div>
	        <div id="divvOperazione7" style="position:absolute; top:5px; left:219px; width: 73px; height: 20px; border : solid 1px #ffffff; font-size: x-small;"><input type="radio" value="7" <%= iif( request.querystring("opesel")="7","checked ","")  %>name="vOperazione" id="vOperazione7" onclick="desnum('7');" style="float: left; width:12px; height:12px"/>Contanti</div>
	        <div id="divvOperazione8" style="position:absolute; top:5px; left:292px; width: 73px; height: 20px; border : solid 1px #ffffff; font-size: x-small;"><input type="radio" value="8" <%= iif( request.querystring("opesel")="8","checked ","")  %>name="vOperazione" id="vOperazione8" onclick="desnum('8');" style="float: left; width:12px; height:12px"/>Dar./Ave.</div>

        </div>
    </div>
    <div id="Div1" style="position: absolute; top: 175px; width: 469px; height: 180px;">
        <iframe name="FRpaga" id="FRpaga" src="forniFR2paga.aspx?IDD=<%= Request.QueryString("IDD") %>&IDFat=<%= Request.QueryString("IDFat") %>" style="width:100%; height: 100%;" scrolling="no"></iframe>
    </div>
    <script type="text/javascript" language="javascript">desnum('<%= Request.QueryString("opesel") %>');</script>




    <%End If
    End If%>
    </form>
</body>
</html>
