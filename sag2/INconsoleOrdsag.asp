<style type="text/css">
	.rig_ordine {
		position:relative;
		float:left;
		top:0px;
		left:0px;
		width: 100%;
		height: 12px;
		cursor:pointer;
		border: 1px solid #666666;
		background:#c9cf22;
		color:#000000;
		padding:2px 2px 4px;
		font-family: Arial; 
		font-size: 1em;
		text-align:left
	}
	.rig_ordine:hover {
		background:#8ea52b;
		color:#ffffff
	}
	
	.rig_ordinesel {
		background:#66ffcc;
	}

	.rig_ordinepag {
		position:relative;
		float:left;
		top:0px;
		left:0px;
		width: 100%;
		height: 12px;
		cursor:pointer;
		border: 1px solid #666666;
		background:#ff6600;
		color:#000000;
		padding:2px 2px 4px;
		font-family: Arial; 
		font-size: 1em;
		text-align:left
	}
	.rig_ordinepag:hover {
		background:#8ea52b;
		color:#ffffff
	}
</style>
<script type="text/javascript">trselrig=0;</script>

<div style="position:absolute; left:160px; width:805px">
<img src="images/tit-gestordini.gif" alt="carrello" width="792" height="60" border="0">
<br>
<%
idordine=clng("0" & request.querystring("idordine"))
numprebolla=clng("0" & request.querystring("numprebolla"))
newfat=request.form("newfat")
sql="SELECT IDwebprebolla, numprebolla, Datainvio, emailinvio, tipopaga,datapaga FROM webprebolla WHERE (numprebolla = " & numprebolla &")"
rs.open sql,conn
if not rs.EOF then
	Datainvio=rs("Datainvio")
	emailinvio=rs("emailinvio")
	tipopaga=rs("tipopaga")
	datapaga=rs("datapaga")
end if
rs.close
sql="SELECT webprebolladet.numprebolla, webutenti.utente, webutenti.IDClienti, webutenti.idutente, webutenti.fintesta, webutenti.findirizzo, webutenti.fcap, webutenti.fcitta, webutenti.fprovincia, webutenti.telefono, webutenti.cellulare, webutenti.fnazione FROM webprebolladet INNER JOIN webordinidet ON webprebolladet.idordinedet = webordinidet.idordinedet INNER JOIN webordini ON webordinidet.IDordine = webordini.Idordine INNER JOIN webutenti ON webordini.Idutente = webutenti.idutente GROUP BY webprebolladet.numprebolla, webutenti.utente, webutenti.IDClienti, webutenti.idutente, webutenti.fintesta, webutenti.findirizzo, webutenti.fcap, webutenti.fcitta, webutenti.fprovincia, webutenti.telefono, webutenti.cellulare, webutenti.fnazione HAVING (webprebolladet.numprebolla = " & numprebolla &")"
rs.open sql,conn
if not rs.EOF then
	utente=rs("utente")
	IDClienti=clng("0" & rs("IDClienti"))
	idutente=clng("0" & rs("idutente"))
	Cognome=left(rs("utente"),30)
	Nome=""
	Rivendi=left(rs("fintesta"),50)
	Indirizzo=left(rs("findirizzo"),50)
	Citta=left(rs("fcap") &"-"& rs("fcitta"),30)
	Provincia=rs("fprovincia")
	if trim(rs("cellulare"))="" then
		Telefono=rs("telefono")
	else
		Telefono=rs("cellulare")
	end if
	RivPiva=""
end if
rs.close

