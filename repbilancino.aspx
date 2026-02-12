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

        If ("" & Session("ivabase")) = "" Then
            queryString = "SELECT CodMaga, NumAssistenza, NumOrdine, OrdBanc, Trasferimento, ricarico, PredBanca, PredFina, tipovistafat, tipovistafat2, ivabase FROM Proggressivi WHERE (IDAz = " & IDAz & ")"
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                Try
                    While reader.Read()
                        Session("ivabase") = reader("ivabase")
                        Session("tipovistafat") = reader("tipovistafat")
                        Session("PredBanca") = reader("PredBanca")
                        Session("PredFina") = reader("PredFina")
                    End While
                Finally
                    ' Always call Close when done reading.
                    reader.Close()
                End Try
            End Using
        End If
        Dim dataini As String = Request.QueryString("dataini")
        Dim datafine As String = Request.QueryString("datafine")
        Dim ordinamento As Integer = CInt("0" & Request.QueryString("ordinamento"))
        Dim bilatipo As Integer = CInt("0" & Request.QueryString("bilatipo"))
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
        CBordinamento.SelectedValue = ordinamento
        CBbilatipo.SelectedValue = bilatipo
        Dim filtxt As String = ""
        Dim queryStringini As String
        Dim queryStringfine As String
        If bilatipo = 2 Then
            
            Dim xgenere As Integer = 10
            queryString = ""
            queryStringini = "SELECT anno, mese, SUM(dare) AS dare, SUM(costo) AS costo, SUM(uscite) AS uscite FROM ( "
            '**** entrate
            queryString = queryString & "SELECT YEAR(Scheda.Data) AS anno, MONTH(Scheda.Data) AS mese, Scheda.Data, ISNULL(Scheda.Dare, 0) AS Dare, ISNULL(derivedtbl_1.ivato, 0) AS costo, 0 AS uscite  FROM  Scheda LEFT OUTER JOIN (SELECT IDOrdine, SUM(ivato) AS ivato FROM Merce GROUP BY IDOrdine) AS derivedtbl_1 ON Scheda.IdRiga = derivedtbl_1.IDOrdine WHERE (Scheda.IDAz = " & IDAz & ") AND (Scheda.Operazione = 1) UNION "
            '**** uscite generali
            queryString = queryString & "SELECT YEAR(Fatture.Data) AS anno, MONTH(Fatture.Data) AS mese, Fatture.Data, 0 AS dare, 0 AS costo, { fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) } AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (LEFT(Fatture.bila, 4) = '    ' OR LEFT(Fatture.bila, 4) IS NULL) UNION "
            
            
            '**** uscite anno
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 1 AS mese,'01/01/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 12 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/01/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'a1') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 2 AS mese,'01/02/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 12 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/02/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'a1') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 3 AS mese,'01/03/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 12 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/03/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'a1') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 4 AS mese,'01/04/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 12 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/04/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'a1') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 5 AS mese,'01/05/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 12 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/05/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'a1') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 6 AS mese,'01/06/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 12 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/06/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'a1') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 7 AS mese,'01/07/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 12 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/07/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'a1') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 8 AS mese,'01/08/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 12 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/08/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'a1') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 9 AS mese,'01/09/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 12 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/09/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'a1') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 10 AS mese,'01/10/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 12 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/10/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'a1') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 11 AS mese,'01/11/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 12 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/11/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'a1') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 12 AS mese,'01/12/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 12 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/12/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'a1') UNION "
            '**** uscite semestre
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 1 AS mese,'01/01/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 6 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/01/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 's1') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 2 AS mese,'01/02/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 6 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/02/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 's1') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 3 AS mese,'01/03/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 6 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/03/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 's1') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 4 AS mese,'01/04/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 6 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/04/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 's1') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 5 AS mese,'01/05/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 6 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/05/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 's1') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 6 AS mese,'01/06/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 6 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/06/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 's1') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 7 AS mese,'01/07/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 6 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/07/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 's2') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 8 AS mese,'01/08/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 6 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/08/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 's2') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 9 AS mese,'01/09/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 6 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/09/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 's2') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 10 AS mese,'01/10/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 6 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/10/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 's2') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 11 AS mese,'01/11/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 6 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/11/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 's2') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 12 AS mese,'01/12/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 6 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/12/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 's2') UNION "
            '**** uscite quadrimestre
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 1 AS mese,'01/01/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 4 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/01/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'q1') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 2 AS mese,'01/02/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 4 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/02/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'q1') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 3 AS mese,'01/03/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 4 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/03/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'q1') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 4 AS mese,'01/04/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 4 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/04/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'q1') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 5 AS mese,'01/05/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 4 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/05/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'q2') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 6 AS mese,'01/06/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 4 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/06/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'q2') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 7 AS mese,'01/07/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 4 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/07/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'q2') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 8 AS mese,'01/08/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 4 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/08/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'q2') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 9 AS mese,'01/09/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 4 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/09/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'q3') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 10 AS mese,'01/10/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 4 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/10/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'q3') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 11 AS mese,'01/11/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 4 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/11/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'q3') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 12 AS mese,'01/12/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 4 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/12/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'q3') UNION "
            '**** uscite trimestre
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 1 AS mese,'01/01/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 3 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/01/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 't1') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 2 AS mese,'01/02/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 3 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/02/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 't1') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 3 AS mese,'01/03/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 3 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/03/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 't1') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 4 AS mese,'01/04/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 3 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/04/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 't2') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 5 AS mese,'01/05/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 3 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/05/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 't2') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 6 AS mese,'01/06/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 3 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/06/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 't2') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 7 AS mese,'01/07/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 3 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/07/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 't3') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 8 AS mese,'01/08/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 3 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/08/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 't3') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 9 AS mese,'01/09/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 3 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/09/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 't3') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 10 AS mese,'01/10/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 3 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/10/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 't4') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 11 AS mese,'01/11/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 3 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/11/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 't4') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 12 AS mese,'01/12/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 3 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/12/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 't4') UNION "
            '**** uscite bimestre
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 1 AS mese,'01/01/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 2 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/01/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'b1') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 2 AS mese,'01/02/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 2 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/02/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'b1') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 3 AS mese,'01/03/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 2 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/03/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'b2') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 4 AS mese,'01/04/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 2 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/04/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'b2') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 5 AS mese,'01/05/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 2 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/05/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'b3') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 6 AS mese,'01/06/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 2 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/06/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'b3') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 7 AS mese,'01/07/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 2 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/07/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'b4') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 8 AS mese,'01/08/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 2 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/08/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'b4') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 9 AS mese,'01/09/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 2 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/09/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'b5') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 10 AS mese,'01/10/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 2 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/10/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'b5') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 11 AS mese,'01/11/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 2 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/11/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'b6') UNION "
            queryString = queryString & "SELECT LEFT(Fatture.bila, 4) AS anno, 12 AS mese,'01/12/' + LEFT(Fatture.bila, 4) AS data, 0 AS dare, 0 AS costo, ({ fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1.ivato, 0) }) / 2 AS uscite FROM Fatture LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato FROM Merce GROUP BY IDFat) AS derivedtbl_1 ON Fatture.IDMastro = derivedtbl_1.IDFat WHERE (Fatture.IDAz = " & IDAz & ") AND (CAST('01/12/' + LEFT(Fatture.bila, 4) AS datetime) BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') AND  (SUBSTRING(Fatture.bila, 5, 2) = 'b6')  "
            'queryString = queryString & ") AS derivedtbl_4 GROUP BY anno, mese ORDER BY anno, mese"
            queryStringfine = ") AS derivedtbl_1 WHERE (Data BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') GROUP BY anno, mese ORDER BY anno, mese "
           
            

            
            
            Dim queryStringbind As String = queryStringini & queryString & queryStringfine
            
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryStringbind, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                RPreport3.DataSource = reader
                RPreport3.DataBind()
            End Using
        
            Dim queryStringbsum As String = "SELECT ISNULL(SUM(dare), 0) AS dare, ISNULL(SUM(costo), 0) AS costo, ISNULL(SUM(uscite), 0) AS uscite FROM ( " & queryString & ") AS derivedtbl_1 WHERE (Data BETWEEN '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "')  "
            Dim vTOTentrate As Single = 0
            Dim vTOTuscite As Single = 0
            Dim vTOTsaldo As Single = 0
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryStringbsum, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                Try
                    While reader.Read()
                        vTOTentrate = CSng(reader("dare")) - CSng(reader("costo"))
                        vTOTuscite = CSng(reader("uscite"))
                        vTOTsaldo = CSng(reader("dare")) - CSng(reader("costo")) - CSng(reader("uscite"))
                        CType(FindControl("LBtotentrate"), Label).Text = String.Format("{0:N}", vTOTentrate)
                        CType(FindControl("LBtotuscite"), Label).Text = String.Format("{0:N}", vTOTuscite)
                        CType(FindControl("LBtotsaldo2"), Label).Text = String.Format("{0:N}", vTOTsaldo)

                    End While
                Finally
                    reader.Close()
                End Try
            End Using
            Dim mesesel As String = Trim("" & Request.QueryString("mesesel"))
            If mesesel <> "" Then
                Dim annosel As String = Trim("" & Request.QueryString("annosel"))
                
                queryString = "SELECT Genere, SUM(simporto) AS SImpnoiv, SUM(sivato) AS SImporto FROM (SELECT YEAR(Fatture.Data) AS anno, MONTH(Fatture.Data) AS mese, Fatture.Data, { fn IFNULL(Fatture.Impnoiv, 0) } - { fn IFNULL(derivedtbl_1_1.Importo, 0) } AS sivato, { fn IFNULL(Fatture.Importo, 0) } - { fn IFNULL(derivedtbl_1_1.ivato, 0) } AS simporto, FatGenere.Genere FROM Fatture LEFT OUTER JOIN FatGenere ON Fatture.Genere = FatGenere.IdFatGenere LEFT OUTER JOIN (SELECT IDFat, SUM(ivato) AS ivato, SUM(Importo) AS Importo FROM Merce GROUP BY IDFat) AS derivedtbl_1_1 ON Fatture.IDMastro = derivedtbl_1_1.IDFat WHERE (Fatture.IDAz = 1) AND (LEFT(Fatture.bila, 4) = '    ' OR LEFT(Fatture.bila, 4) IS NULL)) AS derivedtbl_1 WHERE (mese = " & mesesel & ") AND (anno = " & annosel & ") GROUP BY Genere"
                LBsql.Text = queryString
                Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                    Dim command As New SqlCommand(queryString, connection)
                    connection.Open()
                    Dim reader As SqlDataReader = command.ExecuteReader()
                    RPreport2.DataSource = reader
                    RPreport2.DataBind()
                End Using
            End If
            '********* grafici
            
            Dim GRannoini As Integer = 1980
            Dim GRmeseini As Integer = 1
            'queryString = "SELECT MIN(Data) AS mindata FROM (SELECT Data FROM Fatture UNION SELECT Data FROM Scheda) AS derivedtbl_1"
            'queryString = "SELECT MIN(anno) AS minanno, MIN(mese) AS minmese FROM (" & queryStringbind & ") AS derivedtbl_1"
            'Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            'Dim command As New SqlCommand(queryString, connection)
            'connection.Open()
            'Dim reader As SqlDataReader = command.ExecuteReader()
            'Try
            ' While reader.Read()
            'GRmeseini = CInt("0" & reader("minmese"))
            'GRannoini = CInt("0" & reader("minanno"))
            'End While
            'Finally
            ' reader.Close()
            'End Try
            'End Using
            
            
            Dim maxgrvalue As Long = 10000
            Dim grmese As Integer = 1
            Dim stringchls As String = "2"
            Dim strinanni As String = ""
            Dim granno As Integer = 0
            'Dim passwhi As Boolean = True

            Dim stringgraph As String = "//chart.googleapis.com/chart?chxl=0:|Gen|Feb|Mar|Apr|Mag|Giu|Lug|Ago|Set|Ott|Nov|Dic|1:|Mesi|3:|Low|High&chxr=0,5,100|2,0,100000&chxs=1,676767,10.5,0,l,676767&chxt=x,x,y,y&chs=700x380&cht=lxy&chco=ff0000,0090ff,1db000,373737,ffff00,db4aff,31a142,bc424b,ffcc00,66ff66&chd=t:-1|"

            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryStringbind, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                Try
                    While reader.Read()
                        If CInt(reader("anno")) > granno Then
                            granno = CInt(reader("anno"))
                            If strinanni <> "" Then
                                strinanni = strinanni & "|"
                            End If
                            strinanni = strinanni & CInt(reader("anno"))
                        End If
                        
                        
                        If grmese = 13 Then
                            grmese = 1
                        End If
                        Do While CInt(reader("mese")) <> grmese And grmese < 13
                            stringgraph = stringgraph & "0,"
                            grmese = grmese + 1
                        Loop
                        If CInt(reader("mese")) = grmese Then
                            stringgraph = stringgraph & Replace(((CSng(reader("dare")) - CSng(reader("costo")) - CSng(reader("uscite"))) * 100 / maxgrvalue) & "", ",", ".")
                            
                            If CInt(reader("mese")) = 12 Then
                                stringgraph = stringgraph & "|-1|"
                                stringchls = stringchls & "|1"
                            Else
                                stringgraph = stringgraph & ","
                            End If
              
                        End If
                        grmese = grmese + 1
                    End While
                Finally
                    reader.Close()
                End Try
            End Using
            If grmese < 13 Then
                For ff = grmese To 12
                    stringgraph = stringgraph & "0,"
                Next

            End If
            If Right(stringgraph, 1) = "," Then
                stringgraph = Left(stringgraph, Len(stringgraph) - 1)
            End If
            If Right(stringgraph, 4) = "|-1|" Then
                stringgraph = Left(stringgraph, Len(stringgraph) - 4)
            End If

            stringgraph = stringgraph & "&chdl=" & strinanni & "&chg=9,10&chls=" & stringchls & "&chma=40,20,20,30&chtt=grafico"
            'imgraph.ImageUrl = "//chart.googleapis.com/chart?chxl=0:|Gen|Feb|Mar|Apr|Mag|Giu|Lug|Ago|Set|Ott|Nov|Dic|1:|Mesi|3:|Low|High&chxr=0,-5,100|1,0,0|2,0,100000&chxs=0,676767,11.5,-0.5,l,676767|1,676767,7.5,0,l,676767|2,676767,9.5,0.5,lt,676767|3,676767,11.5,-0.5,lt,676767&chxt=x,x,y,y&chs=700x380&cht=lc&chco=FF0000,0000FF&chd=t:-1|67,46.025,32.888,30.131,20.225,18.384,20.053,21.696,25.33,32.547,32.435,34.637|-1|59.606,66.967,68.175,68.172,61.517,65.905,62.044,72.461,82.127,82.675,77.448,68.978&chdl=2000|2001&chg=9,10&chls=2|1&chma=40,20,20,35|10&chtt=Grafico+1"
            
            'imgraph.ImageUrl = "//chart.googleapis.com/chart?chxl=0:|Gen|Feb|Mar|Apr|Mag|Giu|Lug|Ago|Set|Ott|Nov|Dic|1:|Mesi|3:|Low|High&chxr=0,5,100|2,0,100000&chxs=1,676767,10.5,0,l,676767&chxt=x,x,y,y&chs=700x380&cht=lxy&chco=ff0000,0090ff,1db000,373737,ffff00,db4aff,31a142,bc424b,ffcc00,66ff66&chd=t:-1|74.315,68.918,77.77,74.27,65.537,71.339,76.304,66.077,61.997,61.654,41.352,37.559|-1|59.606,66.967,68.175,68.172,61.517,65.905,10.044,72.461,82.127,82.675,77.448,68.978&chdl=2000|2001&chg=9,10&chls=2|1&chma=40,20,20,30&chtt=grafico"
            imgraph.ImageUrl = stringgraph
            ' LB1.Text = stringgraph
            ' LB2.Text = "//chart.googleapis.com/chart?chxl=0:|Gen|Feb|Mar|Apr|Mag|Giu|Lug|Ago|Set|Ott|Nov|Dic|1:|Mesi|3:|Low|High&chxr=0,5,100|2,0,100000&chxs=1,676767,10.5,0,l,676767&chxt=x,x,y,y&chs=700x380&cht=lxy&chco=ff0000,0090ff,1db000,373737,ffff00,db4aff,31a142,bc424b,ffcc00,66ff66&chd=t:-1|74.315,68.918,77.77,74.27,65.537,71.339,76.304,66.077,61.997,61.654,41.352,37.559|-1|59.606,66.967,68.175,68.172,61.517,65.905,10.044,72.461,82.127,82.675,77.448,68.978&chdl=" & strinanni & "&chg=9,10&chls=2|1&chma=40,20,20,30&chtt=grafico"
          
        Else
        
        
        
        
        
        
            Select Case ordinamento
                Case 1
                    filtxt = filtxt & " ORDER BY YEAR(Scheda.Data), MONTH(Scheda.Data) "
                Case 2
                    filtxt = filtxt & " ORDER BY YEAR(Scheda.Data), MONTH(Scheda.Data) DESC "
                Case 3
                    filtxt = filtxt & " ORDER BY SUM(Scheda.Dare) "
                Case 4
                    filtxt = filtxt & " ORDER BY SUM(Scheda.Dare) DESC "
            End Select
            Dim queryStringTOT1 As String = ""
            Dim queryStringTOT2 As String = ""
            queryString = "SELECT ISNULL(SUM(Scheda.impnoiv), 0) AS Simpnoiv, ISNULL(SUM(Scheda.Dare), 0) AS Sdare, MONTH(Scheda.Data) AS mese, YEAR(Scheda.Data) AS anno FROM Scheda INNER JOIN Anagrafico ON Scheda.IDCliente = Anagrafico.IDClienti WHERE  (Anagrafico.IDAz = " & IDAz & ") AND ((Scheda.Data) Between '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') GROUP BY MONTH(Scheda.Data), YEAR(Scheda.Data) " & filtxt
            queryStringTOT1 = "SELECT ISNULL(SUM(Scheda.impnoiv), 0) AS TOTSimpnoiv, ISNULL(SUM(Scheda.Dare), 0) AS TOTSdare FROM Scheda INNER JOIN Anagrafico ON Scheda.IDCliente = Anagrafico.IDClienti WHERE  (Anagrafico.IDAz = " & IDAz & ") AND ((Scheda.Data) Between '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') "
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                RPreport1.DataSource = reader
                RPreport1.DataBind()
            End Using
        
            queryString = "SELECT FatGenere.IdFatGenere, FatGenere.Genere, ISNULL(SUM(Fatture.Impnoiv), 0) AS SImpnoiv, ISNULL(SUM(Fatture.Importo), 0) AS SImporto FROM Fatture LEFT OUTER JOIN FatGenere ON Fatture.Genere = FatGenere.IdFatGenere WHERE (Fatture.IDAz = " & IDAz & ") AND ((Fatture.Data) Between '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') GROUP BY FatGenere.IdFatGenere, FatGenere.Genere "
            queryStringTOT2 = "SELECT SUM(Fatture.Impnoiv) AS TOTSimpnoiv, ISNULL(SUM(Fatture.Importo), 0) AS TOTSImporto FROM Fatture LEFT OUTER JOIN FatGenere ON Fatture.Genere = FatGenere.IdFatGenere WHERE (Fatture.IDAz = " & IDAz & ") AND ((Fatture.Data) Between '" & DateForSQL(dataini) & "' And '" & DateForSQL(datafine) & "') "
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                RPreport2.DataSource = reader
                RPreport2.DataBind()
            End Using
        
            '************ Totali
            '************ magazzino
        
            Dim vTOTSimpnoivusc As Single = 0
            Dim vTOTSImportousc As Single = 0
            Dim vTOTSimpnoivent As Single = 0
            Dim vTOTSdareent As Single = 0
            Dim vtotmaga As Single = 0
            queryString = "SELECT ISNull(SUM(Importo),0) AS totmaga FROM Merce WHERE (IDAz = " & IDAz & ") AND (Posizione = 0)"
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                Try
                    While reader.Read()
                        vtotmaga = CSng(reader("totmaga"))
                        CType(FindControl("LBtotnoivamaga"), Label).Text = String.Format("{0:N}", vtotmaga)
                        CType(FindControl("LBtotivamaga"), Label).Text = String.Format("{0:N}", Math.Round((vtotmaga * 0.21) * 100) / 100)
                        CType(FindControl("LBtotmaga"), Label).Text = String.Format("{0:N}", Math.Round((vtotmaga * 1.21) * 100) / 100)

                    End While
                Finally
                    reader.Close()
                End Try
            End Using
        

            queryString = queryStringTOT1
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                Try
                    While reader.Read()
                        vTOTSimpnoivent = CSng(reader("TOTSimpnoiv"))
                        vTOTSdareent = CSng(reader("TOTSdare"))
                        CType(FindControl("LBtotnoivaent"), Label).Text = String.Format("{0:N}", vTOTSimpnoivent)
                        CType(FindControl("LBtotent"), Label).Text = String.Format("{0:N}", vTOTSdareent)
                        CType(FindControl("LBtotivaent"), Label).Text = String.Format("{0:N}", Math.Round((vTOTSdareent - vTOTSimpnoivent) * 100) / 100)
                    End While
                Finally
                    reader.Close()
                End Try
            End Using
        
            queryString = queryStringTOT2
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                Try
                    While reader.Read()
                        vTOTSimpnoivusc = CSng(reader("TOTSimpnoiv"))
                        vTOTSImportousc = CSng(reader("TOTSImporto"))
                        CType(FindControl("LBtotnoivausc"), Label).Text = String.Format("{0:N}", vTOTSimpnoivusc)
                        CType(FindControl("LBtotusc"), Label).Text = String.Format("{0:N}", vTOTSImportousc)
                        CType(FindControl("LBtotivausc"), Label).Text = String.Format("{0:N}", Math.Round((vTOTSImportousc - vTOTSimpnoivusc) * 100) / 100)
                    End While
                Finally
                    reader.Close()
                End Try
            End Using
            CType(FindControl("LBtotnoivatot"), Label).Text = String.Format("{0:N}", vTOTSimpnoivent - vTOTSimpnoivusc)
            CType(FindControl("LBtottot"), Label).Text = String.Format("{0:N}", vTOTSdareent - vTOTSImportousc)
            CType(FindControl("LBtotivatot"), Label).Text = String.Format("{0:N}", (vTOTSdareent - vTOTSImportousc) - (vTOTSimpnoivent - vTOTSimpnoivusc))
        
            CType(FindControl("LBtotnoivasaldo"), Label).Text = String.Format("{0:N}", vTOTSimpnoivent - vTOTSimpnoivusc + vtotmaga)
        
            CType(FindControl("LBtotivasaldo"), Label).Text = String.Format("{0:N}", (vTOTSdareent - vTOTSImportousc) - (vTOTSimpnoivent - vTOTSimpnoivusc) + (vtotmaga * 0.21))
            CType(FindControl("LBtotsaldo"), Label).Text = String.Format("{0:N}", vTOTSdareent - vTOTSImportousc + (vtotmaga * 1.21))
        
            imgraph.ImageUrl = "//chart.googleapis.com/chart?chxl=0:|Gen|Feb|Mar|Apr|Mag|Giu|Lug|Ago|Set|Ott|Nov|Dic|1:|Mesi|3:|Low|High&chxr=0,-5,100|1,0,0|2,0,100000&chxs=0,676767,11.5,-0.5,l,676767|1,676767,7.5,0,l,676767|2,676767,9.5,0.5,lt,676767|3,676767,11.5,-0.5,lt,676767&chxt=x,x,y,y&chs=700x380&cht=lc&chco=FF0000,0000FF&chd=s:cEAELFJHHHKU,okjAifhgdaXU&chdl=2000|2001&chg=9,10&chls=2|1&chma=40,20,20,35|10&chtt=Grafico+1"
            
        End If
        
        
        
    End Sub

    Sub it_RPreport1(Sender As Object, e As RepeaterItemEventArgs)
        If (e.Item.ItemType = ListItemType.Item) Or (e.Item.ItemType = ListItemType.AlternatingItem) Then
            Dim txdescri As String = "Entr. mese/anno: " & DataBinder.Eval(e.Item.DataItem, "mese").ToString & "/" & DataBinder.Eval(e.Item.DataItem, "anno").ToString
            Dim txdata As String = DataBinder.Eval(e.Item.DataItem, "mese").ToString & "/" & DataBinder.Eval(e.Item.DataItem, "anno").ToString
            CType(e.Item.FindControl("LbData"), Label).Text = txdata
            CType(e.Item.FindControl("LbDescrizione"), Label).Text = txdescri
          
            CType(e.Item.FindControl("Lbimpo"), Label).Text = String.Format("{0:N}", CSng(DataBinder.Eval(e.Item.DataItem, "Simpnoiv")))
            CType(e.Item.FindControl("Lbivato"), Label).Text = String.Format("{0:N}", CSng(DataBinder.Eval(e.Item.DataItem, "Sdare")))

            
        End If
        
    End Sub
    Sub it_RPreport2(Sender As Object, e As RepeaterItemEventArgs)
        If (e.Item.ItemType = ListItemType.Item) Or (e.Item.ItemType = ListItemType.AlternatingItem) Then

            CType(e.Item.FindControl("LbDescrizione2"), Label).Text = DataBinder.Eval(e.Item.DataItem, "Genere").ToString
          
            CType(e.Item.FindControl("Lbimpo2"), Label).Text = String.Format("{0:N}", CSng(DataBinder.Eval(e.Item.DataItem, "SImpnoiv")))
            CType(e.Item.FindControl("Lbivato2"), Label).Text = String.Format("{0:N}", CSng(DataBinder.Eval(e.Item.DataItem, "SImporto")))

            
        End If
        
    End Sub
    Sub it_RPreport3(Sender As Object, e As RepeaterItemEventArgs)
        If (e.Item.ItemType = ListItemType.Item) Or (e.Item.ItemType = ListItemType.AlternatingItem) Then

            CType(e.Item.FindControl("LbDescrizione2"), Label).Text = "mese : " & DataBinder.Eval(e.Item.DataItem, "mese").ToString & "/" & DataBinder.Eval(e.Item.DataItem, "anno").ToString
          
            CType(e.Item.FindControl("Lbentrate"), Label).Text = String.Format("{0:N}", CSng(DataBinder.Eval(e.Item.DataItem, "dare")) - CSng(DataBinder.Eval(e.Item.DataItem, "costo")))
            CType(e.Item.FindControl("Lbuscite"), Label).Text = String.Format("{0:N}", CSng(DataBinder.Eval(e.Item.DataItem, "uscite")))
            'CType(e.Item.FindControl("Lbsaldo"), Label).Text = String.Format("{0:N}", CSng(DataBinder.Eval(e.Item.DataItem, "entrate")) - CSng(DataBinder.Eval(e.Item.DataItem, "uscite")))
            CType(e.Item.FindControl("Lbsaldo"), Label).Text = String.Format("{0:N}", CSng(DataBinder.Eval(e.Item.DataItem, "dare")) - CSng(DataBinder.Eval(e.Item.DataItem, "costo")) - CSng(DataBinder.Eval(e.Item.DataItem, "uscite")))

            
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

        if (getUrlVar('mesesel') != '') {
            expadiv(1, $('#or2<%= request.querystring("mesesel") %><%= request.querystring("annosel") %>'));
        };


    });

    function expadiv(clk, oj) {
        if (ojsele != "") {
            $(ojsele).removeClass('gridaavsel');
        };
        ojsele = oj;
        $(ojsele).addClass('gridaavsel');
    }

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
                    SAGWEB <span class="style1" style="font-size: small">ver 3.0</span> - Report Bilancio generale
                </h1>
            </div>
        </div>

        <div class="main">

        <div id="divmagafiltri" style="border: 1px solid #C0C0C0; position: absolute; width: 160px; top: 155px; height: 287px">Filtro
            <div class="DVTXimpu" style="top:20px; left:0px; width:155px;" >Data inizio<div class="DVTXimpusub" style="left:60px;"><asp:TextBox ID="TXDataini" runat="server" Text="" MaxLength="8" Width="70"></asp:TextBox></div></div>
            <div class="DVTXimpu" style="top:40px; left:0px; width:155px;" >Data fine<div class="DVTXimpusub" style="left:60px;"><asp:TextBox ID="TXDatafine" runat="server" Text="" MaxLength="8" Width="70"></asp:TextBox></div></div>
            <div class="DVTXimpu" style="top:60px; left:0px; width:155px; height:40px;" >Ordinamento&nbsp;<div class="DVTXimpusub" style="top:20px; left:0px;">
                <asp:DropDownList ID="CBordinamento" runat="server"  AppendDataBoundItems="True">
                    <asp:ListItem Text="Data (Cresc.)" Value="1"></asp:ListItem>
                    <asp:ListItem Text="Data (Decr.)" Value="2"></asp:ListItem>
                    <asp:ListItem Text="Importo (Cresc.)" Value="3"></asp:ListItem>
                    <asp:ListItem Text="Importo (Decr.)" Value="4"></asp:ListItem>

                </asp:DropDownList>
             </div></div>
            <div class="DVTXimpu" style="top:100px; left:0px; width:155px; height:40px;" >Tipo bilancio&nbsp;<div class="DVTXimpusub" style="top:20px; left:0px;">
                <asp:DropDownList ID="CBbilatipo" runat="server"  AppendDataBoundItems="True">
                    <asp:ListItem Text="Normale" Value="1"></asp:ListItem>
                    <asp:ListItem Text="Avanzato" Value="2"></asp:ListItem>

                </asp:DropDownList>
             </div></div>
            <div style="top:145px; left:0px; width:155px; position: absolute;" >
                <div class="tastocartella"  onclick="location.href = 'repbilancino.aspx?dataini=' + $('#TXDataini').val() + '&datafine='+ $('#TXDatafine').val() + '&ordinamento='+ $('#CBordinamento').val() + '&bilatipo='+ $('#CBbilatipo').val()">Applica</div>
            </div>

        </div>
        <%If Request.QueryString("bilatipo") = "2" Then%>
        <div id="div1" style="border: 1px solid #C0C0C0; position: absolute; width: 950px; top: 450px; height: 105px">
        <div class="DVTXimpu" style="top:0px; left:0px; width:205px;" >Tot.Entrate<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBtotentrate" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
        <div class="DVTXimpu" style="top:20px; left:0px; width:205px;" >Tot.Uscite<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBtotuscite" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
        <div class="DVTXimpu" style="top:40px; left:0px; width:205px;" >Saldo<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBtotsaldo2" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
        
        <div style="border: 1px solid #808080; top:0px; left:630px; width:305px; position: absolute; height: 30px; cursor: pointer;" onclick=" $('#divgraph1').css('display','block');"><img src="images/icograph.jpg" alt="Apri Grafico" /><div class="DVTXimpusub" style="top:0px; left:45px; width:205px; text-align: left;">Grafico</div></div>


        </div>
        <%Else%>
        <div id="divtotali" style="border: 1px solid #C0C0C0; position: absolute; width: 950px; top: 450px; height: 105px">
        <div class="DVTXimpu" style="top:0px; left:0px; width:205px;" >Tot.Imponib.Entrate<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBtotnoivaent" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
        <div class="DVTXimpu" style="top:20px; left:0px; width:205px;" >Tot.Imponib.Uscite<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBtotnoivausc" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
        <div class="DVTXimpu" style="top:40px; left:0px; width:205px;" >Totale Imponibile<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBtotnoivatot" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
        <div class="DVTXimpu" style="top:60px; left:0px; width:205px;" >Imponibile magaz<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBtotnoivamaga" runat="server" Text="0,00" ForeColor="#006600"></asp:Label></div></div>
        <div class="DVTXimpu" style="top:80px; left:0px; width:205px;" >Imponibile saldo<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBtotnoivasaldo" runat="server" Text="0,00" ForeColor="#006600"></asp:Label></div></div>
        
        <div class="DVTXimpu" style="top:0px; left:210px; width:205px;" >Totale Iva Entrate<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBtotivaent" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
        <div class="DVTXimpu" style="top:20px; left:210px; width:205px;" >Totale Iva Uscite<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBtotivausc" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
        <div class="DVTXimpu" style="top:40px; left:210px; width:205px;" >Totale Iva<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBtotivatot" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
        <div class="DVTXimpu" style="top:60px; left:210px; width:205px;" >Iva Magazzino<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBtotivamaga" runat="server" Text="0,00" ForeColor="#006600"></asp:Label></div></div>
        <div class="DVTXimpu" style="top:80px; left:210px; width:205px;" >Iva saldo<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBtotivasaldo" runat="server" Text="0,00" ForeColor="#006600"></asp:Label></div></div>
        
        <div class="DVTXimpu" style="top:0px; left:420px; width:205px;" >Totale Entrate<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBtotent" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
        <div class="DVTXimpu" style="top:20px; left:420px; width:205px;" >Totale Uscite<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBtotusc" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
        <div class="DVTXimpu" style="top:40px; left:420px; width:205px;" >Totale<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBtottot" runat="server" Text="0,00" ForeColor="Black"></asp:Label></div></div>
        <div class="DVTXimpu" style="top:60px; left:420px; width:205px;" >Magazzino<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBtotmaga" runat="server" Text="0,00" ForeColor="#006600"></asp:Label></div></div>
        <div class="DVTXimpu" style="top:80px; left:420px; width:205px;" >Saldo<div class="DVTXimpusub" style="top:0px; left:0px; width:205px; text-align: right;">
            <asp:Label ID="LBtotsaldo" runat="server" Text="0,00" ForeColor="#006600"></asp:Label></div></div>
        
        <div style="border: 1px solid #808080; top:0px; left:630px; width:305px; position: absolute; height: 30px; cursor: pointer;" onclick=" $('#divgraph1').css('display','block');"><img src="images/icograph.jpg" alt="Apri Grafico" /><div class="DVTXimpusub" style="top:0px; left:45px; width:205px; text-align: left;">Grafico</div></div>

        </div>

        <%end if %>
        <div id="divreport1">
            
          
        <div id="Divordgri1" style="position:absolute; overflow: auto; top:0px; left:0px; width: 100%; height: 100%;">

        <%If Request.QueryString("bilatipo") = "2" Then%>
            <table cellpadding="3" cellspacing="0" border="1" width="100%" style="border-style:solid; border-width:1px; border-color:black">
                <tr>
                <td align="center">Descrizione</td>
                <td align="center" width="60">Entrate</td>
                <td align="center" width="60">Uscite</td>
                <td align="center" width="60">Saldo</td>
                </tr>
                <asp:Repeater ID="RPreport3" runat="server" OnItemDataBound="it_RPreport3"> 
                <ItemTemplate>
                    <tr id="or2<%# DataBinder.Eval(Container.DataItem, "mese") & DataBinder.Eval(Container.DataItem, "anno")%>" class="gridaav" style="font-size: small; cursor: pointer; " onclick="expadiv(1,$(this)); location.href = 'repbilancino.aspx?dataini=' + $('#TXDataini').val() + '&datafine='+ $('#TXDatafine').val() + '&ordinamento='+ $('#CBordinamento').val() + '&bilatipo='+ $('#CBbilatipo').val() + '&mesesel=<%# DataBinder.Eval(Container.DataItem, "mese") %>&annosel=<%# DataBinder.Eval(Container.DataItem, "anno")%>'">
                    <td ><asp:Label id="LbDescrizione2" Text='' Runat="server"/></td>
                    <td width="60" style="text-align: right"><asp:Label id="Lbentrate" Text='' Runat="server"/></td>
                    <td width="60" style="text-align: right"><asp:Label id="Lbuscite" Text='' Runat="server"/></td>
                    <td width="60" style="text-align: right"><asp:Label id="Lbsaldo" Text='' Runat="server"/></td>
                </tr>
 
                </ItemTemplate>
                </asp:Repeater>
            </table>
            
        <%Else%>




            <table cellpadding="3" cellspacing="0" border="1" width="100%" style="border-style:solid; border-width:1px; border-color:black">
                <tr>
                <td align="center" width="50">
                <%If Request.QueryString("ordinamento") = "1" Then%>
                <div style="float: left"><img src="images/fredw.gif" alt="ordina data crescente" /></div><div class="rpbilaordtit" onclick="location.href = 'repbilancino.aspx?dataini=' + $('#TXDataini').val() + '&datafine='+ $('#TXDatafine').val() + '&ordinamento=2&bilatipo='+ $('#CBbilatipo').val()">Data</div>
                <%ElseIf Request.QueryString("ordinamento") = "2" Then%>
                <div style="float: left"><img src="images/freup.gif" alt="ordina data decrescente" /></div><div class="rpbilaordtit" onclick="location.href = 'repbilancino.aspx?dataini=' + $('#TXDataini').val() + '&datafine='+ $('#TXDatafine').val() + '&bilatipo='+ $('#CBbilatipo').val()">Data</div>
                <%Else%>
                <div class="rpbilaordtit" onclick="location.href = 'repbilancino.aspx?dataini=' + $('#TXDataini').val() + '&datafine='+ $('#TXDatafine').val() + '&ordinamento=1&bilatipo='+ $('#CBbilatipo').val()">Data</div>
                <%End If%>
                </td>
                <td align="center">Descrizione</td>
                <%If Request.QueryString("ordinamento") = "3" Then%>
                <td align="center" width="60"><div style="float: left"><img src="images/fredw.gif" alt="ordina data crescente" /></div><div class="rpbilaordtit" onclick="location.href = 'repbilancino.aspx?dataini=' + $('#TXDataini').val() + '&datafine='+ $('#TXDatafine').val() + '&ordinamento=4&bilatipo='+ $('#CBbilatipo').val()">Imponib.</div></td>
                <td align="center" width="60"><div style="float: left"><img src="images/fredw.gif" alt="ordina data crescente" /></div><div class="rpbilaordtit" onclick="location.href = 'repbilancino.aspx?dataini=' + $('#TXDataini').val() + '&datafine='+ $('#TXDatafine').val() + '&ordinamento=4&bilatipo='+ $('#CBbilatipo').val()">Ivato</div></td>
                <%ElseIf Request.QueryString("ordinamento") = "4" Then%>
                <td align="center" width="60"><div style="float: left"><img src="images/freup.gif" alt="ordina data decrescente" /></div><div class="rpbilaordtit" onclick="location.href = 'repbilancino.aspx?dataini=' + $('#TXDataini').val() + '&datafine='+ $('#TXDatafine').val() + '&bilatipo='+ $('#CBbilatipo').val()">Imponib.</div></td>
                <td align="center" width="60"><div style="float: left"><img src="images/freup.gif" alt="ordina data decrescente" /></div><div class="rpbilaordtit" onclick="location.href = 'repbilancino.aspx?dataini=' + $('#TXDataini').val() + '&datafine='+ $('#TXDatafine').val() + '&bilatipo='+ $('#CBbilatipo').val()">Ivato</div></td>
                <%Else%>
                <td align="center" width="60"><div class="rpbilaordtit" onclick="location.href = 'repbilancino.aspx?dataini=' + $('#TXDataini').val() + '&datafine='+ $('#TXDatafine').val() + '&ordinamento=3&bilatipo='+ $('#CBbilatipo').val()">Imponib.</div></td>
                <td align="center" width="60"><div class="rpbilaordtit" onclick="location.href = 'repbilancino.aspx?dataini=' + $('#TXDataini').val() + '&datafine='+ $('#TXDatafine').val() + '&ordinamento=3&bilatipo='+ $('#CBbilatipo').val()">Ivato</div></td>
                <%End If%>
                

                </tr>
                <asp:Repeater ID="RPreport1" runat="server" OnItemDataBound="it_RPreport1"> 
                <ItemTemplate>
                    <tr id="or<%# DataBinder.Eval(Container.DataItem, "mese") & DataBinder.Eval(Container.DataItem, "anno")%>" class="gridaav" style="font-size: small; cursor: pointer; " onclick="expadiv(1,$(this));">
                    <td width="60" ><asp:Label id="LbData" Text='' Runat="server"/></td>
                    <td ><asp:Label id="LbDescrizione" Text='' Runat="server"/></td>
                    <td width="60" style="text-align: right"><asp:Label id="Lbimpo" Text='' Runat="server"/></td>
                    <td width="60" style="text-align: right"><asp:Label id="Lbivato" Text='' Runat="server"/></td>
                </tr>
 
                </ItemTemplate>
                </asp:Repeater>
            </table>
            
        <%End If%>
        </div>
        </div> 


        
        <div id="divreport2">
        <div id="Divordgri2" style="position:absolute; overflow: auto; top:0px; left:0px; width: 100%; height: 100%;">

            <table cellpadding="3" cellspacing="0" border="1" width="100%" style="border-style:solid; border-width:1px; border-color:black">
                <tr>
                <td align="center">Descrizione</td>
                <td align="center" width="60">Imponib.</td>
                <td align="center" width="60">Ivato</td>
                </tr>
                <asp:Repeater ID="RPreport2" runat="server" OnItemDataBound="it_RPreport2"> 
                <ItemTemplate>
                    <tr id="or<%# DataBinder.Eval(Container.DataItem, "genere") %>" class="gridaav" style="font-size: small; cursor: pointer; " onclick="expadiv(1,$(this));">
                    <td ><asp:Label id="LbDescrizione2" Text='' Runat="server"/></td>
                    <td width="60" style="text-align: right"><asp:Label id="Lbimpo2" Text='' Runat="server"/></td>
                    <td width="60" style="text-align: right"><asp:Label id="Lbivato2" Text='' Runat="server"/></td>
                </tr>
 
                </ItemTemplate>
                </asp:Repeater>
            </table>
                    <asp:Label runat="server" Text="" ID="LBsql"></asp:Label>
        </div>

        </div> 
        
        
        
        <div id="divgraph1" style="border: 1px solid #C0C0C0; position: absolute; width: 950px; top: 0px; height: 555px; display:none; background-color: #FFFFFF;">
        <div id="divgraph1sub" style="position: absolute; width: 930px; top: 0px; height: 555px;"><asp:Image ID="imgraph" runat="server" /></div>
        <div style="border: 1px solid #C0C0C0; position: absolute; width: 20px; top: 0px; right:0px; height: 20px; cursor: pointer; background-image: url('images/icoxclose.gif');" onclick="$('#divgraph1').css('display','none');"></div>
        <div id="div2" style="position: absolute; width: 930px; top: 400px; height: 100px;">
            <asp:Label ID="LB1" runat="server" Text="Label"></asp:Label><br /><asp:Label ID="LB2" runat="server" Text="Label"></asp:Label></div>
        </div>
            

        <!-- #INCLUDE FILE="zincmenu.inc" -->
        </div>
    </div>
    </form>
</body>
</html>
