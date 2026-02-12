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
</style>

<div style="position:absolute; left:160px; width:805px">
<img src="images/tit-gestordini.gif" alt="carrello" width="792" height="60" border="0">

<%
	con_listfrom=clng("0" & request.querystring("con_listfrom"))
	con_listto=clng("0" & request.querystring("con_listto"))
	con_order=request.querystring("con_order")	
	IDute=clng("0" & request.querystring("IDute"))
	xadd=clng("0" & request.querystring("xadd"))
	if xadd=4 then			
		xadd=0
		ForCerca=trim("" & request.form("ForCerca"))
		sql="SELECT IDUtente FROM webutenti WHERE (utente LIKE N'%"&ForCerca&"%') OR (email LIKE N'%"&ForCerca&"%') OR (fintesta LIKE N'%"&ForCerca&"%') OR (sintesta LIKE N'%"&ForCerca&"%')"
		rs.open sql,conn
		if rs.EOF then
			Ricwhere=""
		else
			Ricwhere="WHERE (utente LIKE N'%"&ForCerca&"%') OR (email LIKE N'%"&ForCerca&"%') OR (fintesta LIKE N'%"&ForCerca&"%') OR (sintesta LIKE N'%"&ForCerca&"%') "
		end if	
		rs.close
	end if	
	if xadd=2 then			
		xadd=0
		ForLivello=cint("0" & request.form("ForLivello"))
		if ForLivello>5 then 
			forsag=1
		else
			forsag=0
		end if

	    sql = "INSERT INTO webutenti (utente , password, email, ricarico, livello,sag, confermato, datacreazione, IDAz) "
	    sql=sql & "VALUES ('" & replace(request.form("ForUtente"), "'", "''") & "',"
	    sql=sql & "'" & replace(request.form("ForPassword"), "'", "''") & "',"
	    sql=sql & "'" & replace(request.form("ForEmail"), "'", "''") & "',"
	    sql=sql & csng("0" & request.form("ForRicarico")) & ","
	    sql=sql & ForLivello & ","
	    sql=sql & forsag & ","
	    if request.form("ForConfermato")="ON" then
			sql=sql & "1, "
		else
			sql=sql & "0, "
	 	end if
	    sql=sql & "'" & DateForSQL(date()) & "',"
	    sql=sql & IDAz & ");"
	    'response.write(sql)
	    rs.open sql,conn
	end if
	if IDute>0 then
		ForLivello=cint("0" & request.form("ForLivello"))
		if ForLivello>5 then 
			forsag=1
		else
			forsag=0
		end if

		sql = "UPDATE webutenti SET webutenti.utente = '" & replace(request.form("ForUtente"), "'", "''") & "', "
		sql=sql & "webutenti.password= '" & replace(request.form("ForPassword"), "'", "''") & "', "
		sql=sql & "webutenti.email= '" & replace(request.form("ForEmail"), "'", "''") & "', "
		sql=sql & "webutenti.ricarico= " & csng("0" & request.form("ForRicarico")) & ", "
		sql=sql & "webutenti.livello= " & ForLivello & ", "
		sql=sql & "webutenti.sag= " & forsag & ", "
		sql=sql & "webutenti.confermato= " 
		if request.form("ForConfermato")="ON" then
			sql=sql & "1, "
		else
			sql=sql & "0, "
	 	end if
		sql=sql & "webutenti.fintesta= '" & replace(request.form("ForfIntesta"), "'", "''") & "', "
		sql=sql & "webutenti.fintesta1= '" & replace(request.form("ForfIntesta1"), "'", "''") & "', "
		sql=sql & "webutenti.findirizzo= '" & replace(request.form("Forfindirizzo"), "'", "''") & "', "
		sql=sql & "webutenti.fcap= '" & replace(request.form("Forfcap"), "'", "''") & "', "
		sql=sql & "webutenti.fcitta= '" & replace(request.form("Forfcitta"), "'", "''") & "', "
		sql=sql & "webutenti.fprovincia= '" & replace(request.form("Forfprovincia"), "'", "''") & "', "
		sql=sql & "webutenti.fiva= '" & replace(request.form("Forfiva"), "'", "''") & "', "
		sql=sql & "webutenti.fcf= '" & replace(request.form("Forfcf"), "'", "''") & "', "
		sql=sql & "webutenti.fnazione= '" & replace(request.form("Forfnazione"), "'", "''") & "', "
		sql=sql & "webutenti.sintesta= '" & replace(request.form("ForsIntesta"), "'", "''") & "', "
		sql=sql & "webutenti.sintesta1= '" & replace(request.form("ForsIntesta1"), "'", "''") & "', "
		sql=sql & "webutenti.sindirizzo= '" & replace(request.form("Forsindirizzo"), "'", "''") & "', "
		sql=sql & "webutenti.scap= '" & replace(request.form("Forscap"), "'", "''") & "', "
		sql=sql & "webutenti.scitta= '" & replace(request.form("Forscitta"), "'", "''") & "', "
		sql=sql & "webutenti.sprovincia= '" & replace(request.form("Forsprovincia"), "'", "''") & "', "
		sql=sql & "webutenti.snazione= '" & replace(request.form("Forsnazione"), "'", "''") & "' "
	 	sql=sql &"WHERE ((webutenti.IDUtente)=" & IDute & ");"
 		rs.open sql,conn
	end if

