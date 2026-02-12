<%@ Import Namespace="System.Data.Common" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SQLClient" %>
<%@ Page Language="VB" Debug="true" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<script runat="server">
    Sub Page_Load(ByVal Sender As Object, ByVal E As EventArgs)
        'Dim dataSet As DataSet
        Dim IDc As Long = "0" & Request.QueryString("IDc")
        Dim IDfat As Long = "0" & Request.QueryString("IDfat")
        Dim tipdoc As String = Request.QueryString("tipdoc") & ""
        If ("" & Session("IDAz")) = "" Then
            Response.Redirect("redirect.aspx?target=top&link=menusag.aspx")
        End If
        Dim IDAz As Long = Session("IDAz")
        Dim queryString As String
        Dim ultinumfat As Long
        Dim visfatt As String
        If Request.QueryString("repeme") = "1" Then
            BTESC.Attributes.Add("onclick", "parent.location='repfatemesse.aspx?'")
        Else
            BTESC.Attributes.Add("onclick", "parent.location='venditeFRfatddt.aspx?IDc=" & IDc & "&tipdoc=" & tipdoc & "&retIDfat=" & IDfat & "'")
        End If
        
        If tipdoc = "ddt" Then
            queryString = "SELECT { fn IFNULL(MAX(DDTClie1.Numero), 0) } AS MaxNum FROM DDTClie1 INNER JOIN  Anagrafico ON DDTClie1.IDCliente = Anagrafico.IDClienti WHERE ({ fn IFNULL(Anagrafico.Riv, 0) } = 0) AND (DDTClie1.IDAz = " & IDAz & ")"
        Else
            queryString = "SELECT { fn IFNULL(MAX(FatClie1.Numero), 0) } AS MaxNum FROM FatClie1 INNER JOIN  Anagrafico ON FatClie1.IDCliente = Anagrafico.IDClienti WHERE ({ fn IFNULL(Anagrafico.Riv, 0) } = 0) AND (FatClie1.IDAz = " & IDAz & ")"
        End If
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            Try
                While reader.Read()
                    ultinumfat = reader("MaxNum")
                End While
            Finally
                reader.Close()
            End Try

        End Using
        If CLng("0" & ultinumfat) = 0 Then
            ultinumfat = ((Year(Date.Now) - 2000) * 10000) + 2000000
        End If
        If Session("tipovistafat") = 0 Then
            visfatt = ultinumfat
        Else
            visfatt = CInt(Right(" " & ultinumfat, 4))
        End If
        If IsPostBack Then
            Dim vHisalva As String = Request.Form("Hisalva")
            If vHisalva = "save" Then
            
                Dim TXvalidate As Boolean = True
                If Not IsDate(Request.Form("TXDataFat")) Then
                    TXvalidate = False
                    TXDataFat.Attributes.Add("Style", "border-color: #FF0000")
                End If
                If TXvalidate Then
                    If IDfat > 0 Then

                        
                        Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                            Dim sqlcomm As New SqlCommand
                            sqlcomm.Connection = sqlconnection
                            If tipdoc = "ddt" Then
                                sqlcomm.CommandText = ("UPDATE DDTClie1 SET DDTClie1.Intestazione = @MyData5, DDTClie1.Intriga2 = @MyData6, DDTClie1.Intriga3 = @MyData7, DDTClie1.Intriga4 = @MyData8, DDTClie1.Documento = @MyData4, DDTClie1.PIva = @MyData10, DDTClie1.Pagamento = @MyData9, DDTClie1.Numero = @MyData2, DDTClie1.Data = @MyData3 WHERE (((DDTClie1.IDDDT)=" & IDfat & "));")
                            Else
                                sqlcomm.CommandText = ("UPDATE FatClie1 SET FatClie1.Intestazione = @MyData5, FatClie1.Intriga2 = @MyData6, FatClie1.Intriga3 = @MyData7, FatClie1.Intriga4 = @MyData8, FatClie1.Documento = @MyData4, FatClie1.PIva = @MyData10, FatClie1.Pagamento = @MyData9, FatClie1.Numero = @MyData2, FatClie1.Data = @MyData3 WHERE (((FatClie1.IDFat)=" & IDfat & "));")
                            End If
                           
                            sqlcomm.Parameters.AddWithValue("@MyData2", CLng("0" & Request.Form("TXNumFat")))
                            sqlcomm.Parameters.AddWithValue("@MyData3", DateForSQL(Request.Form("TXDataFat")))
                            sqlcomm.Parameters.AddWithValue("@MyData4", Trim(Replace(Request.Form("TXTipoFat"), "'", "''")).ToString)
                            sqlcomm.Parameters.AddWithValue("@MyData5", Trim(Replace(Request.Form("TXintestazione"), "'", "''")).ToString)
                            sqlcomm.Parameters.AddWithValue("@MyData6", Trim(Replace(Request.Form("TXintriga2"), "'", "''")).ToString)
                            sqlcomm.Parameters.AddWithValue("@MyData7", Trim(Replace(Request.Form("TXintriga3"), "'", "''")).ToString)
                            sqlcomm.Parameters.AddWithValue("@MyData8", Trim(Replace(Request.Form("TXintriga4"), "'", "''")).ToString)
                            sqlcomm.Parameters.AddWithValue("@MyData9", Trim(Replace(Request.Form("TXPagaFat"), "'", "''")).ToString)
                            sqlcomm.Parameters.AddWithValue("@MyData10", Trim(Replace(Request.Form("TXpivafat"), "'", "''")).ToString)
                            sqlconnection.Open()
                            sqlcomm.ExecuteNonQuery()
                            sqlconnection.Close()
                            sqlconnection.Dispose()
                        End Using

                        
                        'Dim strBody As String = ""
                        ' For i = 10 To Request.Form.Count - 1
                        
                        ' strBody = strBody & Request.Form.Keys(i) & ":" & Request.Form.Item(i) & "<BR>"
                        ' Next
                        'MsgBox(strBody)
                        'MsgBox(Request.Form("RPfat2$ctl00$TXfat2des"))
                    


                    
                    Else
                        
                        Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                            Dim sqlcomm As New SqlCommand
                            sqlcomm.Connection = sqlconnection
                            If tipdoc = "ddt" Then
                                sqlcomm.CommandText = ("INSERT INTO DDTClie1 ( IDCliente, Numero, Data, Documento, intestazione, Intriga2, Intriga3, Intriga4, PIva, Pagamento, IDAz ) VALUES( @MyData1, @MyData2, @MyData3, @MyData4, @MyData5, @MyData6, @MyData7, @MyData8, @MyData9, @MyData10," & IDAz & ");")
                            Else
                                sqlcomm.CommandText = ("INSERT INTO FatClie1 ( IDCliente, Numero, Data, Documento, intestazione, Intriga2, Intriga3, Intriga4, PIva, Pagamento, IDAz ) VALUES( @MyData1, @MyData2, @MyData3, @MyData4, @MyData5, @MyData6, @MyData7, @MyData8, @MyData9, @MyData10," & IDAz & ");")
                            End If
                            sqlcomm.Parameters.AddWithValue("@MyData1", IDc)
                            sqlcomm.Parameters.AddWithValue("@MyData2", ultinumfat + 1)
                            sqlcomm.Parameters.AddWithValue("@MyData3", DateForSQL(Request.Form("TXDataFat")))
                            sqlcomm.Parameters.AddWithValue("@MyData4", Trim(Replace(Request.Form("TXTipoFat"), "'", "''")).ToString)
                            sqlcomm.Parameters.AddWithValue("@MyData5", Trim(Replace(Request.Form("TXintestazione"), "'", "''")).ToString)
                            sqlcomm.Parameters.AddWithValue("@MyData6", Trim(Replace(Request.Form("TXintriga2"), "'", "''")).ToString)
                            sqlcomm.Parameters.AddWithValue("@MyData7", Trim(Replace(Request.Form("TXintriga3"), "'", "''")).ToString)
                            sqlcomm.Parameters.AddWithValue("@MyData8", Trim(Replace(Request.Form("TXintriga4"), "'", "''")).ToString)
                            sqlcomm.Parameters.AddWithValue("@MyData9", Trim(Replace(Request.Form("TXPagaFat"), "'", "''")).ToString)
                            sqlcomm.Parameters.AddWithValue("@MyData10", Trim(Replace(Request.Form("TXpivafat"), "'", "''")).ToString)
                            sqlconnection.Open()
                            sqlcomm.ExecuteNonQuery()
                            sqlconnection.Close()
                            sqlconnection.Dispose()
                        End Using
                        If tipdoc = "ddt" Then
                            queryString = "SELECT Max(DDTClie1.IDDDT) AS UltCod FROM DDTClie1;"
                        Else
                            queryString = "SELECT Max(FatClie1.IDFat) AS UltCod FROM FatClie1;"
                        End If
                        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                            Dim command As New SqlCommand(queryString, connection)
                            connection.Open()
                            Dim reader As SqlDataReader = command.ExecuteReader()
                            Try
                                While reader.Read()
                                    IDfat = reader("UltCod")
                                End While
                            Finally
                                reader.Close()
                            End Try
                        End Using
                        

                    End If
                    Dim strdel As String = ""
                    Dim preid As String = "RPfat2$ctl"
                    Dim rigfat As Integer = CInt("0" & Request.Form("Hirigfat"))
                    Dim i As Integer = 0
                    For i = 0 To rigfat - 1
                        If CLng("0" & Request.Form(preid & Right("0" & i, 2) & "$HiIDFat2")) > 0 Then
                            strdel = strdel & Request.Form(preid & Right("0" & i, 2) & "$HiIDFat2") & ","
                        End If
                    Next i
                    If Len(strdel) > 0 Then
                        strdel = Left(strdel, Len(strdel) - 1)
                        If tipdoc = "ddt" Then
                            queryString = "DELETE FROM DDTClie2 WHERE (NOT (IDDDT2 IN (" & strdel & "))) AND (IDDDT = " & IDfat & ")"
                        Else
                            queryString = "DELETE FROM FatClie2 WHERE (NOT (IDFat2 IN (" & strdel & "))) AND (IDFat = " & IDfat & ")"
                        End If
                    Else
                        If tipdoc = "ddt" Then
                            queryString = "DELETE FROM DDTClie2 WHERE (IDDDT = " & IDfat & ")"
                        Else
                            queryString = "DELETE FROM FatClie2 WHERE (IDFat = " & IDfat & ")"
                        End If
                    End If
                    Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim sqlcomm As New SqlCommand
                        sqlcomm.Connection = sqlconnection
                        sqlcomm.CommandText = (queryString)
                        sqlconnection.Open()
                        sqlcomm.ExecuteNonQuery()
                        sqlconnection.Close()
                        sqlconnection.Dispose()
                    End Using
                    Dim IDfat2 As Long = 0
                    For i = 0 To rigfat - 1
                        IDfat2 = CLng("0" & Request.Form(preid & Right("0" & i, 2) & "$HiIDFat2"))
                        If IDfat2 > 0 Then
                            Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                                Dim sqlcomm As New SqlCommand
                                sqlcomm.Connection = sqlconnection
                                If tipdoc = "ddt" Then
                                    sqlcomm.CommandText = ("UPDATE DDTClie2 SET DDTClie2.Descrizione = @MyData1, DDTClie2.Qta = @MyData2, DDTClie2.Prezzo = @MyData3, DDTClie2.Sconto = 0, DDTClie2.Iva = @MyData4 WHERE ((DDTClie2.IDDDT2)=" & IDfat2 & ");")
                                Else
                                    sqlcomm.CommandText = ("UPDATE FatClie2 SET FatClie2.Descrizione = @MyData1, FatClie2.Qta = @MyData2, FatClie2.Prezzo = @MyData3, FatClie2.Sconto = 0, FatClie2.Iva = @MyData4 WHERE ((FatClie2.IDFat2)=" & IDfat2 & ");")
                                End If
                                sqlcomm.Parameters.AddWithValue("@MyData1", Trim(Request.Form(preid & Right("0" & i, 2) & "$TXfat2des").ToString))
                                sqlcomm.Parameters.AddWithValue("@MyData2", CInt("0" & Request.Form(preid & Right("0" & i, 2) & "$TXfat2qta")))
                                sqlcomm.Parameters.AddWithValue("@MyData3", Replace(Int(CSng(Request.Form(preid & Right("0" & i, 2) & "$TXfat2pre")) * 100) / 100, ",", "."))
                                sqlcomm.Parameters.AddWithValue("@MyData4", CInt("0" & Request.Form(preid & Right("0" & i, 2) & "$TXfat2iva")))
                                sqlconnection.Open()
                                sqlcomm.ExecuteNonQuery()
                                sqlconnection.Close()
                                sqlconnection.Dispose()
                            End Using
                        Else
                            Using sqlconnection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                                Dim sqlcomm As New SqlCommand
                                sqlcomm.Connection = sqlconnection
                                If tipdoc = "ddt" Then
                                    sqlcomm.CommandText = ("INSERT INTO DDTClie2 ( IDDDT, Descrizione, Qta, Prezzo , Sconto , Iva, IDAz ) VALUES( " & IDfat & ", @MyData1, @MyData2, @MyData3, 0, @MyData4," & IDAz & ");")
                                Else
                                    sqlcomm.CommandText = ("INSERT INTO FatClie2 ( IDFat, Descrizione, Qta, Prezzo , Sconto , Iva, IDAz ) VALUES( " & IDfat & ", @MyData1, @MyData2, @MyData3, 0, @MyData4," & IDAz & ");")
                                End If
                                sqlcomm.Parameters.AddWithValue("@MyData1", Trim(Request.Form(preid & Right("0" & i, 2) & "$TXfat2des").ToString))
                                sqlcomm.Parameters.AddWithValue("@MyData2", CInt("0" & Request.Form(preid & Right("0" & i, 2) & "$TXfat2qta")))
                                sqlcomm.Parameters.AddWithValue("@MyData3", Replace(Int(CSng("0" & Request.Form(preid & Right("0" & i, 2) & "$TXfat2pre")) * 100) / 100, ",", "."))
                                sqlcomm.Parameters.AddWithValue("@MyData4", CInt("0" & Request.Form(preid & Right("0" & i, 2) & "$TXfat2iva")))
                                sqlconnection.Open()
                                sqlcomm.ExecuteNonQuery()
                                sqlconnection.Close()
                                sqlconnection.Dispose()
                            End Using
                        End If

                    Next i
                    If Request.QueryString("repeme") = "1" Then
                        Response.Redirect("redirect.aspx?target=parent&link=" & Replace(Replace(("repfatemesse.aspx"), "&", "~"), "?", "|"))
                    Else
                        Response.Redirect("redirect.aspx?target=parent&link=" & Replace(Replace(("venditeFRfatddt.aspx?IDc=" & IDc & "&tipdoc=" & tipdoc & "&retIDfat=" & IDfat), "&", "~"), "?", "|"))
                    End If
                End If
            
            Else
                
                TXTipoFat.Text = Request.Form("TXTipoFat")
                TXNumFat.Text = Request.Form("TXNumFat")
                TXDataFat.Text = Request.Form("TXDataFat")
                TXintestazione.Text = Request.Form("TXintestazione")
                TXintriga2.Text = Request.Form("TXintriga2")
                TXintriga3.Text = Request.Form("TXintriga3")
                TXintriga4.Text = Request.Form("TXintriga4")
                TXPagaFat.Text = Request.Form("TXPagaFat")
                TXpivafat.Text = Request.Form("TXpivafat")
                
                
                
                
                Dim dtDati As DataTable = New DataTable
                Dim row As DataRow
                dtDati.Columns.Add("IDFat2", System.Type.GetType("System.Int32"))
                dtDati.Columns.Add("Descrizione", System.Type.GetType("System.String"))
                dtDati.Columns.Add("Qta", System.Type.GetType("System.Int16"))
                dtDati.Columns.Add("Prezzo", System.Type.GetType("System.Double"))
                dtDati.Columns.Add("Iva", System.Type.GetType("System.Int16"))

               
                Dim preid As String = "RPfat2$ctl"
                
                Dim rigfat As Integer = CInt("0" & Request.Form("Hirigfat"))
                Dim i As Integer = 0
                For i = 0 To rigfat - 1
                    row = dtDati.NewRow()
                    row("IDFat2") = CLng("0" & Request.Form(preid & Right("0" & i, 2) & "$HiIDFat2"))
                    row("Descrizione") = Request.Form(preid & Right("0" & i, 2) & "$TXfat2des").ToString
                    row("Qta") = CInt("0" & Request.Form(preid & Right("0" & i, 2) & "$TXfat2qta"))
                    row("Prezzo") = CSng("0" & Request.Form(preid & Right("0" & i, 2) & "$TXfat2pre"))
                    row("Iva") = CInt("0" & Request.Form(preid & Right("0" & i, 2) & "$TXfat2iva"))
                    dtDati.Rows.Add(row)
                Next i
                
                If Len(Trim(Request.Form("TXfat2desNW"))) > 0 Or CInt("0" & Request.Form("TXfat2qtaNW")) > 0 Or CInt("0" & Request.Form("TXfat2preNW")) > 0 Or CInt("0" & Request.Form("TXfat2ivaNW")) > 0 Then
                    row = dtDati.NewRow()
                    row("IDFat2") = 0
                    row("Descrizione") = Request.Form("TXfat2desNW").ToString
                    row("Qta") = CInt("0" & Request.Form("TXfat2qtaNW"))
                    row("Prezzo") = CSng("0" & Request.Form("TXfat2preNW"))
                    row("Iva") = CInt("0" & Request.Form("TXfat2ivaNW"))
                    dtDati.Rows.Add(row)
                    rigfat = rigfat + 1
                    
                End If
                TXfat2desNW.Text = ""
                TXfat2qtaNW.Text = 0
                TXfat2preNW.Text = 0
                TXfat2ivaNW.Text = 0

                RPfat2.DataSource = dtDati
                RPfat2.DataBind()
                Hirigfat.Value = rigfat
                'MsgBox(preid & Right("0" & rigfat - 1, 2) & "$TXfat2des")
                CType(FindControl(preid & Right("0" & rigfat - 1, 2) & "$TXfat2des"), TextBox).Attributes.Add("onfocus", "$(this).val($(this).val())")
                CType(FindControl(preid & Right("0" & rigfat - 1, 2) & "$TXfat2des"), TextBox).Focus()
            End If
            
        Else
            
            If IDfat > 0 Then
                If tipdoc = "ddt" Then
                    queryString = "SELECT IDDDT, IDCliente, Intestazione, Intriga2, Intriga3, Intriga4, Documento, PIva, Pagamento, Numero, Data, ScontoApp, SpeseVarie, Acconto, [Data Scontrino], [Numero Scontrino], [Importo Scontrino], Trasferito, BeniAsp, BeniColli, BeniConducente, IDOrd, IDAz FROM DDTClie1 WHERE (((FatClie1.IDDDT)=" & IDfat & "));"
                Else
                    queryString = "SELECT IDFat, IDCliente, Intestazione, Intriga2, Intriga3, Intriga4, Documento, PIva, Pagamento, Numero, Data, ScontoApp, SpeseVarie, Acconto, [Data Scontrino], [Numero Scontrino], [Importo Scontrino], Trasferito, BeniAsp, BeniColli, BeniConducente, IDOrd, IDAz FROM FatClie1 WHERE (((FatClie1.IDFat)=" & IDfat & "));"
                End If
                Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                    Dim command As New SqlCommand(queryString, connection)
                    connection.Open()
                    Dim reader As SqlDataReader = command.ExecuteReader()
                    Try
                        While reader.Read()
                            Dim vDocumento As String = Trim("" & reader("Documento"))
                            Dim vNumero As Long = CLng("0" & reader("Numero"))
                            Dim vData As Date = reader("Data")
                            Dim vIntestazione As String = Trim("" & reader("Intestazione"))
                            Dim vIntriga2 As String = Trim("" & reader("Intriga2"))
                            Dim vIntriga3 As String = Trim("" & reader("Intriga3"))
                            Dim vIntriga4 As String = Trim("" & reader("Intriga4"))
                            Dim vPagamento As String = Trim("" & reader("Pagamento"))
                            Dim vPIva As String = Trim(reader("" & "PIva"))
                            TXTipoFat.Text = vDocumento
                            TXNumFat.Text = vNumero
                            TXDataFat.Text = vData
                            TXintestazione.Text = vIntestazione
                            TXintriga2.Text = vIntriga2
                            TXintriga3.Text = vIntriga3
                            TXintriga4.Text = vIntriga4
                            TXPagaFat.Text = vPagamento
                            TXpivafat.Text = vPIva
                        End While
                    Finally
                        reader.Close()
                    End Try
                End Using
                Dim rigfat As Integer = CInt("0" & Request.Form("Hirigfat"))
                If rigfat = 0 Then
                    If tipdoc = "ddt" Then
                        queryString = "SELECT Count(DDTClie2.IDFat2) AS righ FROM DDTClie2 WHERE (((DDTClie2.IDDDT)=" & IDfat & "));"
                    Else
                        queryString = "SELECT Count(FatClie2.IDFat2) AS righ FROM FatClie2 WHERE (((FatClie2.IDFat)=" & IDfat & "));"
                    End If
                    Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim command As New SqlCommand(queryString, connection)
                        connection.Open()
                        Dim reader As SqlDataReader = command.ExecuteReader()
                        Try
                            While reader.Read()
                                Hirigfat.Value = CInt("0" & reader("righ"))
                            End While
                        Finally
                            reader.Close()
                        End Try
                        connection.Close()
                    End Using
                    If tipdoc = "ddt" Then
                        queryString = "SELECT Descrizione, Qta, Prezzo, Iva, IDDDT2 FROM DDTClie2 WHERE ((IDDDT)=" & IDfat & ");"
                    Else
                        queryString = "SELECT Descrizione, Qta, Prezzo, Iva, IDfat2 FROM FatClie2 WHERE ((IDfat)=" & IDfat & ");"
                    End If
                    Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim command As New SqlCommand(queryString, connection)
                        connection.Open()
                        Dim reader As SqlDataReader = command.ExecuteReader()


                        RPfat2.DataSource = reader
                        RPfat2.DataBind()

                    End Using
                End If
            Else
                Dim actfat As String = Request.QueryString("actfat")
                If actfat = "clone" Or actfat = "cloPA" Then
                    Dim cloid As Long = CLng("0" & Request.QueryString("cloid"))
                    If tipdoc = "ddt" Then
                        queryString = "SELECT IDDDT, IDCliente, Intestazione, Intriga2, Intriga3, Intriga4, Documento, PIva, Pagamento, Numero, Data, ScontoApp, SpeseVarie, Acconto, [Data Scontrino], [Numero Scontrino], [Importo Scontrino], Trasferito, BeniAsp, BeniColli, BeniConducente, IDOrd, IDAz FROM DDTClie1 WHERE (((FatClie1.IDDDT)=" & cloid & "));"
                    Else
                        queryString = "SELECT IDFat, IDCliente, Intestazione, Intriga2, Intriga3, Intriga4, Documento, PIva, Pagamento, Numero, Data, ScontoApp, SpeseVarie, Acconto, [Data Scontrino], [Numero Scontrino], [Importo Scontrino], Trasferito, BeniAsp, BeniColli, BeniConducente, IDOrd, IDAz FROM FatClie1 WHERE (((FatClie1.IDFat)=" & cloid & "));"
                    End If
                    Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                        Dim command As New SqlCommand(queryString, connection)
                        connection.Open()
                        Dim reader As SqlDataReader = command.ExecuteReader()
                        Try
                            While reader.Read()
                                Dim vDocumento As String = Trim("" & reader("Documento"))
                                Dim vNumero As Long = ultinumfat + 1
                                Dim vData As Date = Date.Now
                                Dim vIntestazione As String = Trim("" & reader("Intestazione"))
                                Dim vIntriga2 As String = Trim("" & reader("Intriga2"))
                                Dim vIntriga3 As String = Trim("" & reader("Intriga3"))
                                Dim vIntriga4 As String = Trim("" & reader("Intriga4"))
                                Dim vPagamento As String = Trim("" & reader("Pagamento"))
                                Dim vPIva As String = Trim(reader("" & "PIva"))
                                TXTipoFat.Text = vDocumento
                                TXNumFat.Text = vNumero
                                TXDataFat.Text = vData
                                TXintestazione.Text = vIntestazione
                                TXintriga2.Text = vIntriga2
                                TXintriga3.Text = vIntriga3
                                TXintriga4.Text = vIntriga4
                                TXPagaFat.Text = vPagamento
                                TXpivafat.Text = vPIva
                            End While
                        Finally
                            reader.Close()
                        End Try
                    End Using
                    If actfat = "clone" Then
                        If tipdoc = "ddt" Then
                            queryString = "SELECT Count(DDTClie2.IDFat2) AS righ FROM DDTClie2 WHERE (((DDTClie2.IDDDT)=" & cloid & "));"
                        Else
                            queryString = "SELECT Count(FatClie2.IDFat2) AS righ FROM FatClie2 WHERE (((FatClie2.IDFat)=" & cloid & "));"
                        End If
                        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                            Dim command As New SqlCommand(queryString, connection)
                            connection.Open()
                            Dim reader As SqlDataReader = command.ExecuteReader()
                            Try
                                While reader.Read()
                                    Hirigfat.Value = CInt("0" & reader("righ"))
                                End While
                            Finally
                                reader.Close()
                            End Try
                            connection.Close()
                        End Using
                        If tipdoc = "ddt" Then
                            queryString = "SELECT Descrizione, Qta, Prezzo, Iva, IDDDT2 FROM DDTClie2 WHERE ((IDDDT)=" & cloid & ");"
                        Else
                            queryString = "SELECT Descrizione, Qta, Prezzo, Iva, IDFat2 FROM FatClie2 WHERE ((IDFat)=" & cloid & ");"
                        End If
                        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                            Dim command As New SqlCommand(queryString, connection)
                            connection.Open()
                            Dim reader As SqlDataReader = command.ExecuteReader()
                            RPfat2.DataSource = reader
                            RPfat2.DataBind()
                        End Using
                    
                    End If
                    
                Else
                    If tipdoc = "ddt" Then
                        TXTipoFat.Text = "DDT"
                    Else
                        TXTipoFat.Text = "Fattura"
                    End If
                    TXNumFat.Text = ultinumfat + 1
                    TXDataFat.Text = Date.Now
                    TXintestazione.Text = ""
                    TXintriga2.Text = ""
                    TXintriga3.Text = ""
                    TXintriga4.Text = ""
                    TXPagaFat.Text = ""
                    TXpivafat.Text = ""
                End If
            End If
        End If
        
    End Sub

    Function DateForSQL(data As Date) As String
        DateForSQL = Year(data) & Right("00" & Month(data), 2) & Right("00" & Day(data), 2)
    End Function
    
    
    
    Sub it_RPfat2(Sender As Object, e As RepeaterItemEventArgs)

        If (e.Item.ItemType = ListItemType.Item) Or (e.Item.ItemType = ListItemType.AlternatingItem) Then
            Dim tipdoc As String = Request.QueryString("tipdoc") & ""
            CType(e.Item.FindControl("TXfat2des"), TextBox).Text = DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
            'e.Item.FindControl("TXfat2des").value = DataBinder.Eval(e.Item.DataItem, "Descrizione").ToString
            If tipdoc = "ddt" Then
                CType(e.Item.FindControl("TXfat2des"), TextBox).Attributes("name") = "TXfat2des" & DataBinder.Eval(e.Item.DataItem, "IDDDT2")
                CType(e.Item.FindControl("HiIDFat2"), HiddenField).Value = DataBinder.Eval(e.Item.DataItem, "IDDDT2")
            Else
                CType(e.Item.FindControl("TXfat2des"), TextBox).Attributes("name") = "TXfat2des" & DataBinder.Eval(e.Item.DataItem, "IDFat2")
                CType(e.Item.FindControl("HiIDFat2"), HiddenField).Value = DataBinder.Eval(e.Item.DataItem, "IDFat2")
            End If

            CType(e.Item.FindControl("TXfat2qta"), TextBox).Text = DataBinder.Eval(e.Item.DataItem, "Qta")
            CType(e.Item.FindControl("TXfat2pre"), TextBox).Text = DataBinder.Eval(e.Item.DataItem, "Prezzo")
            CType(e.Item.FindControl("TXfat2iva"), TextBox).Text = DataBinder.Eval(e.Item.DataItem, "Iva")
            
        End If
    End Sub

    Public Class PositionData

        Private myName As String
        Private myTicker As String

        Public Sub New(newName As String, newTicker As String)
            Me.myName = newName
            Me.myTicker = newTicker
        End Sub

        Public ReadOnly Property Name() As String
            Get
                Return myName
            End Get
        End Property

        Public ReadOnly Property Ticker() As String
            Get
                Return myTicker
            End Get
        End Property
    End Class




