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

Function GetBinaryUrl(Url)
Dim Http

'Set Http = Server.CreateObject("Microsoft.XMLHTTP")
Set Http = Server.CreateObject("MSXML2.ServerXMLHTTP")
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
'Stream.Write GetBinaryUrl("http://www.monclick.it" & Url)
Stream.Write GetBinaryUrl( Url)

Url =Replace(Url,"http://www.monclick.it","")
Url =Replace(Url,"http://media.monclick.it","")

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
	For n = 1 To LenB(data)    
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
	
subconsole=clng("0" & request.querystring("subconsole"))
	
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
    if subconsole=0 then
	    richiesta.Open "Get", "http://www.monclick.it" & linkAAgg & congi & "PaginaAttuale=" & pagatt, False
	end if
    if subconsole=2 then
	    richiesta.Open "Get", "http://www.monclick.it" & linkAAgg & congi & "PaginaAttuale=" & pagatt &"&quicklinks=pnew", False
	end if

	richiesta.Send
	'htmlsito=ChrB(richiesta.ResponseBody)
	htmlsito=richiesta.Responsetext
   	Set richiesta = Nothing
	if len(trim(htmlsito))>0 then
response.write ("len sito :" & len(trim(htmlsito)) & "<br>")			

		if Instr(htmlsito, "Non sono stati trovati prodotti con gli attuali parametri di ricerca")>0 then
			
			response.write ("Non sono stati trovati prodotti con gli attuali parametri di ricerca")			

			errorpag=1
		end if
response.write ("http://www.monclick.it" & linkAAgg & "?PaginaAttuale=" & pagatt & "<br>")
		if errorpag=0 then
'pagatt=pagatt+1
			xitlist=Instr(htmlsito,"itemlisting")
			htmlsito=left(htmlsito,Instr(htmlsito,"listingPagination"))
						

			do while xitlist>0
				htmlsito=right(htmlsito, len(htmlsito)-xitlist)
				
				htmlsito=right(htmlsito, len(htmlsito)-Instr(htmlsito,"<img src=")-9)
	   			vmarcalink = replace(left(htmlsito,Instr(htmlsito,"alt=")-3),","," ")
response.write ("vmarcalink :" & vmarcalink  & "<br>")			
				htmltemp=right(htmlsito, len(htmlsito)-Instr(htmlsito,"title=")-6)
	   			vmarca= replace(left(htmltemp,Instr(htmltemp,"style=")-3),","," ")
