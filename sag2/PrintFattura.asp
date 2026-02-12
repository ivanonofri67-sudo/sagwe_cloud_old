<%@language=vbscript%>
<!--#include file="fpdf.asp"-->

<%

	dim conn,rs,rs2
IDAz=session("IDAz")
conn=session("conn")
Set rs = Server.CreateObject("ADODB.Recordset")
Set rs2 = Server.CreateObject("ADODB.Recordset")

cod=clng("0" & request.querystring("cod"))
IDc=clng("0" & request.querystring("IDc"))	
	sql="SELECT tipovistafat, tipovistafat2 FROM Proggressivi WHERE (IDAz = " & IDAz & ")"
	rs.open sql,conn
	tipovistafat=cint("0" & rs("tipovistafat"))
	tipovistafat2=cint("0" & rs("tipovistafat2"))
	rs.close


	sql="SELECT Anagrafico.Riv FROM Anagrafico WHERE (((Anagrafico.IDClienti)=" & IDc & "));"	
	rs.open sql,conn
	riv = rs("Riv")
	rs.close
	sql = "SELECT FatClie1.* FROM FatClie1 WHERE (((FatClie1.IDFat)=" & cod &"));"
	rs.open sql,conn
	vrel = rs("IDFat")
	sql = "SELECT FatClie2.* FROM FatClie2 WHERE (((FatClie2.IDFat)=" & cod &"));"
	rs2.open sql,conn
	vsomimpo=0
	vsomiva=0
	vxrigmax=-1
	do while not rs2.EOF
		vsomimpo = vsomimpo + csng(rs2("prezzo") * rs2("Qta") - rs2("sconto"))
		vsomiva =  vsomiva + (csng(rs2("prezzo") * rs2("Qta") - rs2("sconto"))*(csng("0" & rs2("iva"))/100))
		vxrigmax = vxrigmax + 1 
		rs2.movenext
	loop
	rs2.close
	rs2.open sql,conn
	xintestazione="" & rs("intestazione")
	xintriga2="" & rs("intriga2")
	xintriga3="" & rs("intriga3")
	xintriga4="" & rs("intriga4")
	xIDCliente="" & rs("IDCliente")
	xDocumento="" & rs("Documento")
	xnumero=""
	set fso=server.CreateObject("scripting.filesystemobject")
	if fso.FileExists(server.MapPath("images\loghi\LO_id" & IDAz & ".jpg")) then
		xfoto="images\loghi\LO_id" & IDAz & ".jpg"
	else
		xfoto="images\loghi\nd.jpg"
	end if
	if riv=true then
		xnumero = "I-"
	end if
	if tipovistafat=0 then
 		visfatt=rs("Numero")
	else
  		visfatt=cint(right(rs("Numero"),4))
 	end if
	xnumero = xnumero & visfatt
	xdatax="" & rs("Data")
	xpiva="" & rs("piva")