%>
	
<!-- nuovi utenti- -->
<%
if xadd=1 then
%>
<table border="0" width="100%" id="table1" bgcolor="#CCCCCC">
	<tr>
		<td bordercolor="#ECEBE6"><b>Nuovo Utente</b></td>
	</tr>
	<tr>
		<td>
		<form method="POST" action="index.asp?page=console&consoleact=1&xadd=2&act=<%response.write(act)%>&con_listfrom=<%response.write(con_listfrom)%>&con_listto=<%response.write(con_listto)%>&con_order=<%response.write(con_order)%>">
				Utente : &nbsp;<input type="text" name="ForUtente" size="20" style="font-size: 10px; font-family: Arial; background-color: #CCFFFF" value="">
				Psw : &nbsp;<input type="text" name="ForPassword" size="20" style="font-size: 10px; font-family: Arial; background-color: #CCFFFF" value="">
				Email : &nbsp;<input type="text" name="ForEmail" size="40" style="font-size: 10px; font-family: Arial; background-color: #CCFFFF" value="">
				<br>Ricarico (%) : &nbsp;<input type="text" name="ForRicarico" size="5" style="font-size: 10px; font-family: Arial; background-color: #CCFFFF" value="20">
				Livello accesso : &nbsp;<select size="1" name="ForLivello" style="font-family: Arial; font-size: 10px; background-color: #CCFFFF">
					<option selected value="0">Base</option>
					<option value="1">Base vip</option>
					<option value="2">Rivenditore Base</option>
					<option value="3">Rivenditore VIP</option>
					<option value="4">Operatore ordini</option>
					<option value="5">Operatore Amministrazione</option>
					<option value="6">Master Amministarzione</option>
				</select>
				<br>Conferma attivazione : &nbsp;<input type="checkbox" name="ForConfermato" value="ON">
				<input type="submit" value="Salva" name="B1" style="width: 40; height: 20">
				</form>
		</td>
	</tr>
</table>
<p>&nbsp;<%
else
%>
<!-- nuovi utenti- End-->
<!-- utenti- -->

<table border="0" width="100%" bgcolor="#ECEBE6">
	<tr>
		<td width="190"> 
		Ordina per : 
		<a href="index.asp?page=console&consoleact=1&act=<%response.write(act)%>&con_order=utente">Utente</a>
		<a href="index.asp?page=console&consoleact=1&act=<%response.write(act)%>&con_order=email">Email</a> 
		</td>
		<td width="555"> 
		<form method="POST" action="index.asp?page=console&consoleact=1&xadd=4&act=<%response.write(act)%>&con_order=<%response.write(con_order)%>">
		<input type="text" name="ForCerca" size="30" style="font-size: 10px; font-family: Arial; background-color: #CCFFFF" value="">
		<input type="submit" value="Cerca Utente" name="B1" style="width: 90; height: 20">
		
		</form>
		</td>
		<td width="289"> 
		<input type="button" value="Nuovo Utente" name="B2" style="width: 100; height: 20; float:right" onclick="document.location='index.asp?page=console&consoleact=1&xadd=1&act=<%response.write(act)%>&con_listfrom=<%response.write(con_listfrom)%>&con_listto=<%response.write(con_listto)%>&con_order=<%response.write(con_order)%>'"></td>
	</tr>
	</table>
