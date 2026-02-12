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
</style>

<td id="main" valign="top">
<img src="images/tit-gestordini.gif" alt="carrello" width="792" height="60" border="0">
<br>
<%
filordini=int("0" & request.form("filordini"))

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
idutente=arlogin(6)
email=arlogin(2)
ricarico=arlogin(3)
	if con_listfrom=0 then
		con_listfrom=1
		con_listto=10
	end if
	sql="SELECT COUNT(IdOrdine) AS totrighe FROM webordini WHERE (Idutente = " & idutente & ")"
	rs.open sql,conn
	if rs.EOF then
		Totrighe=0
	else
		Totrighe=clng("0" & rs("totrighe"))
	end if
	rs.close
	sql="SELECT IDOrdine, ordataordine, oremail, orricarico, orfintesta, orfintesta1, orfintesta2, orfindirizzo, orfcap, orfcitta, orfprovincia, orfiva, orfcf, orsintesta, orsintesta1, orsintesta2, orsindirizzo, orscap, orscitta, orsprovincia, ortelefono, orcellulare, orfax, oremail2, shipmode, tipopaga, ISNULL(orstato, 0) as orstato FROM webordini WHERE (Idutente = " & idutente & ")"	
	if filordini>=4 then
		sql=sql & " AND (ISNULL(orstato, 0) = "& filordini &")"
	else
		sql=sql & " AND (ISNULL(orstato, 0) <4)"
	
	end if
	if trim("" & con_order)<>"" then
		sql=sql & "ORDER BY "& con_order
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

	%>
	<tr>
		<td class="rig_ordine" style="pointer:cursor;" onclick="$('#rig_ordsub<%response.write(rs("IDOrdine"))%>').toggle();"><div style="float:left;"><%response.write(right("000000" & trim(rs("IDOrdine")),6) & " - " & trim(rs("ordataordine")))%></div><div style="position:relative; float:left; left:150px;"><%if filordini="0" then response.write("ordine aperto") else response.write("ordine chiuso") end if%><img  border="0" src="images/statoord<% response.write(trim(rs("orstato")))%>.gif" ></div></td>
	</tr>
	<tr id="rig_ordsub<%response.write(rs("IDOrdine"))%>" style="display:none">
	<td>
			<table border="1" cellpadding="0" width="100%" style="border-collapse: collapse">
			<tr>
			<td align="center"><b>Codice</b></td>
			<td align="center"><b>Descrizione</b></td>
			<td align="center"><b>Q.tà</b></td>
			<td align="center"><b>Prezzo</b></td>
			<td align="center"><b>Totale</b></td>
			</tr>
			<%
			sql="SELECT idordinedet, IDordine, orcodice, ordesc, orbrand, orqta, orprezzo FROM webordinidet WHERE (IDordine = " & trim(rs("IDOrdine")) & ")"
			rs2.open sql,conn
			totordi=0
			do while not rs2.EOF
			%>
			<tr>
			<td align="center"><%response.write(trim(rs2("orcodice")))%></td>
			<td align="center"><%response.write(trim(rs2("ordesc")))%></td>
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
			<tr>
			<td align="right" colspan="4"><b>Totale Ordine</b></td>
			<td align="center"><b><%response.write(formatnumber(totordi))%></b></td>
			</tr>			
			</table>

	</td>
	</tr>
	<%
	rs.movenext
	loop
	rs.close
	%>
	</table>
</p>
</ul> 


</td>