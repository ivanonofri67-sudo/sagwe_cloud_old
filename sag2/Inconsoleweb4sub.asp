<html>

<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
<title>Nuova pagina 1</title>
</head>
 <script src="http://code.jquery.com/jquery-latest.js"></script>

<body style="font-family: Arial; font-size: 10px">
Recupero in atto
<%

Function GetBinaryUrl(Url)
Dim Http
Set Http = Server.CreateObject("Microsoft.XMLHTTP")
Http.open "GET",Url,False
Http.Send()
GetBinaryUrl = Http.ResponseBody
Set Http=Nothing
End Function

Function SaveUrlInMarca(Url)
Dim LocalPath
Set Stream = Server.CreateObject("ADODB.Stream")
Stream.Type=1
Stream.Open()
Stream.Write GetBinaryUrl("http://www.monclick.it" & Url)

Url = Replace(right(Url,len(Url)-7),"/","\")
Url="public\logobrand" & Url
LocalPath = Server.MapPath(Url)
response.write(LocalPath) 
Stream.SaveToFile LocalPath,2
Stream.Close()
Set Stream = Nothing
End Function

Function ChrB(data)  
	a = ""  
	For n = 70000 To LenB(data)-30000
		a = a & Chr(AscB(MidB(data,n,1)))  
	Next  
	ChrB = a
End Function


IDAz= session("IDAz")
conn=session("conn")

if session("IDAz")="" then
	%>
	<script language=javascript>top.location='index.asp';</script>
	<%
end if
    ' Istanzio l'oggetto XMLHTTP
    Dim richiesta,htmlsito

'		conn = "Provider=SQLOLEDB;Data Source=IVAN-PC\SQLEXPRESS;Initial Catalog=SagDB;Trusted_Connection=yes;"	
		'conn = "Provider=SQLOLEDB;Data Source=IVAN-PC\SQLEXPRESS;Initial Catalog=Sagweb;Trusted_Connection=yes;"	
		'conn = "Provider=SQLNCLI;Server=Server00\MSSQL;Database=Sagweb;Trusted_Connection=yes;" 
		'conn = "Provider=sqloledb; Data Source=62.149.153.27; Initial Catalog=MSSql65765; User Id=MSSql65765; Password=14223cc0;"
	Set rs = Server.CreateObject("ADODB.Recordset")
	Set rs2 = Server.CreateObject("ADODB.Recordset")
	
ritorno=request.querystring("ritorno")
xIDweb=clng("0" & request.querystring("xIDweb"))
sql="SELECT ARTcodice, linkAGG, linkExe FROM weblis WHERE (IDweblis = "& xIDweb &")"
rs.open sql,conn
if not rs.EOF then
	vARTcodice=trim(rs("ARTcodice"))
	vlinkAGG=trim(rs("linkAGG"))
	if rs("linkEXE")=0 then
		errorpag=0
	else
		errorpag=1
	end if
else
	errorpag=1
end if
rs.close
'response.write (sql & "<br>")	
if errorpag=0 then
  
    Set richiesta = Server.CreateObject("Microsoft.XMLHTTP")
    richiesta.Open "Get", "http://www.monclick.it" & vlinkAGG , False
	richiesta.Send
	htmlsito=ChrB(richiesta.ResponseBody)
	'htmlsito=richiesta.Responsetext
   	Set richiesta = Nothing
	if len(trim(htmlsito))>0 then
	
		htmlsito=right(htmlsito, len(htmlsito)-Instr(htmlsito,"<!-- immagine -->"))
		htmltemp=left(htmlsito,Instr(htmlsito,"');")-1)
		vlinkimm=right(htmltemp, len(htmltemp)-Instr(htmltemp,"url('")-4)
		
'response.write (vnumparti& "<br>")
			
		htmlsito=right(htmlsito, len(htmlsito)-Instr(htmlsito,"htmlTabs"))
	
		htmltemp=left(htmlsito,Instr(htmlsito,"class=""tabProdotto_1"))
		htmltemp=right(htmltemp, len(htmltemp)-Instr(htmltemp,"<table")+1)
		vscheda=left(htmltemp,Instr(len(htmltemp)-100,htmltemp,"</table>")+8)
		
		htmlsito=right(htmlsito, len(htmlsito)-Instr(htmlsito,"min-width:700px")-17)
		vdescrizione=left(htmlsito,Instr(htmlsito,"</div>")-1)
		
		'Dim LocalPath
		Set Stream = Server.CreateObject("ADODB.Stream")
		Stream.Type=1
		Stream.Open()
		Stream.Write GetBinaryUrl("http://www.monclick.it" & vlinkimm)
		Url="public\artimage\" & replace(replace(vARTcodice,"/","_"),"\","_") & "_big" & right(vlinkimm,4)
		LocalPath = Server.MapPath(Url)
		Stream.SaveToFile LocalPath,2
		Stream.Close()
		Set Stream = Nothing

		sql = "UPDATE weblis SET weblis.scheda= '" & trim(replace(vscheda , "'", "''")) & "', weblis.descrizione= '" & trim(replace(vdescrizione, "'", "''")) & "', weblis.linkExe =1 WHERE (IDweblis = "& xIDweb &")"
		rs.open sql,conn
		
	end if
end if

if ritorno="mainscheda" then
	strmat="" & request.querystring("strmat")
	strval="" & request.querystring("strval")
	pagesize=cint("0" & request.querystring("pagesize"))
	order=cint("0" & request.querystring("order"))
	IDvtipo2=clng("0" & request.querystring("IDvtipo2"))
	schedaArt=request.querystring("schedaArt")

%>
<script language=javascript>top.location.href='index.asp?IDvtipo2=<% response.write(IDvtipo2 ) %>&strmat=<% response.write(strmat) %>&strval=<% response.write(strval) %>&order=<% response.write(order) %>&pagesize=<% response.write(pagesize) %>&schedaArt=<%response.write(schedaArt)%>';</script>
<%
else
%>
<script language=javascript>parent.location='Inconsoleweb4.asp?xIDweb=<%response.write(xIDweb)%>';</script>
<%
end if
%>
</body>

</html>