&nbsp;<script language="JavaScript" type="text/javascript" src="js/righe-elenco.js"></script></p>
<ul id="console_utentilist">
<%	
	if con_listfrom=0 then
		con_listfrom=1
		con_listto=10
	end if
	sql="SELECT COUNT(IDUtente) AS totrighe FROM webutenti"
	rs.open sql,conn
	if rs.EOF then
		Totrighe=0
	else
		Totrighe=clng("0" & rs("totrighe"))
	end if
	rs.close
	sql="SELECT webutenti.idutente, webutenti.utente, webutenti.password, webutenti.email, webutenti.ricarico, webutenti.livello, webutenti.datacreazione, webutenti.confermato, webutenti.fintesta, webutenti.fintesta1, webutenti.fintesta2, webutenti.findirizzo, webutenti.fcap, webutenti.fcitta, webutenti.fprovincia, webutenti.fiva, webutenti.fcf, webutenti.fnazione, webutenti.sintesta, webutenti.sintesta1, webutenti.sintesta2, webutenti.sindirizzo, webutenti.scap, webutenti.scitta, webutenti.sprovincia, webutenti.snazione, SysConn.SysConn, SysConn.SysConnName FROM webutenti LEFT OUTER JOIN SysConn ON webutenti.sag = SysConn.IDSysConn "	
	if len(Ricwhere)>0 then
		sql=sql & Ricwhere
	end if
	if trim("" & con_order)<>"" then
		sql=sql & "ORDER BY "& con_order
	end if
	rs.open sql,conn
	for xriga=1 to listfrom-1
		rs.movenext
	next
	%>
	<table border="0" width="100%" id="table1" >
	<%
	do while not rs.EOF

	%>
	<tr>
		<td class="rig_ordine" style="pointer:cursor;" onclick="$('#rig_ordsub<%response.write(rs("IDUtente"))%>').toggle();"><div style="float:left;"><%response.write(trim(rs("utente")))%></div><div style="position:relative; float:left; left:150px;">Data creazione utente : &nbsp;<%response.write(cdate(rs("datacreazione")))%></div></td>
	</tr>
	<tr id="rig_ordsub<%response.write(rs("IDUtente"))%>" style="display:none">
	<td>