if tipovistafat2=0 then	
	Set pdf=CreateJsObject("FPDF")
	
	pdf.CreatePDF()
	pdf.SetPath("fpdf/")

	pdf.SetFont "Arial","",16
	pdf.Open()
	pdf.LoadModels("Printfat")
	pdf.AddPage()
	
	pdf.SetFont "Arial","",10
	do while not rs2.EOF
		vxpre=rs2("prezzo")
		if csng(vxpre)=0 then
			vxpre=""
		else
			vxpre=formatnumber(vxpre,2)
		end if  
		vxsco=rs2("sconto")
		if csng("0" & vxsco)=0 then
			vxsco=""
		else
			vxsco=formatnumber(vxsco,2)
		end if   
		vximp=(rs2("prezzo")*rs2("qta"))-rs2("sconto")
		if csng(vximp)=0 then
			vximp=""
		else
			vximp=formatnumber(vximp,2)
		end if    		 				
		if int("0" & rs2("qta"))>0 then
			vistott=true
		else
			vistott=false
		end if
		pdf.Cell 99,5,"" & rs2("descrizione"),0,0,"L"
		pdf.Cell 2
		if vistott=true then
			pdf.Cell 12,5,"" & rs2("qta"),0,0,"R"
			pdf.Cell 2
			pdf.Cell 18,5,"" & vxpre,0,0,"R"
			pdf.Cell 2
			pdf.Cell 18,5,"" & vxsco,0,0,"R"
			pdf.Cell 2
			pdf.Cell 18,5,"" & vximp,0,0,"R"
			pdf.Cell 2
			pdf.Cell 10,5,"" & rs2("iva"),0,1,"R"
		else
			pdf.Cell 84,5,"",0,1,"R"		
		end if
		vxrig = vxrig + 1
	  	rs2.movenext
	loop

	pdf.SetFillColor 180
	pdf.SetFont "Times","BI",11
	pdf.Cell 37,5,"Totale Merce",1,0,"L",1
	pdf.Cell 2
	pdf.Cell 37,5,"Sconto",1,0,"R",1
	pdf.Cell 2
	pdf.Cell 37,5,"Spese Varie",1,0,"R",1
	pdf.Cell 2
	pdf.Cell 33,5,"Imponibile",1,0,"L",1
	pdf.Cell 2
	pdf.Cell 33,5,"Iva",1,1,"L",1
	
	pdf.SetFont "Arial","B",10
	pdf.Cell 37,5,formatnumber(vsomimpo,2),1,0,"L"
	pdf.Cell 2
	pdf.Cell 37,5,formatnumber(csng("0" & rs("ScontoApp")),2),1,0,"R"
	pdf.Cell 2
	pdf.Cell 37,5,formatnumber(csng("0" & rs("SpeseVarie")),2),1,0,"R"
	pdf.Cell 2
	pdf.Cell 33,5,formatnumber((vsomimpo - csng("0" & rs("ScontoApp")) + csng("0" & rs("ScontoApp"))),2),1,0,"L"
	pdf.Cell 2
	pdf.Cell 33,5,formatnumber(vsomiva ,2),1,1,"L"
	pdf.Ln 2
	
	pdf.SetFont "Times","BI",11
	pdf.Cell 25,5,"Data Spediz",1,0,"L",1
	pdf.Cell 2
	pdf.Cell 25,5,"Data Consegn.",1,0,"L",1
	pdf.Cell 2
	pdf.Cell 60,5,"Aspetto Beni",1,0,"L",1
	pdf.Cell 2
	pdf.Cell 10,5,"Colli",1,0,"L",1
	pdf.Cell 2
	pdf.Cell 57,5,"Totale Documento €",1,1,"L",1
	
	pdf.SetFont "Arial","B",10
	pdf.Cell 25,5," ",1,0,"L"
	pdf.Cell 2
	pdf.Cell 25,5," ",1,0,"L"
	pdf.Cell 2
	pdf.Cell 60,5,"" & rs("BeniAsp"),1,0,"L"
	pdf.Cell 2
	pdf.Cell 10,5,"" & rs("BeniColli"),1,0,"L"
	pdf.Cell 2
	pdf.SetFillColor 210
	pdf.Cell 57,5,formatnumber(vsomimpo+vsomiva ,2),1,1,"R",1
	pdf.SetFillColor 180
	pdf.Ln 2

	pdf.SetFont "Times","BI",11
	pdf.Cell 61,5,"Conducente",1,0,"L",1
	pdf.Cell 2
	pdf.Cell 60,5,"Firma Conducente",1,0,"L",1
	pdf.Cell 2
	pdf.Cell 60,5,"Rirma Ritiro Merce",1,1,"L",1
	pdf.Cell 61,10,"" & rs("BeniConducente"),1,0,"L"
	pdf.Cell 2
	pdf.Cell 60,10,"",1,0,"L"
	pdf.Cell 2
	pdf.Cell 60,10,"",1,1,"L"
	pdf.Ln 2

	pdf.SetFont "Times","BI",11
	pdf.Cell 185,5,"Pagamento",1,1,"L",1
	pdf.SetFont "Arial","B",10
	pdf.Cell 185,5,"" & rs("Pagamento"),1,1,"L"
	pdf.SetFont "Times","I",8
	pdf.Cell 185,5,"In Conformità Legge 675/96 i dati da noi raccolti sono per uso amministrativo, fatti salvi i diritti di cui all'ART.13",0,1,"C"