</script>

<link href="style/sito.css" rel="stylesheet" type="text/css" />
<link href="style/south-street/jquery-ui-1.10.2.custom.css" rel="stylesheet">
<script src="Scripts/jquery-1.9.1.js" type="text/javascript"></script>
<script src="Scripts/jquery-ui-1.10.3.custom.js" type="text/javascript"></script>
<script src="Scripts/jquery.ui.datepicker-it.js" type="text/javascript"></script>
<script type="text/javascript">
$(function () {
    $("#<%= TXDataFat.ClientID %>").datepicker();
});

function insTRfat(){

    if (($("#TXfat2desNW").val() != '') || (($("#TXfat2qtaNW").val() != '0') && ($("#TXfat2qtaNW").val() != '')) || (($("#TXfat2preNW").val() != '0') && ($("#TXfat2preNW").val() != '')) || (($("#TXfat2ivaNW").val() != '0') && ($("#TXfat2ivaNW").val() != ''))) {
        form1.submit();
    } else {
        var rigg = $('#Hirigfat').val()-1;
        //alert(rigg);
        if (rigg > 0) {
           // alert($("#RPfat2_TXfat2des_" + rigg).val());
            if (($("#RPfat2_TXfat2des_" + rigg).val() == '') && (($("#RPfat2_TXfat2qta_" + rigg).val() == '') || ($("#RPfat2_TXfat2qta_" + rigg).val() == '0')) && (($("#RPfat2_TXfat2pre_" + rigg).val() == '') || ($("#RPfat2_TXfat2pre_" + rigg).val() == '0')) && (($("#RPfat2_TXfat2iva_" + rigg).val() == '') || ($("#RPfat2_TXfat2iva_" + rigg).val() == '0'))) {
                $('#Hirigfat').val(rigg);
                form1.submit();
            };
        };
	};
};
function TXimpconvalida(oj, tip) {
    if (tip == 'd') {
        $(oj).val($(oj).val().replace('.', ','));
    } else {
        $(oj).val(parseInt($(oj).val()));
    }

};