if newfat="ok" then
	idditta=clng("0" & request.form("ditta"))
	datafat=request.form("datafat")
	numfat=trim(request.form("numfat"))
	vimpnoiv=csng(" " & request.form("vimpnoiv"))
	vimporto=csng(" " & request.form("vimporto"))
	vrig=cint("0" & request.form("vrig"))
	
	if idditta>0 and isDate(datafat) and len(numfat)>0 then
		sql="SELECT Tipo FROM Ditte WHERE (IDDitta = " & idditta & ")"
		rs.open sql,conn
		if not rs.EOF then
			vgenere=cint("0" & rs("Tipo"))
		end if
		rs.close
		sql = "INSERT INTO Fatture ( IDDitta, Data, NumeroFat, impnoiv, Importo, Descrizione, Genere, IDAz ) VALUES(" & idditta & ", '" & DateForSQL(cdate(datafat)) & "', '" & replace(numfat, "'", "''") & "', " & replace(int(vimpnoiv*100)/100,",",".") & ", " & replace(int(vimporto*100)/100,",",".") & ", 'Web : preb." & numprebolla & " ', " & vgenere & "," & IDAz & ");"
		'response.write(sql)
		rs.open sql,conn
		sql="SELECT MAX(IDMastro) AS Mmax FROM Fatture WHERE (IDAz = " & IDAz & ")"	
		rs.open sql,conn
		if not rs.EOF then
			IDFat=clng("0" & rs("Mmax"))
		end if
		rs.close



		sql = "SELECT Proggressivi.CodMaga FROM Proggressivi WHERE (IDAz=" & IDAz & ")"
		rs.open sql,conn
		vCodic=clng("0" & rs("CodMaga"))
		rs.close
		t=1
		redim aridorddet(vrig), arstrart(vrig), arstrartcount(vrig)
		do while t < vrig+1
			idordinedet=clng("0" & request.form("idordinedet"& t))
			vArtcodice=trim(request.form("vArtcodice"& t))
			vdescrizione=trim(request.form("vdescrizione"& t))
			impoart=csng("0" & request.form("impoart"& t))
			vqta=cint("0" & request.form("vqta"& t))
			sql="SELECT Elementi.IDELEMENTO, Elementi.IDTIPO, Tipo.TIPO FROM Elementi INNER JOIN Tipo ON Elementi.IDTIPO = Tipo.IDTIPO WHERE (Elementi.IDAz = " & IDAz & ") AND (Elementi.ARTcodice = '" & vArtcodice & "')"
			rs.open sql,conn
			IDELEMENTO=rs("IDELEMENTO")				
			IDTIPO=rs("IDTIPO")				
			TIPO=rs("TIPO")				
			rs.close
			
			aridorddet(t)=idordinedet
			xstr=""
			for xq=1 to vqta
				vCodic=vCodic+1
				sql ="INSERT INTO Merce ( IDFat, Codice, TIPO, ELEMENTO, Importo, IDTIPO, IDELEMENTO,IDAz) VALUES(" & IDFat & "," & vCodic  & ",'" & replace(TIPO, "'", "''") & "','" & replace(vdescrizione, "'", "''") & "'," & replace(int(impoart*100)/100,",",".") & "," & IDTIPO & "," & IDELEMENTO & "," & IDAz & ")"
				'response.write(sql)
				rs.open sql,conn
				if xstr<>"" then
					xstr=xstr & ","
				end if
				xstr=xstr & vCodic
			next
			arstrart(t)=xstr
			arstrartcount(t)=vqta
			t=t+1
		loop

		sql="UPDATE Proggressivi SET Proggressivi.CodMaga = " & vCodic & " WHERE (IDAz=" & IDAz & ")"
		'response.write(sql)
		rs.open sql,conn

		
	end if
	

	


end if


if IDClienti>0 then
	sql="SELECT IDClienti, Cognome, Nome, Rivendi, Indirizzo, Citta, Provincia, Telefono, RivPiva FROM Anagrafico WHERE (IDClienti = " & IDclienti & ")"
	rs.open sql,conn
	if not rs.EOF then
		Cognome=rs("Cognome")
		Nome=rs("Nome")
		Rivendi=rs("Rivendi")
		Indirizzo=rs("Indirizzo")
		Citta=rs("Citta")
		Provincia=rs("Provincia")
		Telefono=rs("Telefono")
		RivPiva=rs("RivPiva")
	end if
	rs.close

