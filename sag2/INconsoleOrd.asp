<!-- main column -->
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

<div style="position:absolute; left:160px; width:805px">
<img src="images/tit-gestordini.gif" alt="carrello" width="792" height="60" border="0">
<br>
<%
filordini=int("0" & request.form("filordini"))
selordine=cint("0" & request.querystring("selordine"))
xidordine=clng("0" & request.querystring("idordine"))
delprebolla=clng("0" & request.querystring("delprebolla"))
invprebemail=cint("0" & request.querystring("invprebemail"))
xnumprebolla=clng("0" & request.querystring("numprebolla"))
if xnumprebolla>0 then
	prebpaga=request.querystring("prebpaga")
	prebemail=request.querystring("prebemail")
	if len(prebemail)>0 then	
'************** invio email prebolla	
		if emailprebolla(xnumprebolla) then
			sql = "UPDATE webprebolla SET webprebolla.Datainvio= '" & DateForSQL(date()) & "', webprebolla.emailinvio= '" & replace(prebemail, "'", "''") & "' WHERE (((webprebolla.numprebolla)=" & xnumprebolla & "));"
			rs.open sql,conn
		end if
	end if
	if len(prebpaga)>0 then	
		datapaga=request.querystring("datapaga")
		if not isdate(datapaga) then
			datapaga=date() & ""
		end if
		sql="SELECT IDdaav, datapaga FROM webprebolla WHERE (numprebolla = " & xnumprebolla & ")"	
		rs.open sql,conn
		IDdaav=clng("0" & rs("IDdaav"))
		rs.close
		if prebpaga="NO" then
			prebpaga=""
			sql = "UPDATE webprebolla SET webprebolla.tipopaga= '" & prebpaga &"', webprebolla.datapaga = '', webprebolla.IDdaav = 0 WHERE (((webprebolla.numprebolla)=" & xnumprebolla & "));"
			rs.open sql,conn
			if IDdaav>0 then
				sql ="DELETE FROM DaAv WHERE (IDDaAv = " & IDDaAv & ");"
				rs.open sql,conn
				IDDaav=0
			end if
		else
			sql = "UPDATE webprebolla SET webprebolla.tipopaga= '" & prebpaga &",webprebolla.datapaga = '" & DateForSQL(cdate(datapaga)) & "' WHERE (((webprebolla.numprebolla)=" & xnumprebolla & "));"
			rs.open sql,conn
			if IDdaav>0 then
				sql = "UPDATE DaAv SET DaAv.Data= '" & DateForSQL(cdate(datapaga)) & "' WHERE (IDDaAv = " & IDDaAv & ");"
				rs.open sql,conn
			end if
		end if
	end if
end if