</script>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" method="POST" runat="server">
    <div id="editfatt" style="position:absolute; overflow: auto; top:0px; left:0px; width: 490px; height: 230px;">
        <div class="DVTXimpu" style="top:0px; left:0px; width:135px;">Tipo Doc.&nbsp;<div class="DVTXimpusub" style="left:65px;"><asp:TextBox ID="TXTipoFat" runat="server" Text="" Columns="8" MaxLength="20"></asp:TextBox></div></div>
        <div class="DVTXimpu" style="top:22px; left:0px; width:135px;" >Num.Fatt.&nbsp;<div class="DVTXimpusub" style="left:65px;"><asp:TextBox ID="TXNumFat" runat="server" Text="" Columns="8" MaxLength="12"></asp:TextBox></div></div>
        <div class="DVTXimpu" style="top:44px; left:0px; width:135px;" >Data Fatt.&nbsp;<div class="DVTXimpusub" style="left:65px;"><asp:TextBox ID="TXDataFat" runat="server" Text="" Columns="8" MaxLength="12"></asp:TextBox></div></div>
        <div class="DVTXimpu" style="top:0px; left:140px; width:310px;" >Interst.&nbsp;<div class="DVTXimpusub" style="left:50px; width: 261px;"><asp:TextBox ID="TXintestazione" runat="server" Text="" Columns="38" MaxLength="50"></asp:TextBox></div></div>
        <div class="DVTXimpu" style="top:22px; left:140px; width:310px;" ><div class="DVTXimpusub" style="left:2px;"><asp:TextBox ID="TXintriga2" runat="server" Text="" Columns="46" MaxLength="50"></asp:TextBox></div></div>
        <div class="DVTXimpu" style="top:44px; left:140px; width:310px;" ><div class="DVTXimpusub" style="left:2px;"><asp:TextBox ID="TXintriga3" runat="server" Text="" Columns="46" MaxLength="50"></asp:TextBox></div></div>
        <div class="DVTXimpu" style="top:66px; left:140px; width:310px;" ><div class="DVTXimpusub" style="left:2px;"><asp:TextBox ID="TXintriga4" runat="server" Text="" Columns="46" MaxLength="50"></asp:TextBox></div></div>
        <div class="DVTXimpu" style="top:66px; left:0px; width:89px;" >Descr.Pagam.</div>
        <div class="DVTXimpu" style="top:88px; left:0px; width:175px;" ><div class="DVTXimpusub" style="left:0px;"><asp:TextBox ID="TXPagaFat" runat="server" Text="" Columns="75" MaxLength="150" Width="162px"></asp:TextBox></div></div>
        <div class="DVTXimpu" style="top:88px; left:175px; width:173px;" >P.IVA&nbsp;<div class="DVTXimpusub" style="left:38px;"><asp:TextBox ID="TXpivafat" runat="server" Text="" Columns="16" MaxLength="16"></asp:TextBox></div></div>
        <div class="DVTXimpu" style="top:88px; left:350px; width:105px;" >
        <input id="BTSalvafatddt" type="button" onclick=" $('#Hisalva').val('save'); this.form.submit();" value="Salva" runat="server" style="width: 56px; height: 22px" />
        <input id="BTESC" type="button" value="ESC" runat="server" style="width: 42px; height: 22px" /></div>
	    <div id="grid_newfatt" style="position:absolute; overflow: auto; top:110px; left:0px; width: 470px; height: 120px;">
        <table border="0" width="453" id="tabfat" cellspacing="0" cellpadding="0" style=" border-collapse:collapse; border-left-style:solid; border-left-width:0; border-right-width:0; border-top-width:0; border-bottom-style:solid; border-bottom-width:0; padding-left:1px; padding-right:1px">
  		<tr>
  		
  		<td bgcolor="#CCFF99" style="text-align:center;">Descrizione</td>
  		<td width="20px" bgcolor="#CCFF99" style="text-align:center;">Q.tà</td>
  		<td width="50px" bgcolor="#CCFF99" style="text-align:center;">Imponibile</td>
  		<td width="15px" bgcolor="#CCFF99" style="text-align:center;">iva</td>
        <td width="0px">&nbsp;</td>
  		</tr>
        <asp:Repeater ID="RPfat2" runat="server" OnItemDataBound="it_RPfat2">

        <ItemTemplate>
        <tr>
  		<td><asp:TextBox ID="TXfat2des" runat="server" maxlength="50" width="315px" onkeyup="insTRfat();"></asp:TextBox></td>
  		<td><asp:TextBox ID="TXfat2qta" runat="server" maxlength="3" width="30px" onkeyup="insTRfat();" onblur="TXimpconvalida(this,'i');"></asp:TextBox></td>
  		<td><asp:TextBox ID="TXfat2pre" runat="server" maxlength="10" width="60px" onkeyup="insTRfat();" onblur="TXimpconvalida(this,'d');"></asp:TextBox></td>
  		<td><asp:TextBox ID="TXfat2iva" runat="server" maxlength="2" width="20px" onkeyup="insTRfat();" onblur="TXimpconvalida(this,'i');"></asp:TextBox></td>
        <td><asp:HiddenField ID="HiIDFat2" Value="" runat="server" /></td>
 		</tr>       
        </ItemTemplate>
        </asp:Repeater> 
        <tr>
        <td><asp:TextBox ID="TXfat2desNW" runat="server" maxlength="50" width="315px" onkeyup="insTRfat();"></asp:TextBox></td>
  		<td><asp:TextBox ID="TXfat2qtaNW" runat="server" maxlength="3" width="30px" onkeyup="insTRfat();" onblur="TXimpconvalida(this,'i');"></asp:TextBox></td>
  		<td><asp:TextBox ID="TXfat2preNW" runat="server" maxlength="10" width="60px" onkeyup="insTRfat();" onblur="TXimpconvalida(this,'d');"></asp:TextBox></td>
  		<td><asp:TextBox ID="TXfat2ivaNW" runat="server" maxlength="2" width="20px" onkeyup="insTRfat();" onblur="TXimpconvalida(this,'i');"></asp:TextBox></td>
        <td><asp:HiddenField ID="HiIDFat2NW" Value="" runat="server" /></td>

 		</tr>   

		</table>
         
	       <asp:HiddenField ID="Hirigfat" Value="0" runat="server" />  
           <asp:HiddenField ID="Hisalva" Value="" runat="server" />  
	     </div>
	    
	</div>
    </form>
</body>
</html>