response.write ("vmarca :" & vmarca& "<br>")	
				htmlsito=right(htmlsito, len(htmlsito)-Instr(htmlsito,"#4d4d4d")-15)
	   			velemento=replace(left(htmlsito,Instr(htmlsito,"href=")-5),","," ")
	   			velemento=replace(velemento,"""","")
response.write ("velemento :" & velemento& "<br>")	
				htmltemp=right(htmlsito, len(htmlsito)-Instr(htmlsito,"href=")-5)
	   			vschedalink= replace(left(htmltemp,Instr(htmltemp,""">")-1),","," ")
	   			vschedalink= replace(vschedalink,"%2D","-")
	   			vschedalink= replace(vschedalink,"%2E",".")
	   			vschedalink= replace(vschedalink,"%5F","_")
	   				   			
	   			
response.write ("vschedalink>--" & vschedalink& "--<<br>")	
				htmlsito=right(htmlsito, len(htmlsito)-Instr(htmlsito,"background: transparent url(")-28)
	   			vimmsmallink=replace(left(htmlsito,Instr(htmlsito,"') no-repeat")-1),","," ")
response.write ("vimmsmallink>--" & vimmsmallink& "--<<br>")	
				htmltemp=right(htmlsito, len(htmlsito)-Instr(htmlsito,"black11 colonnaqisx"))
	   			htmltemp=left(htmltemp,Instr(htmltemp,"</ul>"))
				xinstr=Instr(htmltemp,"<li><b>")
				vricetit=""
				vriceval=""
	xxvricetittemp=""
				do while xinstr>0
					if len(vricetit)>0 then
						vricetit=vricetit & "|"
						vriceval=vriceval & "|"
					end if
					
					htmltemp=right(htmltemp, len(htmltemp)-xinstr-6)
	   				vricetittemp=replace(left(htmltemp,Instr(htmltemp,"b>")-3),chr(13)& chr(10),"")
					xxvricetittemp=xxvricetittemp & "|" & vricetittemp
'response.write (">--" & vricetittemp& "--<<br>")	
	   				
	   				
	   				if Instr(vricetittemp,"Velocit")>0 and right(vricetittemp,6)="essore" then
	   					vricetittemp="Velocità clock processore"
	   				end if
	   				if Instr(vricetittemp,"ocessori inclusi")>0 then
	   					vricetittemp="N° processori inclusi"
	   				end if
	   				if Instr(vricetittemp,"ocessori max")>0 then
	   					vricetittemp="N° processori max"
	   				end if
	   				if Instr(vricetittemp,"Profondi")>0 then
	   					vricetittemp="Profondità"
	   				end if
	   				if Instr(vricetittemp,"Compatibili")>0 and right(vricetittemp,1)="D" then
	   					vricetittemp="Compatibilità 3D"
	   				end if
	   				if Instr(vricetittemp,"Compatibili")>0 and right(vricetittemp,6)="dows 7" then
	   					vricetittemp="Compatibilità Windows 7"
	   				end if
	   				if Instr(vricetittemp,"parlanti frontali laterali")>0 then
	   					vricetittemp="N° altoparlanti frontali laterali"
	   				end if
	   				if Instr(vricetittemp,"Modali")>0 and right(vricetittemp,6)="stampa" then
	   					vricetittemp="Modalità di stampa"
	   				end if
	   				if Instr(vricetittemp,"Veloci")>0 and right(vricetittemp,3)="b/n" then
	   					vricetittemp="Velocità di stampa B/N"
	   				end if
	   				if Instr(vricetittemp,"Veloci")>0 and right(vricetittemp,6)="colori" then
	   					vricetittemp="Velocità di stampa colori"
	   				end if
	   				if Instr(vricetittemp,"Veloci")>0 and right(vricetittemp,11)="b/n normale" then
	   					vricetittemp="Velocità di stampa B/N normale"
	   				end if
	   				if Instr(vricetittemp,"Veloci")>0 and right(vricetittemp,11)="b/n massima" then
	   					vricetittemp="Velocità di stampa B/N massima"
	   				end if
	   				if Instr(vricetittemp,"Veloci")>0 and right(vricetittemp,14)="colore normale" then
	   					vricetittemp="Velocità di stampa colore normale"
	   				end if
	   				if Instr(vricetittemp,"Veloci")>0 and right(vricetittemp,14)="colore massima" then
	   					vricetittemp="Velocità di stampa colore massima"
	   				end if
	   				if Instr(vricetittemp,"Veloci")>0 and right(vricetittemp,10)="nsione b/n" then
	   					vricetittemp="Velocità scansione b/n"
	   				end if
	   				if Instr(vricetittemp,"Veloci")>0 and right(vricetittemp,13)="nsione colori" then
	   					vricetittemp="Velocità scansione colori"
	   				end if
	   				if Instr(vricetittemp,"Veloci")>0 and right(vricetittemp,13)="trasferimento" then
	   					vricetittemp="Velocità di trasferimento"
	   				end if
	   				if Instr(vricetittemp,"Veloci")>0 and right(vricetittemp,9)="rotazione" then
	   					vricetittemp="Velocità di rotazione"
	   				end if
	   				if Instr(vricetittemp,"Veloci")>0 and right(vricetittemp,6)="ettura" then
	   					vricetittemp="Velocità lettura"
	   				end if
	   				if Instr(vricetittemp,"Veloci")>0 and right(vricetittemp,6)="ittura" then
	   					vricetittemp="Velocità scrittura"
	   				end if
	   				if Instr(vricetittemp,"Compatibili")>0 and right(vricetittemp,10)="dows Vista" then
	   					vricetittemp="Compatibilità Windows Vista"
	   				end if
	   				if Instr(vricetittemp,"Compatibili")>0 and right(vricetittemp,2)="ac" then
	   					vricetittemp="Compatibilità Mac"
	   				end if
	   				if left(vricetittemp,1)="N" and right(vricetittemp,2)="in" then
	   					vricetittemp="N° pin"
	   				end if
	   				if Instr(vricetittemp,"Compatibili")>0 and right(vricetittemp,6)="essore" then
	   					vricetittemp="Compatibilità processore"
	   				end if
	   				if right(vricetittemp,11)="lot memorie" then
	   					vricetittemp="N° slot memorie"
	   				end if
	   				if right(vricetittemp,5)="anali" then
	   					vricetittemp="N° canali"
	   				end if
	   				if right(vricetittemp,7)="lot HDD" then
	   					vricetittemp="N° slot HDD"
	   				end if
	   				if Instr(vricetittemp,"Veloci")>0 and right(vricetittemp,2)="PU" then
	   					vricetittemp="Velocità GPU"
	   				end if
	   				if right(vricetittemp,4)="core" then
	   					vricetittemp="N° core"
	   				end if
	   				if Instr(vricetittemp,"Veloci")>0 and right(vricetittemp,10)="ttura CD-R" then
	   					vricetittemp="Velocità scrittura CD-R"
	   				end if
	   				if right(vricetittemp,22)="connettori motherboard" then
	   					vricetittemp="N° di connettori motherboard"
	   				end if
	   				if right(vricetittemp,22)="connettori PCI express" then
	   					vricetittemp="N° di connettori PCI express"
	   				end if
	   				if right(vricetittemp,15)="connettori SATA" then
	   					vricetittemp="N° di connettori SATA"
	   				end if
	   				if right(vricetittemp,22)="ventole raffreddamento" then
	   					vricetittemp="N° di ventole raffreddamento"
	   				end if
	   				if Instr(vricetittemp,"Veloci")>0 and right(vricetittemp,7)="ireless" then
	   					vricetittemp="Velocità wireless"
	   				end if
	   				if Instr(vricetittemp,"Veloci")>0 and right(vricetittemp,2)="AN" then
	   					vricetittemp="Velocità LAN"
	   				end if
	   				if right(vricetittemp,8)="orte LAN" then
	   					vricetittemp="N° porte LAN"
	   				end if
	   				if right(vricetittemp,12)="schi inclusi" then
	   					vricetittemp="N° dischi inclusi"
	   				end if
	   				if right(vricetittemp,9)="ay totali" then
	   					vricetittemp="N° bay totali"
	   				end if
	   				if right(vricetittemp,9)="ay totali" then
	   					vricetittemp="N° bay totali"
	   				end if
	   				if right(vricetittemp,26)="ne elettriche connettibili" then
	   					vricetittemp="N° spine elettriche connettibili"
	   				end if
	   				if right(vricetittemp,27)="ne telefoniche agganciabili" then
	   					vricetittemp="N° spine telefoniche agganciabili"
	   				end if
	   				if Instr(vricetittemp,"Veloci")>0 and right(vricetittemp,16)="asferimento dati" then
	   					vricetittemp="Velocità trasferimento dati"
	   				end if
	   				if right(vricetittemp,15)="ttatori inclusi" then
	   					vricetittemp="N° adattatori inclusi"
	   				end if
	   				if right(vricetittemp,8)="ese HDMI" then
	   					vricetittemp="N° prese HDMI"
	   				end if
	   				if Instr(vricetittemp,"Capaci")>0 and right(vricetittemp,7)="rd disk" then
	   					vricetittemp="Capacità hard disk"
	   				end if
	   				if Instr(vricetittemp,"Luminosi")>0 then
	   					vricetittemp="Luminosità"
	   				end if
	   				if right(vricetittemp,6)="eakers" then
	   					vricetittemp="N° speakers"
	   				end if
	   				if right(vricetittemp,28)="toparlanti frontali centrali" then
	   					vricetittemp="N° altoparlanti frontali centrali"
	   				end if
	   				if Instr(vricetittemp,"Veloci")>0 and right(vricetittemp,13)="ax otturatore" then
	   					vricetittemp="Velocità max otturatore"
	   				end if
	   				if Instr(vricetittemp,"Veloci")>0 and right(vricetittemp,18)="asmissione massima" then
	   					vricetittemp="Velocità di trasmissione massima"
	   				end if
	   				if Instr(vricetittemp,"Capaci")>0 and right(vricetittemp,12)="rta cassetto" then
	   					vricetittemp="Capacità carta cassetto"
	   				end if
	   				if right(vricetittemp,25)="tinazioni chiamata rapida" then
	   					vricetittemp="N° destinazioni chiamata rapida"
	   				end if
	   				if Instr(vricetittemp,"Capaci")>0 and right(vricetittemp,6)="ubrica" then
	   					vricetittemp="Capacità rubrica"
	   				end if
	   				if Instr(vricetittemp,"Conformi")>0 and right(vricetittemp,3)="oIP" then
	   					vricetittemp="Conformità VoIP"
	   				end if
	   				if Instr(vricetittemp,"Connettiv")>0 and right(vricetittemp,6)="reless" then
	   					vricetittemp="Connettività wireless"
	   				end if
	   				if right(vricetittemp,24)="ocatori in contemporanea" then
	   					vricetittemp="N° giocatori in contemporanea"
	   				end if
	   				if right(vricetittemp,23)="ocatori max (no online)" then
	   					vricetittemp="N° giocatori max (no online)"
	   				end if
	   				if Instr(vricetittemp,"Modali")>0 and right(vricetittemp,10)="oco online" then
	   					vricetittemp="Modalità gioco online"
	   				end if
	   				if Instr(vricetittemp,"Compatibili")>0 and len(vricetittemp)<15 then
	   					vricetittemp="Compatibilità"
	   				end if
	   				if Instr(vricetittemp,"Capaci")>0 and right(vricetittemp,5)="moria" then
	   					vricetittemp="Capacità memoria"
	   				end if
	   				if Instr(vricetittemp,"Capaci")>0 and right(vricetittemp,5)="arico" then
	   					vricetittemp="Capacità carico"
	   				end if
	   				if Instr(vricetittemp,"Veloci")>0 and right(vricetittemp,8)="ntrifuga" then
	   					vricetittemp="Velocità centrifuga"
	   				end if
	   				if Instr(vricetittemp,"Capaci")>0 and right(vricetittemp,11)="asciugatura" then
	   					vricetittemp="Capacità di asciugatura"
	   				end if
	   				if Instr(vricetittemp,"Capaci")>0 and right(vricetittemp,13)="terna memoria" then
	   					vricetittemp="Capacità interna memoria"
	   				end if
	   				if Instr(vricetittemp,"Capaci")>0 and right(vricetittemp,6)="estino" then
	   					vricetittemp="Capacità cestino"
	   				end if
	   				if Instr(vricetittemp,"Capaci")>0 and right(vricetittemp,6)="taglio" then
	   					vricetittemp="Capacità di taglio"
	   				end if
	   				if Instr(vricetittemp,"Veloci")>0 and right(vricetittemp,6)="taglio" then
	   					vricetittemp="Velocità di taglio"
	   				end if

	   				if Instr(vricetittemp,"Modali")>0 and right(vricetittemp,11)="asciugatura" then
	   					vricetittemp="Modalità di asciugatura"
	   				end if
	   				if right(vricetittemp,6)="operti" then
	   					vricetittemp="N° coperti"
	   				end if
	   				if Instr(vricetittemp,"rumorosi")>0 then
	   					vricetittemp="Livello di rumorosità"
	   				end if
	   				if right(vricetittemp,5)="uochi" then
	   					vricetittemp="N° fuochi"
	   				end if
	   				if Instr(vricetittemp,"Capaci")>0 and right(vricetittemp,14)="umidificazione" then
	   					vricetittemp="Capacità deumidificazione"
	   				end if
	   				if Instr(vricetittemp,"Capaci")>0 and right(vricetittemp,8)="erbatoio" then
	   					vricetittemp="Capacità serbatoio"
	   				end if
	   				
	   				if vricetittemp="Capaci" then
	   					vricetittemp="Capacità"
	   				end if
	   				if Instr(vricetittemp,"Macinacaf")>0 then
	   					vricetittemp="Macinacaffè"
	   				end if
	   				if Instr(vricetittemp,"elocit")>0 and len(vricetittemp)<13 then
	   					vricetittemp="N° velocità"
	   				end if
	   				if right(vricetittemp,6)="estine" then
	   					vricetittemp="N° testine"
	   				end if
	   				if right(vricetittemp,10)="egolazioni" then
	   					vricetittemp="N° regolazioni"
	   				end if
	   				if right(vricetittemp,10)="emperature" then
	   					vricetittemp="N° temperature"
	   				end if

	   				if Instr(vricetittemp,"Tonali")>0 then
	   					vricetittemp="Tonalità colore di stampa"
	   				end if
	   				if Instr(vricetittemp,"er confezione")>0 then
	   					vricetittemp="Q.tà per confezione"
	   				end if

	   				vricetit=vricetit & trim(vricetittemp)
	   				
					htmltemp=right(htmltemp, len(htmltemp)-Instr(htmltemp,"b>:")-3)
	   				if left(htmltemp,Instr(htmltemp,"li>"))="S?" then
	   					vriceval=vriceval & "Sì"
	   				else
	   					vriceval=vriceval & replace(left(htmltemp,Instr(htmltemp,"li>")-3),chr(13)& chr(10),"")
	   				end if
response.write ("vricetit>--" & vricetit& "--<<br>")	
response.write ("vriceval>--" & vriceval& "--<<br>")	

					xinstr=Instr(htmltemp,"<li><b>")
				loop
				
'				htmltemp=left(htmlsito, Instr(htmlsito,"blu18b"">&euro;")-13)
				htmltemp=left(htmlsito, Instr(htmlsito,"addToCartLayer")-14)
				'xinstr=Instr(htmltemp,"listino: &euro;")
				xinstr=Instr(htmltemp,"blu18b"">&euro;")
				
				if xinstr>0 then
'					htmltemp=right(htmltemp, len(htmltemp)-xinstr-14)
					htmltemp=right(htmltemp, len(htmltemp)-xinstr-13)
					
	   				vlistino=left(htmltemp,Instr(htmltemp,"</span>")-1)
	   				vlistino= replace(vlistino,".","")
	   				'htmltemp=right(htmltemp, len(htmltemp)-Instr(htmltemp,"Iniziativa valida fino al")-25)
	   				'vdataoffe=left(htmltemp,Instr(htmltemp,", salvo esaurimento")-10)
					vdataoffe=date()
	   				
	   			else
					vlistino=0
					vdataoffe=""
				end if
response.write ("vlistino :" & vlistino& "<br>")	
response.write ("vdataoffe:" & vdataoffe& "<br>")	

				htmlsito=right(htmlsito, len(htmlsito)-Instr(htmlsito,"blu18b")-14)
	   			vprezzo=vlistino
	   			'vprezzo=left(htmlsito,Instr(htmlsito,"</span>")-1)
	   			'vprezzo= replace(vprezzo,".","")
response.write ("vprezzo :" & vprezzo& "<br>")	
	   			strquery=strquery & "&vprezzo=" & trim(vprezzo)
					
				htmlsito=right(htmlsito, len(htmlsito)-Instr(htmlsito,"lista_check.asp?codice=")-22)
	   			vcodice=left(htmlsito,Instr(htmlsito,"title=")-3)
response.write ("vcodice : " & vcodice& "<br>")	

				htmlsito=right(htmlsito, len(htmlsito)-Instr(htmlsito,"<td class=""listingdispo")-22)
	   			htmltemp=left(htmlsito,Instr(htmlsito,"</div>")-1)
	   			if Instr(htmlsito,"Non disponibile")=0 then
	   				if Instr(htmlsito,"Download")=0 then
	   					htmltemp=right(htmltemp, len(htmltemp)-Instr(htmltemp,"gri11")-6)
		   				vdispo=cint(trim(left(htmltemp,Instr(htmltemp,"&nbsp;pezz")-1)))
	   				else
	   					vdispo=0
	   				end if
	   			else
	   				vdispo=0
	   			end if
response.write ("vdispo :" & vdispo& "<br>")	

response.write ("----------------------<br>")	

				if vlistino=0 then
					vlistino=vprezzo
				end if

				sql="SELECT IDMarca FROM Marca WHERE (IDAz = " & IDAz & ") AND (Marca = '"& trim(replace( vmarca, "'", "''")) &"')"
				rs.open sql,conn
				if rs.EOF then
					rs.close
					sql = "INSERT INTO Marca ( Marca , IDAz ) VALUES('" & trim(replace( vmarca, "'", "''")) & "'," & IDAz & ")"
					rs.open sql,conn
					sql="SELECT MAX(IDMarca) AS Mmax FROM Marca"
					rs.open sql,conn
					xIDmarca=clng(rs("Mmax"))
					rs.close
				else
					xIDmarca=clng(rs("IDMarca"))
					rs.close
				end if
					
				sql="SELECT IDWebmarca, linkmarca FROM webmarca WHERE (Marca = '" & trim(replace( vmarca, "'", "''")) & "') AND (IDAz = " & IDAz & ")"
				rs.open sql,conn
				if not rs.EOF then
					linkmarca=trim(rs("linkmarca"))
					IDWebmarca=clng(rs("IDWebmarca"))
					rs.close
					if len(linkmarca)=0 then
						SaveUrlInMarca(vmarcalink )
						sql = "UPDATE webmarca SET webmarca.linkmarca= '" & trim(replace( right(vmarcalink ,len(vmarcalink)-8), "'", "''")) & "' WHERE (IDWebmarca= " & IDWebmarca& ") "
						rs.open sql,conn
					end if
				else
					rs.close
response.write("vmarcalink :"& vmarcalink & "<br>")
					SaveUrlInMarca(vmarcalink )
					sql = "INSERT INTO webmarca ( Marca , linkmarca, IDAz ) VALUES('" & trim(replace( vmarca, "'", "''")) & "','" & trim(replace( right(vmarcalink ,len(vmarcalink)-8), "'", "''")) & "'," & IDAz & ")"
					rs.open sql,conn
				end if

	 			sql="SELECT IDELEMENTO FROM Elementi WHERE (IDAz = " & IDAz & ") AND (ARTcodice = '"& trim(replace( vcodice, "'", "''")) &"')"
				rs.open sql,conn
				if rs.EOF then
					rs.close
					sql = "INSERT INTO Elementi ( ELEMENTO, ARTcodice, IDTIPO, IDMarca, IDAz ) VALUES('" & trim(replace( left(velemento,50), "'", "''")) & "','" & trim(replace( vcodice , "'", "''")) & "'," & IDTIPO & "," & xIDmarca & "," & IDAz & ")"
					rs.open sql,conn
					sql="SELECT MAX(IDELEMENTO) AS Mmax FROM Elementi"
					rs.open sql,conn
					xIDelemento=clng(rs("Mmax"))
					rs.close
				else
					xIDelemento=clng(rs("IDELEMENTO"))				
					rs.close
				end if

				sql="SELECT IDweblis FROM weblis WHERE (ARTcodice = '" & trim(replace( vcodice , "'", "''")) & "') AND (IDAz = " & IDAz & ")"
				rs.open sql,conn
				if vdataoffe="" then
					cvdataoffe=""
				else
					cvdataoffe=DateForSQL(cdate(vdataoffe))
				end if
				if rs.EOF then
					rs.close
					'Dim LocalPath
					Set Stream = Server.CreateObject("ADODB.Stream")
					Stream.Type=1
					Stream.Open()
response.write("vimmsmallink :"& vimmsmallink  & "<br>")
					'Stream.Write GetBinaryUrl("http://www.monclick.it" & vimmsmallink )
					if left(vimmsmallink,24)<>"http://media.monclick.it" then
						vimmsmallink="http://www.monclick.it" & vimmsmallink
					end if
					
					Stream.Write GetBinaryUrl( vimmsmallink )

					Url="public\artimage\" & replace(replace(vcodice,"/","_"),"\","_") & right(vimmsmallink,4)
					LocalPath = Server.MapPath(Url)
'response.write(LocalPath & "<br>")	
					
					Stream.SaveToFile LocalPath,2
					Stream.Close()
					Set Stream = Nothing

					sql = "INSERT INTO weblis ( ARTcodice, linkAGG, linkExe, rotation, costoweb, dispo, IDwebtipo2, dataagg, listinoweb, dataofferta, IDAz ) VALUES('" & trim(replace( vcodice , "'", "''")) & "','" & trim(replace( vschedalink , "'", "''")) & "',0,0," & replace(vprezzo,",",".") & "," & vdispo & "," & xIDweb & ", '" & DateForSQL(date()) & "'," & replace(vlistino,",",".") & ", '" & cvdataoffe & "'," & IDAz & ")"
					rs.open sql,conn

					
				else
					rs.close
'**** listinoweb lo messo se nuovo altrimenti non viene aggiornato , modificabile solo manualmente
					'sql = "UPDATE weblis SET weblis.costoweb= " & replace(vprezzo,",",".") & ", weblis.dispo=" & vdispo & ", weblis.IDwebtipo2=" & xIDweb & ", weblis.dataagg='" & DateForSQL(date()) & "', weblis.listinoweb= " & replace(vlistino,",",".") & ", weblis.dataofferta='" & cvdataoffe & "' WHERE (ARTcodice = '" & trim(replace( vcodice , "'", "''")) & "') AND (IDAz = " & IDAz & ")"
					sql = "UPDATE weblis SET weblis.costoweb= " & replace(vprezzo,",",".") & ", weblis.dispo=" & vdispo & ", weblis.IDwebtipo2=" & xIDweb & ", weblis.dataagg='" & DateForSQL(date()) & "', weblis.dataofferta='" & cvdataoffe & "' WHERE (ARTcodice = '" & trim(replace( vcodice , "'", "''")) & "') AND (IDAz = " & IDAz & ")"
					rs.open sql,conn
				end if
				
				sql="SELECT IDLISTINI FROM Listini WHERE (IDELEMENTO = " & xIDelemento & ")"
				rs.open sql,conn
				if rs.EOF then
					rs.close
					sql = "INSERT INTO Listini ( IDTIPO, IDELEMENTO, PREZZO, IDAz ) VALUES(" & IDTipo & "," & xIDelemento & "," & replace(vlistino,",",".") & "," & IDAz & ")"
					rs.open sql,conn
				else
					rs.close
				end if
