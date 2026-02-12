<%

'* da inserire in include**
Function numgif(tnum)
xrest=""
for xnum=1 to len(tnum)
carat=right(left(tnum,xnum),1)
if carat="€" then
	carat="euro"
end if
if carat="," then
	carat="virgola"
end if
if carat="." then
	carat="punto"
end if
xrest=xrest & "<img src=""images/numbers/nn" & carat & ".gif"" alt="""& tnum &""">"
next
numgif=xrest
End Function



Function GetBinaryUrl(Url)
Dim Http
Set Http = Server.CreateObject("Microsoft.XMLHTTP")
Http.open "GET",Url,False
Http.Send()
GetBinaryUrl = Http.ResponseBody
Set Http=Nothing
End Function

Function SaveUrlIn(Url)
Dim LocalPath
Set Stream = Server.CreateObject("ADODB.Stream")
Stream.Type=1
Stream.Open()
Stream.Write GetBinaryUrl("http://www.nexths.it/scheda_prodotto/image/" & Url)
'Url = Replace(Url,"/","\")
Url="scheda_prodotto/image/" & Url
LocalPath = Server.MapPath(Url) 
Stream.SaveToFile LocalPath,2
Stream.Close()
Set Stream = Nothing
End Function


Function BannerRot()
dim arrPagine(3), arrLnk(3),arrAlt(3)
arrPagine(0)="<a href=""http://www.workline.it""><img src=""images/banner/worklinecomputer_160x300.jpg"" alt=""www.workline.it"" width=""160"" height=""300"" border=""0""></a>"
arrPagine(1)="<a href=""http://www.workline.it""><img src=""images/banner/gtx470-480_160.gif"" alt=""www.workline.it"" border=""0""></a>"
arrPagine(2)="<a href=""http://www.workline.it""><img src=""images/banner/u135_160.gif"" alt=""www.workline.it"" border=""0""></a>"
arrPagine(3)="<a href=""http://www.workline.it""><img src=""images/banner/vertex-160.gif"" alt=""www.workline.it"" border=""0""></a>"


Randomize()
BannerRot= arrPagine(int(3*rnd()))
End Function

Function emailprebolla(numprebolla)
Totele=0
sql="SELECT COUNT(webordinidet.IDordine) AS Totele FROM webordinidet INNER JOIN webprebolladet ON webordinidet.idordinedet = webprebolladet.idordinedet WHERE (webprebolladet.numprebolla = "& numprebolla &")"
rs.open sql,conn
if not rs.EOF then
	Totele=cint("0" & rs("Totele"))
end if
rs.close
if Totele>0 then
	sql="SELECT webordini.Idordine, webordini.Idutente, webordini.ordataordine, webordini.oremail, webordini.orricarico, webordini.orfintesta, webordini.orfintesta1, webordini.orfintesta2, webordini.orfindirizzo, webordini.orfcap, webordini.orfcitta, webordini.orfprovincia, webordini.orfiva, webordini.orfcf, webordini.orsintesta, webordini.orsintesta1, webordini.orsintesta2, webordini.orsindirizzo, webordini.orscap, webordini.orscitta, webordini.orsprovincia, webordini.ortelefono, webordini.orcellulare, webordini.orfax, webordini.oremail2, webordini.ornote, webordini.shipmode, webordini.tipopaga, webordini.orstato, webordini.evasione FROM webprebolladet INNER JOIN webordinidet ON webprebolladet.idordinedet = webordinidet.idordinedet INNER JOIN webordini ON webordinidet.IDordine = webordini.Idordine WHERE (webprebolladet.numprebolla = "& numprebolla &") GROUP BY webordini.Idordine, webordini.Idutente, webordini.ordataordine, webordini.oremail, webordini.orricarico, webordini.orfintesta, webordini.orfintesta1, webordini.orfintesta2, webordini.orfindirizzo, webordini.orfcap, webordini.orfcitta, webordini.orfprovincia, webordini.orfiva, webordini.orfcf, webordini.orsintesta, webordini.orsintesta1, webordini.orsintesta2, webordini.orsindirizzo, webordini.orscap, webordini.orscitta, webordini.orsprovincia, webordini.ortelefono, webordini.orcellulare, webordini.orfax, webordini.oremail2, webordini.ornote, webordini.shipmode, webordini.tipopaga, webordini.orstato, webordini.evasione"
	rs.open sql,conn
	Idordine=rs("Idordine")
	txtemail="<style type=" & Chr(34) & "text/css" & Chr(34) & ">body{font-family: Verdana, Arial, Helvetica, sans-serif;font-size: 11px;color: #333333;line-height:12pt;}p {margin:10px 0px 10px 0px;}h6 {padding:2px;background-color:#e8e8e8;color:#bdbdbd;width:90%;}h5 {margin-bottom:5px;background-color:#ccc;width:90%;}th {background-color:#e3e3e3;}table {font-size: 11px;line-height:12pt;}.dati {border:1px solid #ccc;margin:0px;width:90%;}</style>"
	txtemail=txtemail & "<body><table width=" & Chr(34) & "90%" & Chr(34) & " cellspacing=" & Chr(34) & "4" & Chr(34) & "><tr><td align=" & Chr(34) & "left" & Chr(34) & "><br /><br /><table width=" & Chr(34) & "90%" & Chr(34) & " cellspacing=" & Chr(34) & "4" & Chr(34) & "><tr><td align=" & Chr(34) & "left" & Chr(34) & "><b>Buon Giorno </b>, </td></tr><tr><td>Confermiamo la ricezione del vostro ordine, siamo in attesa del Vostro pagamento per proseguire allo sblocco della merce. </td></tr></table><p><br /></p><table width=" & Chr(34) & "90%" & Chr(34) & " cellpadding=" & Chr(34) & "0" & Chr(34) & " border=" & Chr(34) & "0" & Chr(34) & " cellspacing=" & Chr(34) & "0" & Chr(34) & "><tr bgcolor=" & Chr(34) & "#cccccc" & Chr(34) & "><td><b>PAGAMENTO</b></td></tr></table><br /><table class=" & Chr(34) & "dati" & Chr(34) & " cellpadding=" & Chr(34) & "5" & Chr(34) & " width=" & Chr(34) & "100%" & Chr(34) & "><tr bgcolor=" & Chr(34) & "#ffffff" & Chr(34) & "><td align=" & Chr(34) & "left" & Chr(34) & "><b><u>Bonifico Bancario</u></b><br /><ul><li>Le inviamo i dati per procedere al bonifico bancario anticipato, la preghiamo di procedere come segue: <br /><font color=" & Chr(34) & "red" & Chr(34) & "><b>IMPORTANTE</b></font>: <b>E&#39; necessario scrivere nella casuale del bonifico la parola ?PREBOLLA?(in maiuscolo) seguita, senza spazi, dal numero della prebolla che potete visualizzare in questa mail. </b><br /><br /><b>Se il bonifico che riceveremo non riporterà la causale correttamente compilata, potrebbero allungarsi i tempi di evasione, dovendo verificare manualmente la correttezza dei dati del pagamento rispetto all?ordine. Eseguire il pagamento con valuta fissa beneficiario non posticipata.</b><br /><br />ATTENZIONE: tutti gli ordini pagamento bonifico prevedono che la merce sia tenuta a disposizione per il cliente per 7 GG LAVORATIVI (dall'emissione della prebolla) in attesa dell'accredito. Dopo tale termine l'ordine verrà annullato automaticamente dal sistema.<br />Le ricordiamo che i ns. riferimenti bancari per effettuare il bonifico sono i seguenti:<br /><b>Beneficiario: WORK LINE</b><br /><b>Banca: Intesa SanPaolo S.p.A.</b><br /><b>IBAN IT82D0306932934000017191197</b><br /><b>Causale: PREBOLLA347484</b><br /><b>Importo comprensivo di spese di trasporto:"
	txtemail2="(SOLO per pagamento con Bonifico Anticipato)</b></li> </td></tr></tr></table></td></tr></table><br /><table width=" & Chr(34) & "90%" & Chr(34) & " cellpadding=" & Chr(34) & "0" & Chr(34) & " border=" & Chr(34) & "0" & Chr(34) & " cellspacing=" & Chr(34) & "0" & Chr(34) & "><tr bgcolor=" & Chr(34) & "#cccccc" & Chr(34) & "><td><b>DATI PREBOLLA </b></td></tr></table><br /><table class=" & Chr(34) & "dati" & Chr(34) & " cellpadding=" & Chr(34) & "5" & Chr(34) & " style=" & Chr(34) & "color: #FFFFFF" & Chr(34) & "><tr><td>"
	txtemail2=txtemail2 & "<b>Prebolla N°</b> : " & numprebolla & "<br /><b>Cliente</b> : " & rs("Idutente") & " <br /><b>Intestato </b> : " & rs("orfintesta") & " " & rs("orfintesta2") & "<br /><b>Indirizzo </b>: (" & rs("orfcap") & ") " & rs("orfindirizzo") & " - " & rs("orfcitta") & "<br /><b>Spedire a </b>: (" & rs("orscap") & ") " & rs("orsindirizzo") & " - " & rs("orscitta") & "<br /><b>Pagamento </b>: Bonifico Bancario Anticipato<br />"
	txtemail2=txtemail2 & "</td></tr></table><p><br /></p><table width=" & Chr(34) & "90%" & Chr(34) & " border=" & Chr(34) & "1" & Chr(34) & " bordercolor=" & Chr(34) & "#838383" & Chr(34) & " bordercolorlight=" & Chr(34) & "#808080" & Chr(34) & " bordercolordark=" & Chr(34) & "#808080" & Chr(34) & " style=" & Chr(34) & "border-collapse:collapse;text-align:right;margin-top:20px;" & Chr(34) & " id=" & Chr(34) & "ord" & Chr(34) & "><tr bgcolor=" & Chr(34) & "#cccccc" & Chr(34) & "><td align=" & Chr(34) & "left" & Chr(34) & ">Brand</td> <td align=" & Chr(34) & "left" & Chr(34) & ">Cod.Articolo</td> <td align=" & Chr(34) & "left" & Chr(34) & ">Descrizione</td> <td>Prezzo unitario</td> <td>Qta</td> <td>Prezzo</td> <td>Prezzo Ivato</td> </tr>"
	rs.close
	sql="SELECT webordinidet.orcodice, webordinidet.ordesc, webordinidet.orbrand, webordinidet.orqta, webordinidet.orprezzo FROM webprebolladet INNER JOIN webordinidet ON webprebolladet.idordinedet = webordinidet.idordinedet WHERE (webprebolladet.numprebolla = "& numprebolla &")"
	rs.open sql,conn
	totnetto=0
	totivato=0
	do while not rs.EOF
		orprezzo=csng(rs("orprezzo"))
		orqta=cint(rs("orqta"))
		totnetto=totnetto+(orprezzo*orqta)/1.21
		totivato=totivato+(orprezzo*orqta)
		txtemail2=txtemail2 & "<tr bgcolor=" & Chr(34) & "#cccccc" & Chr(34) & "><td align=" & Chr(34) & "left" & Chr(34) & ">" & trim(rs("orbrand")) & "</td><td align=" & Chr(34) & "left" & Chr(34) & ">" & trim(rs("orcodice")) & "</td><td align=" & Chr(34) & "left" & Chr(34) & ">" & trim(rs("ordesc")) & "</td><td>" & formatnumber(orprezzo,2) & "</td><td>" & formatnumber(orqta,0) & "</td><td>" & formatnumber(orprezzo * orqta,2)  & "</td><td>" & formatnumber((orprezzo * orqta)*1.21,2) & "</td></tr>"
		rs.movenext
	loop
	rs.close
	txtemail2=txtemail2 & "<tr><td bgcolor=" & Chr(34) & "#cccccc" & Chr(34) & " colspan=" & Chr(34) & "6" & Chr(34) & " align=" & Chr(34) & "Right" & Chr(34) & "><b>Totale netto : </b></td><td bgcolor=" & Chr(34) & "#ffffff" & Chr(34) & " align=" & Chr(34) & "Right" & Chr(34) & "><b>" & formatnumber(totnetto,2) & "</b></td> </tr>"
	txtemail2=txtemail2 & "<tr><td bgcolor=" & Chr(34) & "#cccccc" & Chr(34) & " colspan=" & Chr(34) & "6" & Chr(34) & " align=" & Chr(34) & "Right" & Chr(34) & "><b>Totale Ivato : </b></td><td bgcolor=" & Chr(34) & "#ffffff" & Chr(34) & " align=" & Chr(34) & "Right" & Chr(34) & "><b>" & formatnumber(totivato,2) & "</b></td> </tr>"
	txtemail=txtemail & formatnumber(totivato,2) & txtemail2 &"</body></table>"
	'response.write(txtemail)
	emailprebolla=true
end if
End Function

'*********************** Prezzo pubblico
Function priceForm(price)
'if ivaesclusa=0 then
'	ivaagg=ivaperce
'else
'	ivaagg=0
'end if
'price=csng("0" & price)*(1+ricarico/100)*(1+ivaagg/100)
if prezzonascosto=1 and login=0 then
	priceForm="login"
else
	pricex=csng("0" & price)*1.20

'if optarrotonda1<>0 then
'	price=int(price)+1
'	if optarrotonda2<>0 then
'		price=price-0.01
'	end if
'end if
	priceForm="€"& Formatnumber(pricex,2)
end if
End Function

Function pricenumero(price,cal)
if ivaesclusa=0 then
	ivaagg=ivaperce
else
	ivaagg=0
end if
if cal="add" then
	price=csng("0" & price)*(1+ricarico/100)*(1+ivaagg/100)
	if optarrotonda1<>0 then
		price=int(price)+1
		if optarrotonda2<>0 then
			price=price-0.01
		end if
	end if
else
	if optarrotonda2<>0 then
		price=price+0.01
	end if
	if optarrotonda1<>0 then
		price=int(price)-1
	end if
	price=csng("0" & price)/(1+ricarico/100)/(1+ivaagg/100)
end if
pricenumero=price

End Function
'********** fine include
dim conn,rs, rs2, rs3

'IDAz=1
'session("IDAz")=IDAz
page=request.querystring("page") & ".asp"



		'conn = "Provider=SQLNCLI;Server=Server00\MSSQL;Database=webcom;Trusted_Connection=yes;" 
'		conn = "Provider=SQLOLEDB;Data Source=IVAN-PC\SQLEXPRESS;Initial Catalog=SagDB;Trusted_Connection=yes;"	
		'conn = "Provider=SQLOLEDB;Data Source=IVAN-PC\SQLEXPRESS;Initial Catalog=Sagweb;Trusted_Connection=yes;"	
		'conn = "Provider=SQLNCLI;Server=Server00\MSSQL;Database=Sagweb;Trusted_Connection=yes;" 
		'conn = "Provider=sqloledb; Data Source=62.149.153.27; Initial Catalog=MSSql65765; User Id=MSSql65765; Password=14223cc0;"
'session("conn")=conn 


Set rs = Server.CreateObject("ADODB.Recordset")
Set rs2 = Server.CreateObject("ADODB.Recordset")
Set rs3 = Server.CreateObject("ADODB.Recordset")
'********** caricamento parametri di base
if len(trim("" & session("parabase")))>0 then
	arparabase=split(session("parabase"),",")
	ricapub=int("0" & arparabase(0))
	optarrotonda1=arparabase(1)
	optarrotonda2=arparabase(2)
	ivaesclusa=arparabase(3)
	ivaperce=arparabase(4)
	offertesumain=arparabase(5)
else
	if primainstallazione=1 then
		session("parabase")=",,,,,"
	else
'		sql="SELECT ricapub, optarrotonda1, optarrotonda2, ivaesclusa, iva, offertesumain FROM webparabase WHERE (IDAz = " & IDAz & ")"
'		rs.open sql,conn
'		if not rs.EOF then
'			ricapub=int(rs("ricapub"))
'			optarrotonda1=int(rs("optarrotonda1"))
'			optarrotonda2=int(rs("optarrotonda2"))
'			ivaesclusa=int(rs("ivaesclusa"))
'			ivaperce=int(rs("iva"))
'			offertesumain=int(rs("offertesumain"))
		ricapub=20
		optarrotonda1=0
		optarrotonda2=0
		ivaesclusa=0
		ivaperce=21
		offertesumain=0

'		end if
'		rs.close
		session("parabase")=ricapub & "," & optarrotonda1 & "," & optarrotonda2 & "," & ivaesclusa & "," & ivaperce & "," & offertesumain
	end if
end if
'********** area login
if request.querystring("mv_logout")="logout" then
	session("loginSTR")=""
end if

if request.form("mv_login")="login" then
	if primainstallazione=1 then
		errorcom=0
		session("loginSTR")="WebMaster,nata9801,xx,0,10,1,0"
	else

		mv_username=request.form("mv_username")
		mv_password=request.form("mv_password")
		errorcom=0
		'sql="SELECT idutente, utente, password, email, ricarico, livello, datacreazione, confermato, sag FROM webutenti WHERE (utente = '"& mv_username &"')"
		
		sql="SELECT SysUtenti.login, SysUtenti.IDSysUtenti, SysUtenti.login, SysUtenti.password, SysUtenti.Poi, SysUtenti.IDp, SysUtenti.accesstxt, SysUtenti.Syslevel, SysUtenti.nome, SysUtenti.cognome, SysUtenti.ditta, SysUtenti.indirizzo, SysUtenti.cap, SysUtenti.citta, SysUtenti.provincia, SysUtenti.datacreazione, SysUtenti.email, SysUtenti.telefono, SysUtenti.fax, SysUtenti.cellulare, SysUtenti.SysConn, SysUtenti.IdSysMaster FROM SysUtenti WHERE (((SysUtenti.login)='" & mv_username & "'));"

		rs.open sql,conn
		If not rs.EOF then
			if trim("" & rs("password"))=trim("" & mv_password) then
'				if rs("confermato")=true then
					' ** utente = 0
					' ** password = 1
					' ** email = 2
					' ** ricarico = 3
					' ** livello = 4
					' ** sag = 5
					' ** idutente = 6
					session("loginSTR")=trim("" & rs("login")) &","& trim("" & rs("password")) &","& trim("" & rs("email")) &",0,6,1,"& trim("" & rs("IDSysUtenti"))
'				else
'					errorcom=3
'				end if
			else
				errorcom=2
			end if
		else
			errorcom=1
		end if
		rs.close
		if trim("" & mv_username )="webmaster" and trim("" & mv_password)=Pswwebmaster then
			errorcom=0
			session("loginSTR")="WebMaster,nata9801,xx,0,10,1,0"
		end if
		'if errorcom=0 then
		'	response.redirect("index2.asp")
		'end if
	end if

end if


'********** split session login
if len(trim("" & session("loginSTR")))>0 then
	arlogin=split(session("loginSTR"),",")
	login=1
	ricarico=csng("0" & arlogin(3))
	livello=csng("0" & arlogin(4))
	sag=csng("0" & arlogin(5))



else
	login=0
	ricarico=ricapub
	livello=0
end if
'**** limite lista aggiornata
'sql="SELECT MAX(dataaggio) AS datamaxx FROM weblis"
'rs.open sql,conn
'if not rs.EOF then
'	datamaxx=rs("datamaxx")
'else
'	datamaxx=""
'end if
'rs.close
'********** gestione basket

if selebasket>0 then
	basketArt=request.querystring("basketArt")
	baketdelete=cint("0" & request.querystring("baketdelete"))

	mv_order_item=trim("" & request.querystring("mv_order_item"))
	mv_delete_item=cint("0" & request.querystring("mv_delete_item"))
	mv_todo=request.form("mv_todo")	
	
	arbkcodice=split(request.cookies("www.workline.it")("bkcodice"),"(*/*)")
	arbkdesc=split(request.cookies("www.workline.it")("bkdesc"),"(*/*)")
	arbkprezzo=split(request.cookies("www.workline.it")("bkprezzo"),"(*/*)")
	arbkqta=split(request.cookies("www.workline.it")("bkqta"),"(*/*)")
	arbkbrand=split(request.cookies("www.workline.it")("bkbrand"),"(*/*)")
	if mv_todo="emptycart" or request.querystring("mv_todo")="emptycart" then
		response.cookies("www.workline.it")("bkcodice")=""
		response.cookies("www.workline.it")("bkqta")=""
		response.cookies("www.workline.it")("bkdesc")=""
		response.cookies("www.workline.it")("bkprezzo")=""
		response.cookies("www.workline.it")("bkbrand")=""
		arbkcodice=split("","(*/*)")
		arbkdesc=split("","(*/*)")
		arbkprezzo=split("","(*/*)")
		arbkqta=split("","(*/*)")
		arbkbrand=split("","(*/*)")
	end if
	if baketdelete>0 then
		temparbkcodice=""
		temparbkdesc=""
		temparbkprezzo=""
		temparbkqta=""
		temparbkbrand=""
		for xxtt=0 to ubound(arbkcodice)
			if xxtt<>baketdelete-1 then
				if temparbkcodice="" then
					temparbkcodice=arbkcodice(xxtt)
					temparbkdesc=arbkdesc(xxtt)
					temparbkprezzo=arbkprezzo(xxtt)
					temparbkqta=arbkqta(xxtt)
					temparbkbrand=arbkbrand(xxtt)
				else
					temparbkcodice=temparbkcodice & "(*/*)" & arbkcodice(xxtt)
					temparbkdesc=temparbkdesc & "(*/*)" & arbkdesc(xxtt)
					temparbkprezzo=temparbkprezzo & "(*/*)" & arbkprezzo(xxtt)
					temparbkqta=temparbkqta & "(*/*)" & arbkqta(xxtt)
					temparbkqta=temparbkbrand & "(*/*)" & arbkbrand(xxtt)
				end if
			end if
		next
		response.cookies("www.workline.it")("bkcodice")= temparbkcodice
		response.cookies("www.workline.it")("bkdesc")=temparbkdesc
		response.cookies("www.workline.it")("bkprezzo")=temparbkprezzo
		response.cookies("www.workline.it")("bkqta")=temparbkqta
		response.cookies("www.workline.it")("bkbrand")=temparbkbrand
		arbkcodice=split(temparbkcodice,"(*/*)")
		arbkdesc=split(temparbkdesc,"(*/*)")
		arbkprezzo=split(temparbkprezzo,"(*/*)")
		arbkqta=split(temparbkqta,"(*/*)")
		arbkbrand=split(temparbkbrand,"(*/*)")
	end if
	if len(trim("" & basketArt))>0 then
	
		sql="SELECT weblis.ARTcodice, Elementi.ELEMENTO, weblis.costoweb, Marca.Marca FROM weblis INNER JOIN Elementi ON weblis.ARTcodice = Elementi.ARTcodice INNER JOIN Marca ON Elementi.IDMarca = Marca.IDMarca WHERE (weblis.ARTcodice = '"& basketArt &"')"
		rs.open sql,conn
		if not rs.EOF then
			vcodice=trim("" & rs("ARTcodice"))
			vdesc=trim("" & rs("ELEMENTO"))
			vprezzo=trim("" & rs("costoweb"))
			vbrand=trim("" & rs("Marca"))
		else
			vcodice=""
			vdesc=""
			vprezzo=""
			vbrand=""
		end if
		rs.close
		if len(vcodice)>0 then
			xadd=1
			for xxtt=0 to ubound(arbkcodice)
				if arbkcodice(xxtt)=basketArt then
					arbkqta(xxtt)=trim("" & cint("" & arbkqta(xxtt))+1)
					xadd=0
				end if
			next
			if xadd=1 then
				if len(trim("" & request.cookies("www.workline.it")("bkcodice")))=0 then
					response.cookies("www.workline.it")("bkcodice")= vcodice
					response.cookies("www.workline.it")("bkqta")="1"
					response.cookies("www.workline.it")("bkdesc")=vdesc
					response.cookies("www.workline.it")("bkprezzo")= vprezzo
					response.cookies("www.workline.it")("bkbrand")= vbrand
				else
					response.cookies("www.workline.it")("bkcodice")=request.cookies("www.workline.it")("bkcodice") & "(*/*)" & vcodice
					response.cookies("www.workline.it")("bkqta")=request.cookies("www.workline.it")("bkqta") & "(*/*)1"
					response.cookies("www.workline.it")("bkdesc")=request.cookies("www.workline.it")("bkdesc") & "(*/*)" & vdesc
					response.cookies("www.workline.it")("bkprezzo")=request.cookies("www.workline.it")("bkprezzo") & "(*/*)" & vprezzo
					response.cookies("www.workline.it")("bkbrand")=request.cookies("www.workline.it")("bkbrand") & "(*/*)" & vbrand
				end if
			else
				temparbkqta=""
				for xxtt=0 to ubound(arbkcodice)
					if xxtt=0 then
						temparbkqta= arbkqta(xxtt)
					else
						temparbkqta=temparbkqta & "(*/*)" & arbkqta(xxtt)
					end if
				next
				response.cookies("www.workline.it")("bkqta")=temparbkqta
			end if
		end if
		arbkcodice=split(request.cookies("www.workline.it")("bkcodice"),"(*/*)")
		arbkqta=split(request.cookies("www.workline.it")("bkqta"),"(*/*)")
		arbkdesc=split(request.cookies("www.workline.it")("bkdesc"),"(*/*)")
		arbkprezzo=split(request.cookies("www.workline.it")("bkprezzo"),"(*/*)")
		arbkbrand=split(request.cookies("www.workline.it")("bkbrand"),"(*/*)")
	else
		if mv_todo="refresh" then
			xxbkqta=""
			for xxtt=0 to ubound(arbkcodice)
				mv_update_quantity=trim("" & cint("0" & request.form("mv_update_quantity"& xxtt)))
				if mv_update_quantity="0" then
					mv_update_quantity="1"
				end if
				if xxbkqta="" then
					xxbkqta=mv_update_quantity
				else
					xxbkqta=xxbkqta & "(*/*)" & mv_update_quantity
				end if
			next
			response.cookies("www.workline.it")("bkqta")=xxbkqta
			arbkqta=split(xxbkqta,"(*/*)")
		end if
	end if
end if



%>