end if
if request.form("confmod")="new" then
	if IDClienti=0 then
		sql ="INSERT INTO Anagrafico (Cognome, Nome, Indirizzo, Citta, Provincia, Telefono, RivPiva, Rivendi, IDAz) VALUES('" & replace(Cognome, "'", "''") & "','" & replace(Nome, "'", "''") & "','" & replace(Indirizzo, "'", "''") & "','" & replace(Citta, "'", "''") & "','" & replace(Provincia, "'", "''") & "','" & replace(Telefono, "'", "''") & "','" & replace(RivPiva, "'", "''") & "','" & "','" & replace(Rivendi, "'", "''") & "'," & IDAz & ")"
		'response.write(sql)
		rs.open sql,conn
		sql="SELECT MAX(IDClienti) AS Mmax FROM Anagrafico WHERE (IDAz = " & IDAz & ")"
		rs.open sql,conn
		IDClienti=clng("0" & rs("Mmax"))
		rs.close
		sql = "UPDATE webutenti SET webutenti.IDClienti = " & IDClienti & " WHERE (idutente = " & idutente & ")"
		rs.open sql,conn
	end if
	
	sql="SELECT Proggressivi.* FROM Proggressivi WHERE (IDAz=" & IDAz & ")"
	rs.open sql,conn
	If IsNull(rs("numordine")) Then
    	vAnno = Year(Date())
    	vNeeNum = 1
    Else
    	vAnno = cint(Left(rs("numordine"), 5))
    	vNeeNum = rs("numordine") + 1 - cint(Left(rs("numordine"), 5)) * 10000
   	End If
   	ivabase=cint("0" & rs("ivabase"))
	rs.close
	numerosche=(vAnno * 10000) + vNeeNum
	sql="SELECT SUM(orqta * orprezzo) AS totord FROM webordinidet WHERE (IDordine = " & idordine & ")"
	rs.open sql,conn
	Daresche=csng("" & rs("totord"))
	datasche=datainvio
	rs.close
	Impnoivsche=int(Daresche/((ivabase/100)+1)*100)/100
	
	Operazionesche=1
	noteordsche=""
	noterigasche="Web - prebol: " & numprebolla & "(ord.:" & idordine  & ")"
	generesche=0
	
	
	sql ="INSERT INTO Scheda (  IDCliente, Numero, Data, Operazione, Impnoiv, Dare, [Note Ordine], noteriga, Genere, IDAz) VALUES(" & IDClienti & "," & numerosche & ",'" & DateForSQL(cdate(datasche)) & "'," & Operazionesche & "," &  replace(int(Impnoivsche*100)/100,",",".") & "," &  replace(int(Daresche*100)/100,",",".") & ",'" & replace(noteordsche, "'", "''") & "','" & replace(noterigasche, "'", "''") & "'," & generesche & "," & IDAz & ")"
	'response.write(sql)
	rs.open sql,conn
	
	sql="UPDATE Proggressivi SET Proggressivi.NumOrdine = " & (vAnno * 10000) + vNeeNum &" WHERE (IDAz=" & IDAz & ")"
	rs.open sql,conn

	sql="SELECT MAX(IdRiga) AS Mmax FROM Scheda WHERE (IDAz = " & IDAz & ")"
	rs.open sql,conn
	IDord=clng("0" & rs("Mmax"))
	rs.close
	
	sql="SELECT idordinedet FROM webprebolladet WHERE (numprebolla = " & numprebolla & ")"
	rs.open sql,conn

	do while not rs.EOF

		vliscodmaga=request.form("liscodmaga" & rs("IDordinedet"))
'response.write(vliscodmaga & "<br>")

		arliscodmaga=split("0," & vliscodmaga,",")
		xx=1
		do while xx<Ubound(arliscodmaga)+1
response.write("arliscodmaga: " &arliscodmaga(xx) & "<br>")
			if cint("0" & arliscodmaga(xx))>0 then
				sql = "UPDATE Merce SET Merce.IDOrdine = " & IDOrd & ",Merce.IDCliente = " & IDClienti & ", Merce.posizione = 1 WHERE (((Merce.Codice)=" & arliscodmaga(xx)& ") AND ((Merce.IDAz)=" & IDAz & "));"
				'rs2.open sql,conn
