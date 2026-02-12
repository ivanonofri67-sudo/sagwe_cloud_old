<%@language=vbscript%>
<!--#include file="fpdf.asp"-->

<%

	dim conn,rs,rs2
	
IDAz=session("IDAz")
conn=session("conn")
Set rs = Server.CreateObject("ADODB.Recordset")
Set rs2 = Server.CreateObject("ADODB.Recordset")
	act=clng("0" & request.querystring("act"))
	cod=clng("0" & request.querystring("cod"))
	if act=0 then
		IDc=clng("0" & request.querystring("IDc"))	
		sql="SELECT Anagrafico.Riv FROM Anagrafico WHERE (((Anagrafico.IDClienti)=" & IDc & "));"	
		rs.open sql,conn
		riv = rs("Riv")
		rs.close
		sql = "SELECT DDTClie1.* FROM DDTClie1 WHERE (((DDTClie1.IDDDT)=" & cod &"));"
		rs.open sql,conn
		vrel = rs("IDFat")
		sql = "SELECT DDTClie2.* FROM DDTClie2 WHERE (((DDTClie2.IDDDT)=" & cod &"));"
		rs2.open sql,conn
	end if
	if act=1 then
		conn = session("conn")
		Set rs = Server.CreateObject("ADODB.Recordset")
		Set rs2 = Server.CreateObject("ADODB.Recordset")
		sql = "SELECT DDTClie1.* FROM DDTClie1 WHERE (((DDTClie1.IDCodAss)=" & cod &"));"
		rs.open sql,conn
		vrel = rs("IDDDT")
		sql = "SELECT DDTClie2.* FROM DDTClie2 WHERE (((DDTClie2.IDDDT)=" & vrel &"));"
		rs2.open sql,conn
	end if


	xintestazione="" & rs("intestazione")
	xintriga2="" & rs("intriga2")
	xintriga3="" & rs("intriga3")
	xintriga4="" & rs("intriga4")
	xIDCliente="" & rs("IDCliente")
	xDocumento="" & rs("Documento")
	xnumero="D"
	if session("tipovistafat")=0 then
  		visfatt=rs("Numero")
  	else
  		visfatt=cint(right(rs("Numero"),4))
  	end if
	xnumero = xnumero & visfatt
	xdatax="" & rs("Data")
	xpiva="" & rs("piva")
	set fso=server.CreateObject("scripting.filesystemobject")
	if fso.FileExists(server.MapPath("images\loghi\LO_" & session("nameDB") &"id"& IDAz & ".jpg")) then
		xfoto="images\loghi\LO_" & session("nameDB") & "id" & IDAz & ".jpg"
	else
		xfoto="images\loghi\nd.jpg"
	end if
Set pdf=CreateJsObject("FPDF")

pdf.CreatePDF()
pdf.SetPath("fpdf/")

pdf.SetFont "Arial","",16
pdf.Open()
pdf.LoadModels("PrintDDT")
pdf.AddPage()

pdf.SetFont "Arial","",10
do while not rs2.EOF
 				
	pdf.Cell 20,5,"" & rs2("qta"),0,0,"R"
	pdf.Cell 2
	pdf.Cell 163,5,"" & rs2("descrizione"),0,1,"L"
	
  	rs2.movenext
loop

pdf.SetFillColor 180
pdf.SetFont "Times","BI",8
pdf.Cell 20,10,"Note",1,0,"L",1
pdf.Cell 165,10,"",1,1,""
pdf.Ln 2

pdf.Cell 20,10,"Aspetto Beni",1,0,"C",1
pdf.Cell 50,10,"",1,0,"L"
pdf.Cell 2
pdf.Cell 10,10,"n°Colli",1,0,"C",1
pdf.Cell 10,10,"",1,0,"L"
pdf.Cell 2
pdf.Cell 10,10,"Peso",1,0,"C",1
pdf.Cell 10,10,"",1,0,"L"
pdf.Cell 2
pdf.Cell 10,10,"Porto",1,0,"C",1
pdf.Cell 59,10,"",1,1,"L"
pdf.Ln 2

pdf.Cell 62,5,"Vettore",1,0,"C",1
pdf.Cell 62,5,"Data e ora ritiro",1,0,"C",1
pdf.Cell 61,5,"Firme",1,1,"C",1
pdf.Cell 62,10,"",1,0,"C"
pdf.Cell 62,10,"",1,0,"C"
pdf.Cell 61,10,"",1,2,"C"
pdf.SetFont "Times","BI",6
pdf.Cell 61,5,"Conducente","TLR",2,"L"
pdf.Cell 61,5,"","LRB",2,"L"
pdf.Cell 61,5,"Destinatario","TLR",2,"L"
pdf.Cell 61,5,"","LRB",1,"L"



pdf.SetFont "Times","I",8
pdf.Cell 185,5,"In Conformità Legge 675/96 i dati da noi raccolti sono per uso amministrativo, fatti salvi i diritti di cui all'ART.13",0,1,"C"

pdf.Close()
pdf.Output()
'rs.close
'rs2.close
'objConn.close

%>

 


<head><title>SAGWEB</title></head>