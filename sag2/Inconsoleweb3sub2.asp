<html>

<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
<title>Nuova pagina 1</title>
</head>
 <script src="http://code.jquery.com/jquery-latest.js"></script>

<body style="font-family: Arial; font-size: 10px">

<%
Function DateForSQL(data)
  DateForSQL = Year(data)&right("00" & Month(data),2)&right("00" & Day(data),2)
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
	
	
xIDweb=clng("0" & request.querystring("xIDweb"))
linkAAgg=request.querystring("linkAAgg")
linkAAgg=replace(right(linkAAgg,len(linkAAgg)-1),"/","%2F")
linkAAgg="/" & replace(linkAAgg," ","+")
if Instr(linkAAgg,"?") then
	congi="&"
else
	congi="?"
end if	

pagatt=request.querystring("pagatt")
IDtipo=clng("0" & request.querystring("IDtipo"))
errorpag=0
if errorpag=0 then
  
    Set richiesta = Server.CreateObject("Microsoft.XMLHTTP")
    richiesta.Open "Get", "http://www.monclick.it" & linkAAgg & congi & "PaginaAttuale=" & pagatt, False
	richiesta.Send
	'htmlsito=ChrB(richiesta.ResponseBody)
	htmlsito=richiesta.Responsetext
   	Set richiesta = Nothing
	if len(trim(htmlsito))>0 then

response.write (len(trim(htmlsito)) & "<br>")			
		if Instr(htmlsito, "Non sono stati trovati prodotti con gli attuali parametri di ricerca")>0 then
			
response.write ("Non sono stati trovati prodotti con gli attuali parametri di ricerca")			

			errorpag=1
		end if
		if errorpag=0 then

			xitlist=Instr(htmlsito,"itemlisting")
			htmlsito=left(htmlsito,Instr(htmlsito,"listingPagination"))
			do while xitlist>0
				htmlsito=right(htmlsito, len(htmlsito)-xitlist)
'response.write (trim(htmlsito) & "<br>")			
				
'				htmltemp=left(htmlsito, Instr(htmlsito,"blu18b"">&euro;")-14)
				htmltemp=left(htmlsito, Instr(htmlsito,"addToCartLayer")-14)
'response.write (trim(htmltemp) & "---------------<br>")			

'				xinstr=Instr(htmltemp,"listino: &euro;")
				xinstr=Instr(htmltemp,"blu18b"">&euro;")
				if xinstr>0 then
'					htmltemp=right(htmltemp, len(htmltemp)-xinstr-14)
					htmltemp=right(htmltemp, len(htmltemp)-xinstr-13)
	   				vlistino=left(htmltemp,Instr(htmltemp,"</span>")-1)
	   				vlistino= trim(replace(vlistino,".",""))
'	   				htmltemp=right(htmltemp, len(htmltemp)-Instr(htmltemp,"Iniziativa valida fino al")-25)
'	   				vdataoffe=left(htmltemp,Instr(htmltemp,", salvo esaurimento")-10)
					vdataoffe=date()
	   			else
					vlistino=0
					
				end if
response.write ("vlistino :" & vlistino& "<br>")	
response.write ("vdataoffe:" & vdataoffe& "<br>")	
				
				
				htmlsito=right(htmlsito, len(htmlsito)-Instr(htmlsito,"blu18b"">&euro;")-13)
	   			vprezzo=left(htmlsito,Instr(htmlsito,"</span>")-1)
	   			vprezzo= replace(vprezzo,".","")
response.write ("vprezzo :" & vprezzo& "<br>")	


	   			strquery=strquery & "&vprezzo=" & trim(vprezzo)
					
				htmlsito=right(htmlsito, len(htmlsito)-Instr(htmlsito,"lista_check.asp?codice=")-22)
	   			vcodice=left(htmlsito,Instr(htmlsito,"title=")-3)
response.write ("vcodice :" & vcodice& "<br>")	

				htmlsito=right(htmlsito, len(htmlsito)-Instr(htmlsito,"<td class=""listingdispo")-22)
	   			htmltemp=left(htmlsito,Instr(htmlsito,"</div>")-1)
 			
	   			if Instr(htmlsito,"Non disponibile")=0 then
	   				if Instr(htmlsito,"Download")=0 then
		   				htmltemp=right(htmltemp, len(htmltemp)-Instr(htmltemp,"gri11")-6)
response.write ("--" & "0" & trim(left(htmltemp,Instr(htmltemp,"&nbsp;pezz")-1)) & "--<br>")	

		   				vdispo=cint(trim(left(htmltemp,Instr(htmltemp,"&nbsp;pezz")-1)))
	   				else
	   					vdispo=0
	   				end if
	   			else
	   				vdispo=0
	   			end if
response.write ("vdispo :" & vdispo& "<br>")	

response.write (DateForSQL(date())&"----------------------<br>")	

				if vlistino=0 then
					vlistino=vprezzo
				end if

				sql="SELECT IDweblis FROM weblis WHERE (ARTcodice = '" & trim(replace( vcodice , "'", "''")) & "') AND (IDAz = " & IDAz & ")"
				rs.open sql,conn
				if not rs.EOF then
					rs.close
					'sql = "UPDATE weblis SET weblis.costoweb= " & replace(vprezzo,",",".") & ", weblis.dispo=" & vdispo & ", weblis.IDwebtipo2=" & xIDweb & ", weblis.dataagg='" & DateForSQL(date()) & "', weblis.listinoweb= " & replace(vlistino,",",".") & ", weblis.dataofferta='" & DateForSQL(cdate(vdataoffe)) & "' WHERE (ARTcodice = '" & trim(replace( vcodice , "'", "''")) & "') AND (IDAz = " & IDAz & ")"
					sql = "UPDATE weblis SET weblis.costoweb= " & replace(vprezzo,",",".") & ", weblis.dispo=" & vdispo & ", weblis.IDwebtipo2=" & xIDweb & ", weblis.dataagg='" & DateForSQL(date()) & "', weblis.dataofferta='" & DateForSQL(cdate(vdataoffe)) & "' WHERE (ARTcodice = '" & trim(replace( vcodice , "'", "''")) & "') AND (IDAz = " & IDAz & ")"
					'response.write (sql)
					rs.open sql,conn
				else
					'a="AA"
					'a=a+1
					rs.close
					errorpag=0
				end if

				
				
				

				xitlist=Instr(htmlsito,"itemlisting")
			loop
		end if
	end if
end if


%>

<script language=javascript>parent.location='Inconsoleweb3.asp?errorpag=<%response.write(errorpag)%>&pagatt=<%response.write(pagatt)%>&xIDweb=<%response.write(xIDweb)%>&subconsole=1';</script>

</body>

</html>