response.write(sql & "<br>")
			end if
		  	xx=xx+1
		loop
		rs.movenext
	loop
	rs.close


	IDDaAv=0
	tipopaga=request.form("tipopaga")
	if tipopaga="CT" then
		Operazione=7
	end if
	if tipopaga="BO" then
		Operazione=18
	end if
	if tipopaga="AB" then
		Operazione=8
	end if
	if Operazione>0 then
		sql ="INSERT INTO DaAv ( IDCliente, Data, Operazione, Descrizione, Dare, Avere, IDAz ) VALUES(" & IDClienti & ", '" & DateForSQL(ctade(datapaga)) & "', " & Operazione & ", 'Web - prebol: " & numprebolla & "(ord.:" & idordine  & ")', 0, " & replace(int(Daresche*100)/100,",",".") & "," & IDAz & ")"
		'rs.open sql,conn
		sql="SELECT MAX(IDDaAv) AS Mmax FROM DaAv WHERE (IDAz = " & IDAz & ")"
		rs.open sql,conn
		IDDaAv=clng("0" & rs("Mmax"))
		rs.close

	end if

	sql = "UPDATE webprebolla SET webprebolla.IdRiga = " & IDOrd & ", webprebolla.IDdaav = " & IDDaAv & " WHERE (numprebolla = " & numprebolla & ")"
	rs.open sql,conn

end if
%>
<div style="position:relative;">
<form name="selordine" id="formselordine" action="index.asp?page=console&consoleact=21&idordine=<%response.write(idordine)%>&numprebolla=<%response.write(numprebolla)%>" method="POST" style="spacing:0px">

<div style="position:absolute; top:0px; left:0px; width: 250px; height: 20px;border: 1px solid #666666;padding:2px 5px 0px"><b>Contabilizzazione prebolla N°<%response.write(numprebolla)%></b></div>
<div style="position:absolute; top:0px; left:260px; width: 400px; height: 20px;border: 1px solid #666666;padding:2px 5px 0px"><b>prebolla inviata il <%response.write(Datainvio)%> a <%response.write(emailinvio)%></b></div>
<div style="position:absolute; top:25px; left:0px; width: 250px; height: 70px;border: 1px solid #666666;padding:2px 5px 0px">
<b><%if IDClienti>0 then Response.write("Cliente Già esistente") else response.write("Cliente verrà creato") end if%></b><br>
Cliente : <%response.write(Cognome & " " & Nome & "(" & Rivendi & ")")%><br>
Indirizzo: <%response.write(Indirizzo)%><br>
Citta: <%response.write(Citta & "(" & Provincia & ")")%><br>
Telefono: <%response.write(Telefono)%><br>

</div>
<div class="rig_ordine" style="position:absolute; top:60px; left:300px; width: 110px; height: 18px;border: 1px solid #666666;padding:2px 5px 0px"  onclick="FRsub1.location.href='INconsoleOrdsagsub.asp?newfat=1&numprebolla=<%response.write(numprebolla)%>&idordine=<%response.write(idordine)%>'">Crea fattura acquisto</div>