if selordine=1 then
	addrigadesc=trim(request.form("addrigadesc"))
	addrigaprezzo=csng("" & request.form("addrigaprezzo"))
	editidordinedet=clng("0" & request.form("editidordinedet"))
	
	if len(addrigadesc)>0 then
		sql="INSERT INTO webordinidet (IDordine, orcodice, ordesc, orbrand, orqta, orprezzo,IDAz ) "
		sql=sql & "VALUES (" & xidordine & ",'','"& replace(addrigadesc, "'", "''") &"','',1," & replace(csng("0" & replace(addrigaprezzo,"""","")),",",".") & "," & IDAz & " );"
		rs.open sql,conn
	end if
	if editidordinedet>0 then
		sql = "UPDATE webordinidet SET webordinidet.ordesc = '" & replace(request.form("editrigadesc"), "'", "''") & "', webordinidet.orprezzo= " & replace(int(csng("0" & request.form("editrigaprezzo"))*100)/100,",",".") & " WHERE (((webordinidet.idordinedet)=" & editidordinedet & "));"
		rs.open sql,conn
	else
		sql="SELECT ISNULL(MAX(numprebolla), 0) AS Mmax FROM webprebolla WHERE (IDAz =" & IDAz & ")"
		rs.open sql,conn
		newnumbolla=clng("0" & rs("Mmax"))+1
		rs.close
		sql="INSERT INTO webprebolla(numprebolla,IDAz) values(" & newnumbolla & "," & IDAz & ")"
		rs.open sql,conn
		For i = 1 To Request.Form.Count
			if left(Request.Form.Key(i),3)="sel" then
				sql="INSERT INTO webprebolladet(idordinedet, numprebolla,IDAz) values(" & Request.Form.Item(i) & "," & newnumbolla & "," & IDAz & ")"
				rs.open sql,conn
		'response.write(sql)
		'response.write(Request.Form.Key(i) & "-" )
		'response.write(Request.Form.Item(i) & "<BR>")
			end if
		Next
	end if
end if
if delprebolla>0 then
	sql ="DELETE FROM webprebolla WHERE (((webprebolla.numprebolla)=" & delprebolla & ") AND ((webprebolla.IDAz)=" & IDAz & "));"
	rs.open sql,conn
	sql ="DELETE FROM webprebolladet WHERE (((webprebolladet.numprebolla)=" & delprebolla & ") AND ((webprebolladet.IDAz)=" & IDAz & "));"
	rs.open sql,conn
	'response.write(sql)

end if
%>

<form name="filordine_form" method="post" action="index.asp?page=gestordini">
	<input type="hidden" name="mv_filordine" value="submit">
<table border="0" width="100%" >
	<tr>
		<td width="35" bgcolor="#FFFFFF" >&nbsp;</td>
		<td bgcolor="#C0C0C0" colspan="2">
		visualizza :
		<select name="filordini" size="1" style="font-family: Verdana; font-size: 10px" onchange="this.form.submit();" >
	<option value="0" <%if filordini=0 then response.write("selected") end if%>>ordini aperti</option>
	<option value="4" <%if filordini=4 then response.write("selected") end if%>>ordini chiusi</option>
	</select>
		
		</td>
	</tr>
	<tr>
		<td width="35" bgcolor="#FFFFFF" ></td>
		<td bgcolor="#C0C0C0" width="400">Numero/data ordine</td>
		<td bgcolor="#C0C0C0" >Stato ordine</td>
	</tr>
</table>
</form>
<ul id="console_utentilist">
<%	
'idutente=arlogin(5)
'email=arlogin(2)
'ricarico=arlogin(3)
	if con_listfrom=0 then
		con_listfrom=1
		con_listto=10
	end if
	sql="SELECT COUNT(IdOrdine) AS totrighe FROM webordini"
	rs.open sql,conn
	if rs.EOF then
		Totrighe=0
	else
		Totrighe=clng("0" & rs("totrighe"))
	end if
	rs.close
	'sql="SELECT webordini.Idordine, webordini.ordataordine, webordini.oremail, webordini.orricarico, webordini.orfintesta, webordini.orfintesta1, webordini.orfintesta2, webordini.orfindirizzo, webordini.orfcap, webordini.orfcitta, webordini.orfprovincia, webordini.orfiva, webordini.orfcf, webordini.orsintesta, webordini.orsintesta1, webordini.orsintesta2, webordini.orsindirizzo, webordini.orscap, webordini.orscitta, webordini.orsprovincia, webordini.ortelefono, webordini.orcellulare, webordini.orfax, webordini.oremail2, webordini.shipmode, webordini.tipopaga, webordini.pagaok, webordini.evasione, ISNULL(webordini.orstato, 0) AS orstato, webutenti.utente, webutenti.IDClienti FROM webordini INNER JOIN webutenti ON webordini.Idutente = webutenti.idutente"
	sql="SELECT webordini.Idordine, webordini.ordataordine, webordini.oremail, webordini.orricarico, webordini.orfintesta, webordini.orfintesta1, webordini.orfintesta2, webordini.orfindirizzo, webordini.orfcap, webordini.orfcitta, webordini.orfprovincia, webordini.orfiva, webordini.orfcf, webordini.orsintesta, webordini.orsintesta1, webordini.orsintesta2, webordini.orsindirizzo, webordini.orscap, webordini.orscitta, webordini.orsprovincia, webordini.ortelefono, webordini.orcellulare, webordini.orfax, webordini.oremail2, webordini.ornote, webordini.shipmode, webordini.tipopaga, webordini.pagaok, webordini.evasione, ISNULL(webordini.orstato, 0) AS orstato, webutenti.utente, webutenti.IDClienti, ISNULL(derivedtbl_1.tipopaga, '') AS tipopa, derivedtbl_2.IDRiga, ISNULL(derivedtbl_1.pagasosp, '') AS pagaso FROM webordini INNER JOIN webutenti ON webordini.Idutente = webutenti.idutente LEFT OUTER JOIN (SELECT webordinidet_1.IDordine, MIN(ISNULL(webprebolla_1.IdRiga, 0)) AS IDRiga FROM webprebolladet AS webprebolladet_1 INNER JOIN webprebolla AS webprebolla_1 ON webprebolladet_1.numprebolla = webprebolla_1.numprebolla INNER JOIN webordinidet AS webordinidet_1 ON webprebolladet_1.idordinedet = webordinidet_1.idordinedet GROUP BY webordinidet_1.IDordine) AS derivedtbl_2 ON webordini.Idordine = derivedtbl_2.IDordine LEFT OUTER JOIN (SELECT webordinidet.IDordine, MAX('p' + webprebolla.tipopaga) AS tipopaga, MIN('p' + webprebolla.tipopaga) AS pagasosp FROM webprebolladet INNER JOIN webordinidet ON webprebolladet.idordinedet = webordinidet.idordinedet INNER JOIN webprebolla ON webprebolladet.numprebolla = webprebolla.numprebolla GROUP BY webordinidet.IDordine) AS derivedtbl_1 ON webordini.Idordine = derivedtbl_1.IDordine "
	if filordini>=4 then
		sql=sql & " WHERE (ISNULL(orstato, 0) = "& filordini &") AND (webutenti.IDAz = " & IDAz & ")"
	else
		sql=sql & " WHERE (ISNULL(orstato, 0) <4) AND (webutenti.IDAz = " & IDAz & ")"
	
	end if
	if trim("" & con_order)<>"" then
		sql=sql & " ORDER BY "& con_order
	end if
	'response.write(sql)	

	rs.open sql,conn
	for xriga=1 to listfrom-1
		rs.movenext
	next
	%>

	<table border="0" width="100%" id="table1" >
	<%
	do while not rs.EOF
		idordine=rs("IDOrdine")
		oremail=rs("oremail")
		IDClienti=clng("0" & rs("IDClienti"))
		tipopa=trim(rs("tipopa"))
		pagaso=trim(rs("pagaso"))
		IDriga=clng("0" & rs("IDriga"))
		vorstato="Nuovo, prebolle da creare"
		vorcolor="#ff0000"
		if len(tipopa)>1 then
			if pagaso=tipopa then
				vorstato="ordine completamente pagato"
				vorcolor="#c9cf22"
			else
				vorstato="ordine parzialmente pagato"
				vorcolor="#ffcc00"
			end if
		else
			if tipopa="p" then
				vorcolor="#ff6600"
				vorstato="ordine completamente da pagare"
			end if
		end if
		if IDriga>0 then 
			vcolorcontab="#c9cf22"
			vtxtcontab="Contabilizzato"
		else
			vcolorcontab="#ff6600"
			vtxtcontab="da contabilizzare"
		end if
	%>
	<tr>
		<td class="rig_ordine" style="pointer:cursor;" onclick="$('#rig_ordsub<%response.write(idordine)%>').toggle();">
		<div style="float:left;"><%response.write(right("000000" & trim(idordine),6) & " - " & trim(rs("ordataordine")))%></div>
		<div style="position:relative; float:left; left:100px;"><%
		response.write(rs("utente")) 
		if IDClienti>0 then 
			response.write(" - (già cliente)")
		end if 
		%></div>
		<div style="position:relative; float:left; left:300px; width:170px; height:18px;border: 1px solid #666666;padding:2px 5px 0px;background-color: <%response.write(vorcolor) %>;"><%response.write(vorstato) %></div>
		<div style="position:relative; float:left; left:310px; width:100px; height:18px;border: 1px solid #666666;padding:2px 5px 0px;background-color: <%response.write(vcolorcontab)%>;"><%response.write(vtxtcontab) %></div>
		</td>
	</tr>
	<tr id="rig_ordsub<%response.write(idordine)%>" style="display:none">
	<td>			
		<form name="selordine" id="formselordine" action="index.asp?page=console&consoleact=2&selordine=1&idordine=<%response.write(idordine)%>" method="POST" style="spacing:0px">

			<table border="1" cellpadding="0" width="100%" style="border-collapse: collapse">
			<tr>
			<td align="center"><b>Sel</b></td>
			<td align="center"><b>Prebolla</b></td>
			<td align="center"><b>Codice</b></td>
			<td align="center"><b>Descrizione</b></td>
			<td align="center"><b>Q.tà</b></td>
			<td align="center"><b>Prezzo</b></td>
			<td align="center"><b>Totale</b></td>
			</tr>

			<%
			sql="SELECT webordinidet.idordinedet, webordinidet.IDordine, webordinidet.orcodice, webordinidet.ordesc, webordinidet.orbrand, webordinidet.orqta, webordinidet.orprezzo, webprebolladet.numprebolla FROM webordinidet LEFT OUTER JOIN webprebolladet ON webordinidet.idordinedet = webprebolladet.idordinedet WHERE (webordinidet.IDordine =  " & trim(rs("IDOrdine")) & ")"
			'response.write(sql)
			rs2.open sql,conn
			totordi=0
			do while not rs2.EOF
				numprebolla=clng("0" & rs2("numprebolla"))
			%>
			<tr style="<%if numprebolla>0 then response.write("background:#99ff66") end if%>;" >
			<td align="center"><%if numprebolla=0 then%><input type="checkbox" name="sel_<%response.write(rs2("idordinedet"))%>" value="<%response.write(rs2("idordinedet"))%>" style="width: 10px; height: 10px;cursor:pointer" ><%end if%></td>
			<td align="center"><%response.write(rs2("numprebolla"))%></td>
			<td align="center"><%response.write(trim(rs2("orcodice")))%></td>
			<td align="center" style="cursor:pointer" onclick="$('#tdeditriga<%response.write(idordine)%>').css('display','block');$(this).css('background','#cccccc');$('#tastaggriga<%response.write(idordine)%>').css('display','none');$('#editrigadesc<%response.write(idordine)%>').val('<%response.write(trim(rs2("ordesc")))%>');$('#editrigaprezzo<%response.write(idordine)%>').val('<%response.write(csng("0" & rs2("orprezzo")))%>');$('#editidordinedet<%response.write(idordine)%>').val('<%response.write(rs2("idordinedet"))%>');"><%response.write(trim(rs2("ordesc")))%></td>
			<td align="center"><%response.write(trim(rs2("orqta")))%></td>
			<td align="center"><%response.write(formatnumber(csng("0" & rs2("orprezzo"))))%></td>
			<td align="center"><%response.write(formatnumber(csng("0" & rs2("orqta"))*csng("0" & rs2("orprezzo"))))%></td>
			</tr>			
			<%
			totordi=totordi+csng("0" & rs2("orqta"))*csng("0" & rs2("orprezzo"))
			rs2.movenext
			loop
			rs2.close
			%>
			
			<tr id="tdaddriga<%response.write(idordine)%>" style="display:none">
			<td align="right" colspan="3"><div class="ute_tasto" style="float:left;left:0px" onclick="formselordine.submit()" >Aggiungi</div></td>
			<td align="center"><b>
			<input type="text" name="addrigadesc" value="" size="50" maxlength="50" style="font-size: 10px; font-family: Arial; background-color:#CCFF66"></b></td>
			<td ></td>
			<td align="center"><b><input type="text" name="addrigaprezzo" value="0" size="10" style="font-size: 10px; font-family: Arial; background-color:#CCFF66"></b></td>
			</tr>
			
			<tr id="tdeditriga<%response.write(idordine)%>" style="display:none">
			<td align="right" colspan="3"><div class="ute_tasto" style="float:left;left:0px" onclick="formselordine.submit()" >modifica</div></td>
			<td align="center"><b>
			<input type="text" id="editrigadesc<%response.write(idordine)%>" name="editrigadesc" value="" size="50" maxlength="50" style="font-size: 10px; font-family: Arial; background-color:#CCFF66"></b></td>
			<td ><input type="hidden" id="editidordinedet<%response.write(idordine)%>" name="editidordinedet" value=""></td>
			<td align="center"><b><input type="text" id="editrigaprezzo<%response.write(idordine)%>" name="editrigaprezzo" value="0" size="10" style="font-size: 10px; font-family: Arial; background-color:#CCFF66"></b></td>
			</tr>
			
			<tr>
			<td align="right"><div id="tastaggriga<%response.write(idordine)%>" class="ute_tasto" style="float:left;left:0px;width: 70px;" onclick="$('#tdaddriga<%response.write(idordine)%>').css('display','block');$(this).css('display','none')" >Aggiungi riga</div></td>
			<td align="right" colspan="5"><b>Totale Ordine</b></td>
			<td align="center"><b><%response.write(formatnumber(totordi))%></b></td>
			</tr>
			
			
			<tr>
			<td colspan="7" height="200" valign="top">
				<div style="position:relative;">
				<div id="winpaga" style="absolute:absolute;  width: 290px; height: 20px; border: 1px solid #666666;background:#99ff66">
					<div  style="position:absolute; top:2px; left:0px; width: 300px; padding-left:3px; height: 23px; font-family: Arial; font-size: 1em;"> Pagamento richiesto : 
					<%
					tipopaga=trim(rs("tipopaga"))
					pagaok=rs("pagaok")
					evasione=rs("evasione")
				
					Select Case tipopaga
					case "CD" 
						response.write("Carta di credito")
					case "CT" 
						response.write("Contrasegno corriere")
					case "BO" 
						response.write("Bonifico bancario")
					case "AB" 
						response.write("Pagamento concordato")
					end select


					%>
					</div>
				</div>
				
				<div style="position:absolute; left:0px; top:21px; width: 150px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 1em;background:<%if evasione ="Evasione totale" then response.write("#ff6600") else response.write("#99ff66") end if%>">Richiesta <% response.write(evasione)%></div>
				
				<div class="ute_tasto" style="position:absolute; top:25px; left:155px; width: 50px; height: 10px; " onclick="$('#divornote').css('display','block');$('#divordati').css('display','none');" >Note</div>
				<div class="ute_tasto" style="position:absolute; top:25px; left:210px; width: 50px; height: 10px; " onclick="$('#divordati').css('display','block');$('#divornote').css('display','none');" >Dati</div>

				<div Id="divornote" style="position:absolute; overflow: auto; left:0px; top:42px; width: 290px; height: 150px; border: 1px solid #666666;font-family: Arial; font-size: 1em;"><% response.write(trim(rs("ornote")))%></div>
				<div Id="divordati" style="display:none; position:absolute; overflow: auto; left:0px; top:42px; width: 290px; height: 150px; border: 1px solid #666666;font-family: Arial; font-size: 1em;">
				<b>Dati Fatturazione:</b><br>
				<% response.write(trim(rs("orfintesta")))%><br>
				<% if trim(rs("orfintesta1"))<>"" then response.write(trim(rs("orfintesta1")) & "<br>") end if%>
				<% if trim(rs("orfintesta2"))<>"" then response.write(trim(rs("orfintesta2")) & "<br>") end if%>
				<% response.write(trim(rs("orfindirizzo")))%><br>
				<% response.write(rs("orfcap") & " - " & rs("orfcitta") & " (" & rs("orfprovincia") & ")")%><br>
				<b>Dati Spedizione:</b><br>
				<% response.write(trim(rs("orsintesta")))%><br>
				<% if trim(rs("orsintesta1"))<>"" then response.write(trim(rs("orsintesta1")) & "<br>") end if%>
				<% if trim(rs("orsintesta2"))<>"" then response.write(trim(rs("orsintesta2")) & "<br>") end if%>
				<% response.write(trim(rs("orsindirizzo")))%><br>
				<% response.write(rs("orscap") & " - " & rs("orscitta") & " (" & rs("orsprovincia") & ")")%><br>
				</div>
				
				
				
				
				
				<div style="position:absolute; left:300px; top:0px;  width: 150px; height: 150px;">
				<div class="ute_tasto" style="float:left; left:0px" onclick="formselordine.submit()" >Nuova prebolla</div>
				<div style="position:absolute;  overflow: auto; top:20px;left:0px; width: 420px; height: 130px; border: 1px solid #666666;font-family: Arial; font-size: 1em;">
				<table id="tableprebo<%response.write(idordine)%>" border="1" cellpadding="0" width="100%" style="border-collapse: collapse">
					<tr><td align="center" colspan="1"><b>Preb.</b></td>
					<td align="center" colspan="1"><b>inviata</b></td></tr>

				<%
				sql="SELECT webprebolla.idwebprebolla, webprebolla.numprebolla, webprebolla.Datainvio, webprebolla.emailinvio, webprebolla.tipopaga,SUM(webordinidet.orqta * webordinidet.orprezzo) AS importo, webprebolla.datapaga, webprebolla.IDRiga FROM webprebolladet INNER JOIN webordinidet ON webprebolladet.idordinedet = webordinidet.idordinedet INNER JOIN webprebolla ON webprebolladet.numprebolla = webprebolla.numprebolla WHERE (webordinidet.IDordine = " & idordine & ") GROUP BY webprebolla.idwebprebolla, webprebolla.numprebolla, webprebolla.Datainvio, webprebolla.emailinvio, webprebolla.tipopaga, webprebolla.datapaga, webprebolla.IDRiga"
				'response.write(sql)
				rs2.open sql,conn
				do while not rs2.EOF
					IDRiga=clng("0" & rs("IDRiga"))
					%>
					<tr class="rig_ordine<%if trim(rs2("tipopaga"))="" then response.write("pag") end if %>" style="pointer:cursor;padding:0px" >
						<td><%response.write(rs2("numprebolla"))%></td>
						<td ><%
						if not isnull(rs2("Datainvio")) then
							response.write(rs2("Datainvio")& " : " & trim(rs2("emailinvio")))
						else	
							response.write("Non inviata")
						end if%>
						</td>
						<td ><%	response.write(formatnumber(csng("" & rs2("importo")),2))%>
						</td>
						<td>
						<%if IDRiga=0 then%>
						<img src="images/trash.gif" alt="Elimina" border="0" height="15" onclick="jidnumprebolla=<%response.write(rs2("numprebolla"))%>;$('#divblockpage').css('display','block'); $('#divconfdelpreb<%response.write(idordine)%>').css('display','block')">
						<%end if%>
						<img src="images/trashemail.gif" alt="Invia email prebolla" border="0" height="15" onclick="jidnumprebolla=<%response.write(rs2("numprebolla"))%>; $('#tableprebo<%response.write(idordine)%>').css('display','none'); $('#tableprebono<%response.write(idordine)%>').css('display','block')">
						<img src="images/trashpaga.gif" alt="Stato pagamento" border="0" height="15" onclick="jidnumprebolla=<%response.write(rs2("numprebolla"))%>; $('#prebratio<%response.write(trim(rs2("tipopaga")))%>').attr('checked',true);$('#divprebratio<%response.write(trim(rs2("tipopaga")))%>').css('background-color','#ff6600');$('#tableprebopaganum<%response.write(idordine)%>').html('<b>Pagamento Prepolla n° <%response.write(rs2("numprebolla"))%></b>');$('#tableprebo<%response.write(idordine)%>').css('display','none'); $('#tableprebopaga<%response.write(idordine)%>').css('display','block'); $('#prebdata<%response.write(idordine)%>').val(<%response.write(rs2("datapaga"))%>)">
						<%if IDRiga=0 then%>
						<img src="images/trashcontab.gif" alt="Contabilizza prebolla" border="0" height="15" onclick="location.href='index.asp?page=console&consoleact=21&idordine=<%response.write(idordine)%>&numprebolla=<%response.write(rs2("numprebolla"))%>'">
						<%end if%>
						</td>
					</tr>
					<%
					rs2.movenext
				loop
				rs2.close
				%>
				</table>
				<div id="tableprebono<%response.write(idordine)%>" style="display:none">
					<input type="text" id="prebemail<%response.write(idordine)%>" name="prebemail" value="<%response.write(oremail)%>" size="40" maxlength="40" style="font-size: 10px; font-family: Arial; background-color:#CCFF66">
					<input type="button" onclick="location.href='index.asp?page=console&consoleact=2&idordine=<%response.write(idordine)%>&numprebolla=' + jidnumprebolla +'&prebemail=' + $('#prebemail<%response.write(idordine)%>').val()" style="font-size: 10px; font-family: Arial; height: 15;cursor:pointer" value="Invia">
				</div>
				<div id="tableprebopaga<%response.write(idordine)%>" style="display:none">
					<div id="tableprebopaganum<%response.write(idordine)%>" style="float:left;width: 180px;"><b>Pagamento Prepolla n° 12</b>
					</div>
					<div id="tableprebopaganum2<%response.write(idordine)%>" style="float:left;">
					<div id="divprebratio" style="border : 1px solid #666666;"><input type="radio" id="prebratio" name="prebpaga<%response.write(idordine)%>" value="NO">Da pagare</div>
					<div id="divprebratioCT" style="border : 1px solid #666666;"><input type="radio" id="prebratioCT" name="prebpaga<%response.write(idordine)%>" value="CT" >Carta di credito</div>
					<div id="divprebratioCB" style="border : 1px solid #666666;"><input type="radio" id="prebratioCB" name="prebpaga<%response.write(idordine)%>" value="CB">Pagamento corriere</div>
					<div id="divprebratioBO" style="border : 1px solid #666666;"><input type="radio" id="prebratioBO" name="prebpaga<%response.write(idordine)%>" value="BO">Bonifico bancario</div>
					<div id="divprebratioAB" style="border : 1px solid #666666;"><input type="radio" id="prebratioAB" name="prebpaga<%response.write(idordine)%>" value="AB">Pagamento concordato</div>
					</div>	
					<div id="tableprebopaganum<%response.write(idordine)%>" style="float:left;">
					<input type="button" onclick="location.href='index.asp?page=console&consoleact=2&idordine=<%response.write(idordine)%>&numprebolla=' + jidnumprebolla +'&prebpaga=' + $('input[type=radio][name=prebpaga<%response.write(idordine)%>]:checked').val() +'&datapaga=' + $('#prebdata').val()" style="font-size: 10px; font-family: Arial; height: 15;cursor:pointer" value="Invia"><br>
					<input type="button" onclick="$('#tableprebo<%response.write(idordine)%>').css('display','block'); $('#tableprebopaga<%response.write(idordine)%>').css('display','none')" style="font-size: 10px; font-family: Arial; height: 15;cursor:pointer" value="Annulla">

					</div>
					<div id="divprebdata" style="position:absolute; top:40px; left:10px; border : 1px solid #666666;">Data pagamento<br><input type="text"  class="data" id="prebdata" name="prebdata<%response.write(idordine)%>" size="10" maxlength="10" value="<%response.write(date())%>"></div>
		
				</div>
				</div>
				</div>
				</div>
			</td>
			</tr>			


			</table>
			<div id="divconfdelpreb<%response.write(idordine)%>" style="display:none; position:absolute; top:50%;left:50%; width: 250px; height: 70px; border: 1px solid #666666;font-family: Arial; font-size: 15px;background:#ffffff;text-align:center;Z-Index:900">Confermi eliminazioneprebolla ? 
				<div style="position:absolute; top:20px; left:80px; width: 30px; height: 20px; background:#c9cf22; text-align:center; cursor:pointer;" onclick="location.href='index.asp?page=console&consoleact=2&idordine=<%response.write(idordine)%>&delprebolla=' + jidnumprebolla">SI</div> 
				<div style="position:absolute; top:20px; left:120px; width: 30px; height: 20px; background:#FF0000; text-align:center; cursor:pointer;" onclick="$('#divblockpage').css('display','none');$('#divconfdelpreb<%response.write(idordine)%>').css('display','none')">NO</div> 
			</div>

		</form>
	</td>
	</tr>
	<%
	rs.movenext
	loop
	rs.close
	%>

</p>
</ul> 


<%
if selordine=1 or delprebolla>0 or xnumprebolla>0 then
	%>
	<script type="text/javascript">$('#rig_ordsub<%response.write(xidordine)%>').toggle();</script>
	<%
end if
%></div>