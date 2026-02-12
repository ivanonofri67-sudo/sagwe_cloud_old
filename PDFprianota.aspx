<%@ Import Namespace="System.Data.Common" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SQLClient" %>
<%@ Import Namespace="System.IO" %>
<%@ Import Namespace="iTextSharp.text" %>
<%@ Import Namespace="iTextSharp.text.pdf" %>
<%@ Page Language="VB" Debug="true" %>


<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<script runat="server">
    

    Sub Page_Load(ByVal Sender As Object, ByVal E As EventArgs) Handles MyBase.Load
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
        Dim xxfina As String = ""
        Dim xxfina2 As String = ""
        queryString = "SELECT IDFinanziaria FROM Finanziarie WHERE (PrNo = 1)"
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            Try
                While reader.Read()
                    If xxfina <> "" Then
                        xxfina = xxfina & " OR "
                        xxfina2 = xxfina2 & " OR "
                    End If
                    xxfina = xxfina & "(IDFinanziaria = " & CLng("0" & reader("IDFinanziaria")) & ")"
                    xxfina2 = xxfina2 & "(Finanziamenti.IDFinanziaria = " & CLng("0" & reader("IDFinanziaria")) & ")"
                End While
            Finally
                reader.Close()

            End Try
        End Using
        If xxfina = "" Then
            xxfina = "(IDFinanziaria = 999)"
            xxfina2 = "(Finanziamenti.IDFinanziaria = 999)"
        End If
        
        Dim xxbanca As String = " AND "
        Dim xxbanca2 As String = " AND "
        Dim xxbanca3 As String = ""
        queryString = "SELECT IDBanca FROM Banca WHERE (PrNo = 1)"
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            Try
                While reader.Read()
                    If xxbanca <> " AND " Then
                        xxbanca = xxbanca & " OR "
                        xxbanca2 = xxbanca2 & " OR "
                        xxbanca3 = xxbanca3 & " OR "
                    End If
                    xxbanca = xxbanca & "(Banca.IDBanca = " & CLng("0" & reader("IDBanca")) & ")"
                    xxbanca2 = xxbanca2 & "(IDBanca = " & CLng("0" & reader("IDBanca")) & ")"
                    xxbanca3 = xxbanca3 & "(Banca1.IDBanca = " & CLng("0" & reader("IDBanca")) & ")"
                End While
            Finally
                reader.Close()

            End Try
        End Using
        If xxbanca3 = "" Then
            xxbanca = "AND (Banca.IDBanca = 999)"
            xxbanca2 = "AND (IDBanca = 999)"
            xxbanca3 = "(Banca1.IDBanca = 999)"
        End If
        Dim queryStringtotini As String = "SELECT COUNT(DescriPN) AS righe FROM ( "
        Dim queryStringini As String = ""
        Dim queryStringtotfine As String = ") AS derivedtbl_1 WHERE (DataPN BETWEEN '" & DateForSQL(dataini) & "' AND '" & DateForSQL(datafine) & "') "
        Dim queryStringfine As String = ""
        
        queryStringini = "SELECT DataPN, OpePN, DescriPN, ImpoPN, Impo2PN, Descri2PN, Descri3PN FROM ( "
        queryString = "SELECT ChiusureFiscali.DataChiu AS DataPN, 10 AS OpePN, 'Des' AS DescriPN, ChiusureFiscali.Rep1 + ChiusureFiscali.Rep2 + ChiusureFiscali.Rep3 + ChiusureFiscali.Rep4 AS ImpoPN, PrimaNotaSubQ_1.Impo AS Impo2PN, "
		
        queryString = queryString & "'Des' AS Descri2PN, 'Des' AS Descri3PN FROM ChiusureFiscali LEFT OUTER JOIN "
        queryString = queryString & "(SELECT IDFinanziamento AS Id, Data, SUM(Importo) AS Impo FROM Finanziamenti GROUP BY Data, IDFinanziaria, IDFinanziamento "
        queryString = queryString & "HAVING " & xxfina & ") AS PrimaNotaSubQ_1 ON ChiusureFiscali.DataChiu = PrimaNotaSubQ_1.Data "
        queryString = queryString & "UNION "
        queryString = queryString & "SELECT Finanziamenti.Data, 20 AS Expr1, Finanziarie.Finanziaria AS DescriPN, Finanziamenti.Importo AS ImpoPN, 0 AS Impo2PN, "
        queryString = queryString & "Anagrafico.Cognome AS Descri2PN, 'Des' AS Descri3PN FROM Anagrafico INNER JOIN Finanziamenti INNER JOIN "
        queryString = queryString & "Finanziarie ON Finanziamenti.IDFinanziaria = Finanziarie.IDFinanziaria ON Anagrafico.IDClienti = Finanziamenti.IDCliente "
        queryString = queryString & "WHERE (" & xxfina2 & ") "
        queryString = queryString & "GROUP BY Finanziamenti.Importo, Finanziamenti.Data, Finanziarie.Finanziaria, Anagrafico.Cognome "
        queryString = queryString & "UNION "
        queryString = queryString & "SELECT DaAv.Data AS DataPN, 30 AS OpePN, FatClie1.Intestazione AS DescriPN, DaAv.Avere AS ImpoPN, 0 AS Impo2PN, "
        queryString = queryString & "CAST(FatClie1.Numero AS varchar) AS Descri2PN, CAST(FatClie1.Data AS varchar) AS Descri3PN FROM FatClie1 INNER JOIN DaAv INNER JOIN "
        queryString = queryString & "RelFat ON DaAv.IDDaAv = RelFat.IDDaAv ON FatClie1.IDFat = RelFat.IDFat1 "
        queryString = queryString & "UNION "
        queryString = queryString & "SELECT Banca2.Data, 40 + Banca2.Operazione AS OpePN, Ditte.Ditta + N' : ' + Banca2.Descrizione AS DescriPN, Banca2.Importo AS ImpoPN, "
        queryString = queryString & "0 AS Impo2PN, Banca2.Numero AS Descri2PN, Banca.Banca AS Descri3PN FROM Banca2 "
        queryString = queryString & "INNER JOIN Ditte ON Banca2.IDDitta = Ditte.IDDitta INNER JOIN Banca ON Banca2.IDBanca = Banca.IDBanca "
        queryString = queryString & "WHERE ((Banca2.Estratto = 1) " & xxbanca & ") "
        queryString = queryString & "UNION "
        '	queryString=queryString & "SELECT Data AS DataPN, 50 AS OpePN, Banca AS DescriPN, SommaDiDare AS ImpoPN, SommaDiDare AS Impo2PN, 'Des' AS Descri2PN, "
        '	queryString=queryString & "'Des' AS Descri3PN FROM "
        '	queryString=queryString & "(SELECT     Banca1.Data, SUM(Banca1.Dare) AS SommaDiDare, Banca_1.Banca FROM Banca1 "
        '	queryString=queryString & "INNER JOIN Banca AS Banca_1 ON Banca1.IDBanca = Banca_1.IDBanca "
        '		queryString=queryString & "WHERE (Banca1.Operazione = 4) OR (Banca1.Operazione = 9) "
        '	queryString=queryString & "GROUP BY Banca1.Data, Banca_1.Banca, Banca1.IDBanca "
        '		queryString=queryString & "HAVING " & xxbanca3 & ") AS PrimaNotaSubQ2 "
        queryString = queryString & "SELECT Data AS DataPN, 50 AS OpePN, Banca AS DescriPN, SommaDiDare AS ImpoPN, SommaDiDare AS Impo2PN, 'Des' AS Descri2PN, "
        queryString = queryString & "'Des' AS Descri3PN FROM "
        queryString = queryString & "(SELECT Banca1.Data, SUM(Banca1.Dare) AS SommaDiDare, Banca.Banca FROM Banca1 "
        queryString = queryString & "INNER JOIN Banca ON Banca1.IDBanca = Banca.IDBanca "
        queryString = queryString & "WHERE (Banca1.Operazione = 4) OR (Banca1.Operazione = 9) "
        queryString = queryString & "GROUP BY Banca1.Data, Banca.Banca, Banca1.IDBanca "
        queryString = queryString & "HAVING " & xxbanca3 & ") AS PrimaNotaSubQ2 "
        queryString = queryString & "UNION "
        queryString = queryString & "SELECT Data AS DataPN, 60 AS OpePN, 'Pos' AS DescriPN, Dare AS ImpoPN, 0 AS Impo2PN, 'Des' AS Descri2PN, 'Des' AS Descri3PN "
        queryString = queryString & "FROM Banca1 "
        queryString = queryString & "WHERE ((Operazione = 7) " & xxbanca2 & ") "
        queryString = queryString & "UNION "
        queryString = queryString & "SELECT Data AS DataPN, 70 AS OpePN, 'Prelievo' AS DescriPN, Avere AS ImpoPN, 0 AS Impo2PN, 'Des' AS Descri2PN, 'Des' AS Descri3PN "
        queryString = queryString & "FROM Banca1 "
        queryString = queryString & "WHERE ((Operazione = 5) " & xxbanca2 & ") "
        queryString = queryString & "UNION "
        queryString = queryString & "SELECT Data AS DataPN, 80 AS OpePN, Descrizione AS DescriPN, Dare AS ImpoPN, Avere AS Impo2PN, 'Des' AS Descri2PN, 'Des' AS Descri3PN "
        queryString = queryString & "FROM Banca1 "
        queryString = queryString & "WHERE ((Operazione = 11) " & xxbanca2 & ") "
		
        queryStringfine = ") AS PrimaNota "
        queryStringfine = queryStringfine & "WHERE (DataPN BETWEEN '" & DateForSQL(dataini) & "' AND '" & DateForSQL(datafine) & "') "
        queryStringfine = queryStringfine & "ORDER BY DataPN "
        
        
        
        
        
        Dim xrighe As Integer = 0
        
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryStringtotini & queryString & queryStringtotfine, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            Try
                While reader.Read()
                    xrighe = reader("righe")
                End While
            Finally
                reader.Close()
            End Try
        End Using

        
        
        
        Dim xpagitot As Integer = Fix(xrighe / 20) + 1
        Dim FS As New MemoryStream
        Dim Doc As New Document(PageSize.LETTER)
        Dim Writer = PdfWriter.GetInstance(Doc, FS)
        Doc.Open()

        Dim logo As iTextSharp.text.Image = iTextSharp.text.Image.GetInstance(Server.MapPath("~/images/LO_id" & IDAz & ".jpg"))
        logo.SetAbsolutePosition(30, 630)
        logo.ScaleAbsolute(230, 115)

        Dim cb As PdfContentByte = Writer.DirectContent
        Dim bfTit As BaseFont = BaseFont.CreateFont(BaseFont.TIMES_ITALIC, BaseFont.CP1252, BaseFont.NOT_EMBEDDED)
        Dim bf As BaseFont = BaseFont.CreateFont(BaseFont.HELVETICA, BaseFont.CP1252, BaseFont.NOT_EMBEDDED)
        Dim visrig As Integer = 1
        Dim contpag As Integer = 1
        While xpagitot >= contpag
            Doc.NewPage()
            Doc.Add(logo)
            cb.Rectangle(320.0F, 725.0F, 250.0F, 15.0F)
            
            cb.Rectangle(30.0F, 600.0F, 50.0F, 30.0F)
            cb.Rectangle(80.0F, 600.0F, 250.0F, 30.0F)
            cb.Rectangle(330.0F, 600.0F, 60.0F, 30.0F)
            cb.Rectangle(390.0F, 600.0F, 60.0F, 30.0F)
            cb.Rectangle(450.0F, 600.0F, 60.0F, 30.0F)
            cb.Rectangle(510.0F, 600.0F, 60.0F, 30.0F)
            
            cb.SetGrayFill(0.8F)
            cb.FillStroke()
            cb.Rectangle(320.0F, 635.0F, 250.0F, 90.0F)
            cb.SetGrayFill(1.0F)
            cb.FillStroke()
            
            
            cb.BeginText()
            cb.SetColorFill(iTextSharp.text.Color.BLACK)
            cb.SetFontAndSize(bfTit, 11)
            cb.ShowTextAligned(0, "Prima Nota", 325.0F, 729.0F, 0)
            cb.ShowTextAligned(1, "Data", 55.0F, 618.0F, 0)
            cb.ShowTextAligned(1, "Descrizione", 205.0F, 618.0F, 0)
            cb.ShowTextAligned(1, "Entrate", 360.0F, 618.0F, 0)
            cb.ShowTextAligned(1, "Cassa", 360.0F, 605.0F, 0)
            cb.ShowTextAligned(1, "Uscite", 420.0F, 618.0F, 0)
            cb.ShowTextAligned(1, "Cassa", 420.0F, 605.0F, 0)
            cb.ShowTextAligned(1, "Entrate", 480.0F, 618.0F, 0)
            cb.ShowTextAligned(1, "Banca", 480.0F, 605.0F, 0)
            cb.ShowTextAligned(1, "Uscite", 540.0F, 618.0F, 0)
            cb.ShowTextAligned(1, "Banca", 540.0F, 605.0F, 0)
            cb.SetFontAndSize(bf, 11)
            cb.ShowTextAligned(0, "periodo di riferimento", 325.0F, 690.0F, 0)
            cb.ShowTextAligned(0, "dal " & dataini, 325.0F, 670.0F, 0)
            cb.ShowTextAligned(0, "al " & datafine, 325.0F, 650.0F, 0)
            cb.EndText()
            
            cb.SetColorFill(iTextSharp.text.Color.BLACK)
            cb.SetFontAndSize(bf, 11)
            
            Dim xData As String = ""
            Dim xDescri As String = ""
            Dim xEntcassa As Single = 0
            Dim xUsccassa As Single = 0
            Dim xEntbanca As Single = 0
            Dim xUscbanca As Single = 0
            Dim visrigpag As Integer = 1
            Dim visrigrec As Integer = 1
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryStringini & queryString & queryStringfine, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                Try
                    While reader.Read() And visrig <= (13 * contpag)
                        If visrigrec > (13 * (contpag - 1)) Then
                            Dim vDescriPN As String = ""
                            Dim DataPN As Date = reader("DataPN").toShortDateString()
                            Dim OpePN As Integer = CLng("0" & reader("OpePN"))
                            Dim DescriPN As String = reader("DescriPN").ToString
                            Dim ImpoPN As Single = CSng("0" & reader("ImpoPN"))
                            Dim Impo2PN As Single = CSng("0" & reader("Impo2PN"))
                            Dim Descri2PN As String = reader("Descri2PN").ToString
                            Dim Descri3PN As String = reader("Descri3PN").ToString
                            If OpePN = 10 Then
                                xData = DataPN
                                vDescriPN = "Incasso corrispettivi € " & FormatNumber(ImpoPN, 2)
                                If Impo2PN > 0 Then
                                    xDescri = vDescriPN & " - € " & FormatNumber(Impo2PN, 2)
                                End If
                                xEntcassa = FormatNumber(ImpoPN - Impo2PN, 2)
                                xUsccassa = "0,00"
                                xEntbanca = "0,00"
                                xUscbanca = "0,00"

                            End If
                            If OpePN = 20 Then
                                xData = DataPN
                                xDescri = "Incasso Finanziamento " & DescriPN & " : " & Descri2PN
                                xEntcassa = FormatNumber(ImpoPN, 2)
                                xUsccassa = "0,00"
                                xEntbanca = "0,00"
                                xUscbanca = "0,00"
                            End If
                            If OpePN = 30 Then
                                xData = DataPN
                                xDescri = "Incasso Fat. " & DescriPN & " n°" & Descri2PN & " del " & CDate(Descri3PN)
                                xEntcassa = FormatNumber(ImpoPN, 2)
                                xUsccassa = "0,00"
                                xEntbanca = "0,00"
                                xUscbanca = "0,00"
                            End If
                            If OpePN > 39 And OpePN < 50 Then
                                xData = DataPN
                                vDescriPN = "Pagata Fat. " & DescriPN
                                If OpePN - 40 = 1 Then
                                    vDescriPN = vDescriPN & " A/B n°" & Descri2PN
                                Else
                                    If OpePN - 40 = 2 Then
                                        vDescriPN = vDescriPN & " Ri.Ba."
                                    Else
                                        vDescriPN = vDescriPN & " Bonifico"
                                    End If
                                End If
                                xDescri = vDescriPN & " " & Descri3PN
                                xEntcassa = "0,00"
                                xUsccassa = "0,00"
                                xEntbanca = "0,00"
                                xUscbanca = FormatNumber(ImpoPN, 2)
                            End If

	
                            If OpePN = 50 Then
                                xData = DataPN
                                xDescri = "Versamento : " & DescriPN
                                xEntcassa = "0,00"
                                xUsccassa = FormatNumber(ImpoPN, 2)
                                xEntbanca = FormatNumber(ImpoPN, 2)
                                xUscbanca = "0,00"
                            End If
                            If OpePN = 60 Then
                                xData = DataPN
                                xDescri = "Pos"
                                xEntcassa = "0,00"
                                xUsccassa = FormatNumber(ImpoPN, 2)
                                xEntbanca = FormatNumber(ImpoPN, 2)
                                xUscbanca = "0,00"
                            End If
                            If OpePN = 70 Then
                                xData = DataPN
                                xDescri = "Prelievo"
                                xEntcassa = FormatNumber(ImpoPN, 2)
                                xUsccassa = "0,00"
                                xEntbanca = "0,00"
                                xUscbanca = FormatNumber(ImpoPN, 2)
                            End If
                            If OpePN = 80 Then
                                xData = DataPN
                                xDescri = "Prelievo"
                                xEntcassa = "0,00"
                                xUsccassa = "0,00"
                                xEntbanca = FormatNumber(ImpoPN, 2)
                                xUscbanca = FormatNumber(Impo2PN, 2)
                            End If
                        
                        
                        
                        
                        
                        
                            cb.Rectangle(30.0F, 560.0F - ((visrigpag - 1) * 40), 50.0F, 40.0F)
                            cb.Rectangle(80.0F, 560.0F - ((visrigpag - 1) * 40), 250.0F, 40.0F)
                            cb.Rectangle(330.0F, 560.0F - ((visrigpag - 1) * 40), 60.0F, 40.0F)
                            cb.Rectangle(390.0F, 560.0F - ((visrigpag - 1) * 40), 60.0F, 40.0F)
                            cb.Rectangle(450.0F, 560.0F - ((visrigpag - 1) * 40), 60.0F, 40.0F)
                            cb.Rectangle(510.0F, 560.0F - ((visrigpag - 1) * 40), 60.0F, 40.0F)
                            cb.SetGrayFill(1.0F)
                            cb.FillStroke()
                        
                            cb.BeginText()
                            cb.SetColorFill(iTextSharp.text.Color.BLACK)
                            cb.SetFontAndSize(bf, 9)
                            cb.ShowTextAligned(0, xData, 32.0F, 590.0F - ((visrigpag - 1) * 40), 0)
                            cb.ShowTextAligned(0, Left(xDescri, 55), 82.0F, 590.0F - ((visrigpag - 1) * 40), 0)
                            cb.ShowTextAligned(0, Mid(xDescri, 56, 55), 82.0F, 575.0F - ((visrigpag - 1) * 40), 0)
                            cb.ShowTextAligned(0, xEntcassa, 332.0F, 575.0F - ((visrigpag - 1) * 40), 0)
                            cb.ShowTextAligned(0, xUsccassa, 392.0F, 575.0F - ((visrigpag - 1) * 40), 0)
                            cb.ShowTextAligned(0, xEntbanca, 452.0F, 575.0F - ((visrigpag - 1) * 40), 0)
                            cb.ShowTextAligned(0, xUscbanca, 512.0F, 575.0F - ((visrigpag - 1) * 40), 0)
                            cb.EndText()
                            visrigpag = visrigpag + 1
                            visrig = visrig + 1
                        End If
                        
                        visrigrec = visrigrec + 1
                    End While
                    visrigpag = 1
                Finally
                    reader.Close()
                End Try
            End Using
            cb.BeginText()
            cb.SetColorFill(iTextSharp.text.Color.GRAY)
            cb.SetFontAndSize(bf, 8)
            cb.ShowTextAligned(1, "Pag. " & contpag & " di " & xpagitot, 285.0F, 30.0F, 0)
            cb.EndText()
            
            
            
            
            
            
            
            
            contpag = contpag + 1
        End While
        Doc.Close()
        Response.ContentType = "application/pdf"
        Response.AddHeader("Content-Disposition", String.Format("attachment;filename=Receipt-{0}.pdf", "123"))
        Response.BinaryWrite(FS.ToArray())

    End Sub
    
    Function DateForSQL(data As Date) As String
        DateForSQL = Year(data) & Right("00" & Month(data), 2) & Right("00" & Day(data), 2)
    End Function
</script>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    
    </div>
    </form>
</body>
</html>