<div style="position:absolute;  overflow: auto; top:100px;left:0px; width: 720px; height: 130px; border: 1px solid #666666;font-family: Arial; font-size: 1em;">
	<table id="tableartopre<%response.write(numprebolla)%>" border="1" width="100%" cellspacing="1">
		<tr style="padding:0px" >
			<td style="text-align:center"><b>Codice</b></td>
			<td style="text-align:center"><b>Descrizione</b></td>
			<td style="text-align:center"><b>Brand</b></td>
			<td style="text-align:center"><b>Q.tà</b></td>
			<td style="text-align:center"><b>Prezzo</b></td>
			<td style="text-align:center"><b>disp</b></td>
			<td style="text-align:center"><b>Selez</b></td>
		</tr>

	<%
	sql="SELECT webordinidet.IDordinedet, webordinidet.orcodice, webordinidet.ordesc, webordinidet.orbrand, webordinidet.orqta, webordinidet.orprezzo, COUNT(Elementi.IDELEMENTO) AS Maga FROM Elementi INNER JOIN Merce ON Elementi.IDELEMENTO = Merce.IDElemento RIGHT OUTER JOIN webprebolladet INNER JOIN webordinidet ON webprebolladet.idordinedet = webordinidet.idordinedet ON Elementi.ARTcodice = webordinidet.orcodice WHERE (webprebolladet.numprebolla = " & numprebolla &") GROUP BY webordinidet.IDordinedet, webordinidet.orcodice, webordinidet.ordesc, webordinidet.orbrand, webordinidet.orqta, webordinidet.orprezzo"
	'response.write(sql)
	rs.open sql,conn
	rig=0
	totsele=0
	totqta=0
	do while not rs.EOF
		rig=rig+1
		if newfat="ok" then
			xliscodmaga=arstrart(rig)
			xselezliscod=arstrartcount(rig)
		else
			xliscodmaga=""
			xselezliscod=0
		end if
		totsele=totsele+xselezliscod
		%>
		<tr class="rig_ordine" id="xrigord<%response.write(rs("IDordinedet"))%>" style="pointer:cursor;padding:0px" onclick="FRsub1.location.href='INconsoleOrdsagsub.asp?Artcodice=<%response.write(rs("orcodice"))%>&IDordine=<%response.write(rs("IDordinedet"))%>'; $(this).addClass('rig_ordinesel'); $('#xrigord'+trselrig).removeClass('rig_ordinesel'); trselrig=<%response.write(rs("IDordinedet"))%>; ">
			<td style="width:50"><%response.write(rs("orcodice"))%></td>
			<td><%response.write(rs("ordesc"))%></td>
			<td><%response.write(rs("orbrand"))%></td>
			<td><%response.write(rs("orqta"))%></td>
			<td style="text-align:right"><%response.write(formatnumber(csng(rs("orprezzo")),2))%></td>
			<td><%response.write(rs("Maga"))%><input type="hidden" id="liscodmaga<%response.write(rs("IDordinedet"))%>" name="liscodmaga<%response.write(rs("IDordinedet"))%>" value="<%response.write(xliscodmaga)%>"><input type="hidden" id="selezliscod<%response.write(rs("IDordinedet"))%>" value="<%response.write(xselezliscod)%>"><input type="hidden" id="vqta<%response.write(rs("IDordinedet"))%>" value="<%response.write(rs("orqta"))%>"></td>
			<td style="text-align:right" id="tdselezliscod<%response.write(rs("IDordinedet"))%>"><%response.write(xselezliscod)%></td>
		</tr>

		<%
		totqta=totqta+cint("0" & rs("orqta"))
		rs.movenext
	loop
	rs.close
	%>
	</table>
</div>
<input type="hidden" id="totqta" value="<%response.write(totqta)%>">
<input type="hidden" id="totsele" value="<%response.write(totsele)%>">
<div style="position:absolute; top:500px; left:0px; width: 770px; height: 100px;border: 1px solid #666666;padding:2px 5px 0px"><b>Pagamento effettuato dal cliente</b>
<%
sql="SELECT tipopaga FROM webprebolla WHERE (numprebolla = " & numprebolla &")"
rs.open sql,conn
if not rs.EOF then
	tipopaga=rs("tipopaga")
end if
rs.close
txttipopaga="Da pagare"
if tipopaga="CT" then
	txttipopaga="pagato con Carta Credito"
end if
if tipopaga="CB" then
	txttipopaga="pagato tramite corriere"
end if
if tipopaga="BO" then
	txttipopaga="pagato con Bonifico Bancario"
end if
if tipopaga="AB" then
	txttipopaga="pagamento concordato"
end if
%>
<div style="position:absolute; top:20px; left:0px; width: 770px;"><%response.write(txttipopaga)%></div>
</div>
<div style="display:block; position:absolute; top:240px; left:0px; width: 770px; height: 250px;">
	<iframe id="FRsub1" name="FRsub1" width="770" height="250" src="" border="0" frameborder="0"></iframe></div>				

<div class="rig_ordine" Id="tastsubmit" style="position:absolute; top:280px; left:500px; width: 110px; height: 18px;border: 1px solid #666666;padding:2px 5px 0px"  onclick="formselordine.submit();">Contabilizza</div>
<div id="discontab" style="display:block; position:absolute; filter: alpha(opacity=70); -moz-opacity: 1.0; opacity: 1.0; background-color: #EEEEEE; top:280px; left:500px; width: 110px; height: 18px;border: 1px solid #666666;padding:2px 5px 0px" ></div>

<input type="hidden" name="tipopaga" value="<%response.write(tipopaga)%>">
<input type="hidden" name="confmod" value="new">

</form>	
</div>
</div>