else
	Set pdf=CreateJsObject("FPDF")
	
	pdf.CreatePDF()
	pdf.SetPath("fpdf/")

	pdf.SetFont "Arial","",16
	pdf.Open()
	pdf.LoadModels("Printfatv1")
	pdf.AddPage()
	
	pdf.SetFont "Arial","",10
	do while not rs2.EOF
		vxpre=rs2("prezzo")
		if csng(vxpre)=0 then
			vxpre=""
		else
			vxpre=formatnumber(vxpre,2)
		end if  
		vxsco=rs2("sconto")
		if csng("0" & vxsco)=0 then
			vxsco=""
		else
			vxsco=formatnumber(vxsco,2)
		end if   
		vximp=(rs2("prezzo")*rs2("qta"))-rs2("sconto")
		if csng(vximp)=0 then
			vximp=""
		else
			vximp=formatnumber(vximp,2)
		end if    		 				
	if int("0" & rs2("qta"))>0 then
			vistott=true
		else
			vistott=false
		end if
		pdf.Cell 139,5,"" & rs2("descrizione"),0,0,"L"
		pdf.Cell 2
		if vistott=true then
			pdf.Cell 12,5,"" & rs2("qta"),0,0,"R"
			pdf.Cell 2
			pdf.Cell 18,5,"" & vximp,0,0,"R"
			pdf.Cell 2
			pdf.Cell 10,5,"" & rs2("iva"),0,1,"R"
		else
			pdf.Cell 44,5,"",0,1,"R"
		end if
		vxrig = vxrig + 1
	  	rs2.movenext
	loop
	pdf.Ln 2
	pdf.SetFillColor 180
	pdf.SetFont "Times","BI",11
	pdf.Cell 115,5,"",0,0,"L"
	pdf.Cell 2
	pdf.Cell 33,5,"Imponibile",1,0,"L",1
	pdf.Cell 2
	pdf.Cell 33,5,"Iva",1,1,"L",1
	
	pdf.SetFont "Arial","B",10
	pdf.Cell 115,5,"",0,0,"L"
	pdf.Cell 2
	pdf.Cell 33,5,formatnumber((vsomimpo - csng("0" & rs("ScontoApp")) + csng("0" & rs("ScontoApp"))),2),1,0,"L"
	pdf.Cell 2
	pdf.Cell 33,5,formatnumber(vsomiva ,2),1,1,"L"
	pdf.Ln 2
	
	pdf.SetFont "Times","BI",11
	pdf.Cell 115,5,"",0,0,"L"
	pdf.Cell 2
	pdf.Cell 68,5,"Totale Documento €",1,1,"L",1
	
	pdf.SetFont "Arial","B",10
	pdf.Cell 115,5,"",0,0,"L"
	pdf.Cell 2
	pdf.SetFillColor 210
	pdf.Cell 68,5,formatnumber(vsomimpo+vsomiva ,2),1,1,"R",1
	pdf.SetFillColor 180
	pdf.Ln 2

	pdf.SetFont "Times","I",8
	pdf.Cell 115,5,"",0,0,"L"
	pdf.Cell 2
	pdf.Cell 68,10,"S.E.& O.",0,1,"C"
	pdf.Ln 2

end if

pdf.Close()
pdf.Output()

	'objConn.close

%>

 


<head><title>SAGWEB</title></head>