'Response.Write (xxvricetittemp & "<br>")
'	Response.Write (vricetit & "<br>")			
'	Response.Write (vriceval& "<br>")			
				
				ARricetit=split(vricetit,"|")
				ARriceval=split(vriceval,"|")
			   	xx=0
				do while xx<Ubound(ARricetit)
  Response.Write ("ARricetit n."& xx &" :" &ARricetit(xx) & "-ARriceval :" & ARriceval(xx) & "<br >")
  
					sql="SELECT IDwebric FROM webric WHERE (Artcodice = '" & trim(replace( vcodice , "'", "''")) & "') AND (matrice = '"& trim(replace(ARricetit(xx) , "'", "''")) &"') AND (IDAz = " & IDAz & ")"
					rs.open sql,conn
					if rs.EOF then
						rs.close
						sql = "INSERT INTO webric ( Artcodice, matrice, valore, IDAz ) VALUES ('" & trim(replace( vcodice , "'", "''")) & "','"& trim(replace(ARricetit(xx) , "'", "''")) &"','" & trim(replace(left(ARriceval(xx),100) , "'", "''")) & "'," & IDAz & ")"
'Response.Write ("len(trim(replace(ARricetit(xx)):" & len(trim(replace(ARricetit(xx) , "'", "''")))&"<br>")
'Response.Write ("asc:" & asc(left(trim(replace(ARricetit(xx) , "'", "''")),1)) )
'Response.Write (sql)
'a=5/0							
						rs.open sql,conn
					else
						rs.close
						sql = "UPDATE webric SET webric.valore= '" &trim(replace(left(ARriceval(xx),100) , "'", "''")) & "' WHERE (Artcodice = '" & trim(replace( vcodice , "'", "''")) & "') AND (matrice = '"& trim(replace(ARricetit(xx) , "'", "''")) &"') AND (IDAz = " & IDAz & ")"
Response.Write (sql)						
						rs.open sql,conn
					end if
	  				xx=xx+1
				loop
   	
				
				
				
				
				

				xitlist=Instr(htmlsito,"itemlisting")
			loop


		end if

	end if
end if


%>

<script language=javascript>parent.location='Inconsoleweb3.asp?errorpag=<%response.write(errorpag)%>&pagatt=<%response.write(pagatt)%>&xIDweb=<%response.write(xIDweb)%>&subconsole=<%response.write(subconsole)%>';</script>

</body>

</html>