<form method="POST" action="index.asp?page=console&consoleact=1&IDute=<%response.write(rs("IDUtente"))%>&act=<%response.write(act)%>&con_listfrom=<%response.write(con_listfrom)%>&con_listto=<%response.write(con_listto)%>&con_order=<%response.write(con_order)%>">
			<table border="1" cellpadding="0" width="100%" style="border-collapse: collapse" bgcolor="#cccccc"><tr>
			<td width="40%">
				Utente : &nbsp;<input type="text" name="ForUtente" size="20" style="font-size: 10px; font-family: Arial; background-color: #CCFFFF" value="<%response.write(trim(rs("utente")))%>">
				<br>Psw : &nbsp;<input type="text" name="ForPassword" size="20" style="font-size: 10px; font-family: Arial; background-color: #CCFFFF" value="<%response.write(trim(rs("password")))%>">
				<br>Email : &nbsp;<input type="text" name="ForEmail" size="40" style="font-size: 10px; font-family: Arial; background-color: #CCFFFF" value="<%response.write(trim(rs("email")))%>">
				<br>Ricarico (%) : &nbsp;<input type="text" name="ForRicarico" size="5" style="font-size: 10px; font-family: Arial; background-color: #CCFFFF" value="<%response.write(trim(rs("ricarico")))%>">
				<br>Livello accesso : &nbsp;<select size="1" name="ForLivello" style="font-family: Arial; font-size: 10px; background-color: #CCFFFF">
					<option <%if clng("0" & rs("livello"))=0 then response.write("selected") end if%> value="0">Base</option>
					<option <%if clng("0" & rs("livello"))=1 then response.write("selected") end if%> value="1">Base vip</option>
					<option <%if clng("0" & rs("livello"))=2 then response.write("selected") end if%> value="2">Rivenditore Base</option>
					<option <%if clng("0" & rs("livello"))=3 then response.write("selected") end if%> value="3">Rivenditore VIP</option>
					<option <%if clng("0" & rs("livello"))=4 then response.write("selected") end if%> value="4">Operatore ordini</option>
					<%if cint("0" & livello)>8 then %>
					<option <%if clng("0" & rs("livello"))=8 then response.write("selected") end if%> value="8">Operatore Amministrazione</option>
					<%
					end if
					if cint("0" & livello)=10 then %>
					<option <%if clng("0" & rs("livello"))=9 then response.write("selected") end if%> value="9">Master Amministarzione</option>
					<%end if%>
				</select>
				<br>Conferma attivazione : &nbsp;<input type="checkbox" name="ForConfermato" value="ON" <%if rs("confermato")="1" then response.write("checked") end if%>>
			</td>
			<td valign="top">Dati fatturazione<br>
				Società : &nbsp;<input type="text" name="ForfIntesta" size="60" style="font-size: 10px; font-family: Arial; background-color: #CCFFFF" value="<%response.write(trim(rs("fintesta")))%>">
				<br>Nome : &nbsp;<input type="text" name="ForfIntesta1" size="60" style="font-size: 10px; font-family: Arial; background-color: #CCFFFF" value="<%response.write(trim(rs("fintesta1")))%>">
				<br>Cognome : &nbsp;<input type="text" name="ForfIntesta2" size="60" style="font-size: 10px; font-family: Arial; background-color: #CCFFFF" value="<%response.write(trim(rs("fintesta2")))%>">
				<br>Ind. : &nbsp;<input type="text" name="ForfIndirizzo" size="60" style="font-size: 10px; font-family: Arial; background-color: #CCFFFF" value="<%response.write(trim(rs("findirizzo")))%>">
				<br>CAP : &nbsp;<input type="text" name="ForfCap" size="5" style="font-size: 10px; font-family: Arial; background-color: #CCFFFF" value="<%response.write(trim(rs("fcap")))%>">
				città : &nbsp;<input type="text" name="ForfCitta" size="40" style="font-size: 10px; font-family: Arial; background-color: #CCFFFF" value="<%response.write(trim(rs("fcitta")))%>">
				prov. : &nbsp;<input type="text" name="ForfProvincia" size="2" style="font-size: 10px; font-family: Arial; background-color: #CCFFFF" value="<%response.write(trim(rs("fprovincia")))%>">
				<br>P.IVA : &nbsp;<input type="text" name="ForfIva" size="11" style="font-size: 10px; font-family: Arial; background-color: #CCFFFF" value="<%response.write(trim(rs("fiva")))%>">
				Cod.Fis.: &nbsp;<input type="text" name="ForfCF" size="16" style="font-size: 10px; font-family: Arial; background-color: #CCFFFF" value="<%response.write(trim(rs("fcf")))%>">
				Nazione : &nbsp;<input type="text" name="Forfnazione" size="16" style="font-size: 10px; font-family: Arial; background-color: #CCFFFF" value="<%response.write(trim(rs("fnazione")))%>">
			
			</td>
			</tr>
			<tr>
			<td valign="top">Gestione database : <%response.write(trim(rs("SysConnName")))%><br>
					
			</td>
			
			
			<td valign="top">Dati spedizione (solo se diversi 
			dalla fatturazione)<br>
			<br>
				Società : &nbsp;<input type="text" name="ForsIntesta" size="60" style="font-size: 10px; font-family: Arial; background-color: #CCFFFF" value="<%response.write(trim(rs("sintesta")))%>">
				<br>Nome : &nbsp;<input type="text" name="ForsIntesta1" size="60" style="font-size: 10px; font-family: Arial; background-color: #CCFFFF" value="<%response.write(trim(rs("sintesta1")))%>">
				<br>Cognome : &nbsp;<input type="text" name="ForsIntesta2" size="60" style="font-size: 10px; font-family: Arial; background-color: #CCFFFF" value="<%response.write(trim(rs("sintesta2")))%>">
				<br>Ind. : &nbsp;<input type="text" name="ForsIndirizzo" size="60" style="font-size: 10px; font-family: Arial; background-color: #CCFFFF" value="<%response.write(trim(rs("sindirizzo")))%>">
				<br>CAP : &nbsp;<input type="text" name="ForsCap" size="5" style="font-size: 10px; font-family: Arial; background-color: #CCFFFF" value="<%response.write(trim(rs("scap")))%>">
				città : &nbsp;<input type="text" name="ForsCitta" size="40" style="font-size: 10px; font-family: Arial; background-color: #CCFFFF" value="<%response.write(trim(rs("scitta")))%>">
				prov. : &nbsp;<input type="text" name="ForsProvincia" size="2" style="font-size: 10px; font-family: Arial; background-color: #CCFFFF" value="<%response.write(trim(rs("sprovincia")))%>">
				<br>Nazione. : &nbsp;<input type="text" name="Forsnazione" size="2" style="font-size: 10px; font-family: Arial; background-color: #CCFFFF" value="<%response.write(trim(rs("snazione")))%>">
			</td>			
			</tr>			
			<tr><td colspan="2" >
				<input type="submit" value="Salva" name="B3"style="width: 40; height: 20"></td></tr>
			</table>
			<p>&nbsp;</p>
			</form>
	</td>
	</tr>
	
	
	<%
	rs.movenext
	loop
	rs.close
	%>
	</table>

</ul> 
<table border="0" cellpadding="0" cellspacing="0" width="100%"><tr><td valign="baseline"><div align="center">
Pag. 
<%
prtPage=fix((Totrighe-1)/10)+1
for xptrighe=1 to prtPage
	if fix(listfrom/10)+1=xptrighe then 
		response.write("<b>" & xptrighe & "</b> &nbsp;")
	else
		response.write("<a href=""index.asp?page=console&consoleact=1&act="& act &"&con_listfrom=" & (xptrighe *10)-9 & "&con_listto=" & (xptrighe *10) & "&con_order="">" & xptrighe & "</a> &nbsp;")
	end if
next
%>
</div></td></tr>
</table>           
<!-- utenti- end --> 
<%end if%>

</div>
<!-- main column - end -->