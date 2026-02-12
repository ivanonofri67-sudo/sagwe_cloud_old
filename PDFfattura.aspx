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
        Dim IDFat As Long = CLng("0" & Request.QueryString("IDFat"))
        Dim xintestazione As String = ""
        Dim xintriga2 As String = ""
        Dim xintriga3 As String = ""
        Dim xintriga4 As String = ""
        Dim xIDCliente As Long = 0
        Dim xDocumento As String = ""
        Dim xpagamento As String = ""
        Dim xnumero As String = ""
        Dim xdatax As Date
        Dim xpiva As String = ""
        Dim xtotimpo As String = "0,00"
        Dim xtotivato As String = "0,00"
        Dim xtotiva As String = "0,00"
        Dim riv As Boolean = False
        Dim xfonitesta As Integer = 11
        Dim xrighe As Integer = 0
        queryString = "SELECT IDCliente, Intestazione, Intriga2, Intriga3, Intriga4, Documento, PIva, Pagamento, Numero, Data, ScontoApp, SpeseVarie, Acconto, [Data Scontrino], [Numero Scontrino], [Importo Scontrino], Trasferito, BeniAsp, BeniColli, BeniConducente, IDOrd FROM FatClie1 WHERE (((FatClie1.IDFat)=" & IDFat & "));"
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            Try
                While reader.Read()
                    xintestazione = "" & reader("Intestazione")
                    xintriga2 = "" & reader("Intriga2")
                    xintriga3 = "" & reader("Intriga3")
                    xintriga4 = "" & reader("Intriga4")
                    If Len(xintriga2) > 40 Or Len(xintriga3) > 40 Or Len(xintriga4) > 40 Then
                        xfonitesta = 8
                    End If
                    xIDCliente = reader("IDCliente")
                    xDocumento = "" & reader("Documento")
                    xpagamento = "" & reader("Pagamento")
                    xnumero = ""
                    xdatax = reader("Data").toShortDateString()
                    xpiva = "" & reader("piva")
                    If riv = True Then
                        xnumero = "I-"
                    End If
                    If Session("tipovistafat") = 0 Then
                        xnumero = xnumero & reader("Numero")
                    Else
                        If Year(xdatax) < 2013 Then
                            xnumero = xnumero & CInt(Right(reader("Numero"), 4))
                        Else
                            xnumero = xnumero & CInt(Right(reader("Numero"), 4)) & "/" & Year(xdatax)
                        End If
                        
                    End If
                        
                End While
            Finally
                ' Always call Close when done reading.
                reader.Close()
            End Try
        End Using
        queryString = "SELECT SUM(FatClie2.Qta * FatClie2.Prezzo) AS totimpo, SUM(FatClie2.Qta * FatClie2.Prezzo + FatClie2.Qta * FatClie2.Prezzo * FatClie2.Iva / 100) AS totivato, SUM(FatClie2.Qta * FatClie2.Prezzo * FatClie2.Iva / 100) AS totiva, COUNT(FatClie2.IDFat2) AS righe FROM FatClie2 INNER JOIN FatClie1 ON FatClie2.IDFat = FatClie1.IDFat WHERE (FatClie1.IDFat = " & IDFat & ")"
        Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
            Dim command As New SqlCommand(queryString, connection)
            connection.Open()
            Dim reader As SqlDataReader = command.ExecuteReader()
            Try
                While reader.Read()
                    Dim vtotimpo As Single = reader("totimpo")
                    Dim vtotivato As Single = reader("totivato")
                    Dim vtotiva As Single = reader("totiva")
                    xtotimpo = String.Format("{0:N}", vtotimpo)
                    xtotivato = String.Format("{0:N}", vtotivato)
                    xtotiva = String.Format("{0:N}", vtotiva)
                    xrighe = reader("righe")
                End While
            Finally
                reader.Close()
            End Try
        End Using
        
        Dim xpagitot As Integer = Fix(xrighe / 20) + 1
        
        'Dim WorkingFolder = Environment.GetFolderPath(Environment.SpecialFolder.Desktop)
        'Dim WorkingFile = Path.Combine(WorkingFolder, "Output.pdf")
        'Using FS As New FileStream(WorkingFile, FileMode.Create, FileAccess.Write, FileShare.None)
        Dim FS As New MemoryStream
        Dim Doc As New Document(PageSize.LETTER)
        Dim Writer = PdfWriter.GetInstance(Doc, FS)
        Doc.Open()
        'Doc.NewPage()
        Dim logo As iTextSharp.text.Image = iTextSharp.text.Image.GetInstance(Server.MapPath("~/images/LO_id" & IDAz & ".jpg"))
        logo.SetAbsolutePosition(30, 630)
        logo.ScaleAbsolute(230, 115)
        'Doc.Add(logo)
        Dim cb As PdfContentByte = Writer.DirectContent

        
        
        
        'cb.Rectangle(Doc.PageSize.Width - 200.0F, 600.0F, 100.0F, 100.0F)
        
        'cb.SetCMYKColorFill(0, 255, 255, 0)
        'cb.SetGrayFill(0.8F)
        'cb.FillStroke()

        Dim bfTit As BaseFont = BaseFont.CreateFont(BaseFont.TIMES_ITALIC, BaseFont.CP1252, BaseFont.NOT_EMBEDDED)
        Dim bf As BaseFont = BaseFont.CreateFont(BaseFont.HELVETICA, BaseFont.CP1252, BaseFont.NOT_EMBEDDED)
        'cb.SetColorFill(BaseColor.DARK_GRAY)
        'cb.SetColorFill(BaseColor.BLACK)
        'cb.SetFontAndSize(bfTit, 11)
        Dim contpag As Integer = 1
        While xpagitot >= contpag
            Doc.NewPage()
            Doc.Add(logo)
            'cb.SetGrayFill(1.0F)
            'cb.FillStroke()

            cb.Rectangle(320.0F, 725.0F, 250.0F, 15.0F)
            cb.Rectangle(30.0F, 600.0F, 40.0F, 15.0F)
            cb.Rectangle(75.0F, 600.0F, 140.0F, 15.0F)
            cb.Rectangle(220.0F, 600.0F, 80.0F, 15.0F)
            cb.Rectangle(305.0F, 600.0F, 80.0F, 15.0F)
            cb.Rectangle(390.0F, 600.0F, 180.0F, 15.0F)
            cb.Rectangle(30.0F, 565.0F, 380.0F, 15.0F)
            cb.Rectangle(415.0F, 565.0F, 40.0F, 15.0F)
            cb.Rectangle(460.0F, 565.0F, 70.0F, 15.0F)
            cb.Rectangle(535.0F, 565.0F, 35.0F, 15.0F)
            cb.Rectangle(30.0F, 110.0F, 370.0F, 15.0F)
            cb.Rectangle(30.0F, 70.0F, 200.0F, 15.0F)
            cb.Rectangle(235.0F, 70.0F, 50.0F, 15.0F)
            cb.Rectangle(290.0F, 70.0F, 110.0F, 15.0F)
            cb.Rectangle(405.0F, 110.0F, 80.0F, 15.0F)
            cb.Rectangle(490.0F, 110.0F, 80.0F, 15.0F)
            cb.Rectangle(405.0F, 70.0F, 165.0F, 15.0F)
            cb.SetGrayFill(0.8F)
            cb.FillStroke()
            cb.Rectangle(320.0F, 635.0F, 250.0F, 90.0F)
            cb.Rectangle(30.0F, 585.0F, 40.0F, 15.0F)
            cb.Rectangle(75.0F, 585.0F, 140.0F, 15.0F)
            cb.Rectangle(390.0F, 585.0F, 180.0F, 15.0F)
            cb.Rectangle(30.0F, 90.0F, 370.0F, 20.0F)
            cb.Rectangle(30.0F, 50.0F, 200.0F, 20.0F)
            cb.Rectangle(235.0F, 50.0F, 50.0F, 20.0F)
            cb.Rectangle(290.0F, 50.0F, 110.0F, 20.0F)
            cb.Rectangle(405.0F, 90.0F, 80.0F, 20.0F)
            cb.Rectangle(490.0F, 90.0F, 80.0F, 20.0F)
            cb.Rectangle(405.0F, 50.0F, 165.0F, 20.0F)
            cb.SetGrayFill(1.0F)
            cb.FillStroke()
            cb.Rectangle(220.0F, 585.0F, 80.0F, 15.0F)
            cb.Rectangle(305.0F, 585.0F, 80.0F, 15.0F)
            cb.SetGrayFill(0.9F)
            cb.FillStroke()
        
            cb.BeginText()
            cb.SetColorFill(iTextSharp.text.Color.BLACK)
            cb.SetFontAndSize(bfTit, 11)
            cb.ShowTextAligned(0, "Spett.le", 325.0F, 729.0F, 0)
            cb.ShowTextAligned(1, "IDCli", 50.0F, 603.0F, 0)
            cb.ShowTextAligned(1, "Documento", 145.0F, 603.0F, 0)
            cb.ShowTextAligned(1, "Numero", 260.0F, 603.0F, 0)
            cb.ShowTextAligned(1, "Data", 345.0F, 603.0F, 0)
            cb.ShowTextAligned(1, "P.IVA", 480.0F, 603.0F, 0)
            cb.ShowTextAligned(1, "Note Pagamento", 215.0F, 113.0F, 0)
            cb.ShowTextAligned(1, "Conducente", 130.0F, 73.0F, 0)
            cb.ShowTextAligned(1, "N°colli", 260.0F, 73.0F, 0)
            cb.ShowTextAligned(1, "Aspetto Col.", 345.0F, 73.0F, 0)
            cb.ShowTextAligned(1, "Imponibile", 445.0F, 113.0F, 0)
            cb.ShowTextAligned(1, "IVA", 530.0F, 113.0F, 0)
            cb.ShowTextAligned(1, "Totale Documento €", 487.0F, 73.0F, 0)
            cb.ShowTextAligned(1, "Descrizione", 220.0F, 568.0F, 0)
            cb.ShowTextAligned(1, "Q.tà", 435.0F, 568.0F, 0)
            cb.ShowTextAligned(1, "Importo", 495.0F, 568.0F, 0)
            cb.ShowTextAligned(1, "Iva", 552.0F, 568.0F, 0)
            cb.ShowTextAligned(1, "Pag" & contpag & " di " & xpagitot, 285.0F, 25.0F, 0)
            
            cb.SetFontAndSize(bf, xfonitesta)
            cb.ShowTextAligned(0, xintriga2, 325.0F, 690.0F, 0)
            cb.ShowTextAligned(0, xintriga3, 325.0F, 670.0F, 0)
            cb.ShowTextAligned(0, xintriga4, 325.0F, 650.0F, 0)
            cb.SetFontAndSize(bf, 11)
            cb.ShowTextAligned(0, xintestazione, 325.0F, 710.0F, 0)
            cb.ShowTextAligned(1, xIDCliente, 50.0F, 588.0F, 0)
            cb.ShowTextAligned(1, xDocumento, 145.0F, 588.0F, 0)
            cb.ShowTextAligned(1, xnumero, 260.0F, 588.0F, 0)
            cb.ShowTextAligned(1, xdatax, 345.0F, 588.0F, 0)
            cb.ShowTextAligned(1, xpiva, 480.0F, 588.0F, 0)
            cb.ShowTextAligned(2, xtotimpo, 480.0F, 95.0F, 0)
            cb.ShowTextAligned(2, xtotiva, 565.0F, 95.0F, 0)
            cb.ShowTextAligned(2, xtotivato, 565.0F, 55.0F, 0)
            cb.ShowTextAligned(0, xpagamento, 35.0F, 95.0F, 0)
            cb.EndText()
        
            cb.BeginText()
            cb.SetColorFill(iTextSharp.text.Color.BLACK)
            cb.SetFontAndSize(bf, 11)
            Dim visrig As Integer = 1
            Dim xxQta As Integer = 0
            queryString = "SELECT FatClie2.Descrizione, FatClie2.Qta, FatClie2.Prezzo, Prezzo * Qta AS preqta, FatClie2.Iva FROM FatClie2 WHERE (((FatClie2.IDFat)=" & IDFat & ")) ORDER BY FatClie2.IDFat2;"
            Using connection As SqlConnection = New SqlConnection(ConfigurationManager.ConnectionStrings("SagDBConnectionString").ConnectionString)
                Dim command As New SqlCommand(queryString, connection)
                connection.Open()
                Dim reader As SqlDataReader = command.ExecuteReader()
                Try
                    While reader.Read() And visrig < 21
                        xxQta = CInt("0" & reader("Qta"))
                        cb.ShowTextAligned(0, reader("Descrizione").ToString, 35.0F, 553.0F - ((visrig - 1) * 14), 0)
                        If xxQta > 0 Then
                            cb.ShowTextAligned(1, xxQta, 435.0F, 553.0F - ((visrig - 1) * 14), 0)
                            cb.ShowTextAligned(2, String.Format("{0:N}", reader("preqta")), 530.0F, 553.0F - ((visrig - 1) * 14), 0)
                            cb.ShowTextAligned(1, reader("Iva"), 552.0F, 553.0F - ((visrig - 1) * 14), 0)
                        End If
                        visrig = visrig + 1
                    End While
                Finally
                    reader.Close()
                End Try
            End Using
            cb.EndText()
            
            
            contpag = contpag + 1
        End While
        Doc.Close()
        Response.ContentType = "application/pdf"
        Response.AddHeader("Content-Disposition", String.Format("attachment;filename=Receipt-{0}.pdf", "123"))
        Response.BinaryWrite(FS.ToArray())


    End Sub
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
