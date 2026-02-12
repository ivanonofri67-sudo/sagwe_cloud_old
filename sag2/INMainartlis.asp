<!-- main column -->
<style>
.taspageatt	{
	cursor: pointer;
	float:left; 
	width: 20px; 
	height: 20px; 
	background:#cccccc; 
	text-align:center;
	color:#000000;
	line-height: 20px;
	}
.taspagenoatt	{
	float:left; 
	width: 20px; 
	height: 20px; 
	background:#cccccc; 
	text-align:center;
	color:#999999;
	line-height: 20px;
	}
.taspagesel	{
	float:left; 
	width: 20px; 
	height: 20px; 
	background:#2968b5; 
	text-align:center;
	color:#ffffff;
	line-height: 20px;
	}
</style>

<%
sql="SELECT tipo2 FROM webtipo2 WHERE (IDwebtipo2 = "& IDvtipo2 &")"
rs.open sql,conn
if not rs.EOF then
	vtipo2=trim(rs("tipo2"))
end if
rs.close
sql="SELECT MAX(dataagg) AS maxdataagg FROM weblis WHERE (IDAz = " & IDAz & ")"
rs.open sql,conn
if not rs.EOF then
	if ISNULL(rs("maxdataagg")) then
		maxdataagg=date()
	else
		maxdataagg=cdate(rs("maxdataagg"))
	end if
end if
rs.close
vmatrice=request.querystring("vmatrice")
vvalore=request.querystring("vvalore")
strmat="" & request.querystring("strmat")
strval="" & request.querystring("strval")
vDelmatrice=request.querystring("vDelmatrice")
pagesize=cint("0" & request.querystring("pagesize"))
if pagesize=0 then
	pagesize=10
end if
order=cint("0" & request.querystring("order"))
if order=0 then
	order=1
end if
offerte=cint("0" & request.querystring("offerte"))
if vmatrice<>"" then
	if strmat<>"" then
		strmat =strmat & "|"
		strval=strval & "|"
	end if
	strmat = strmat  & vmatrice
	strval =  strval & vvalore
end if
if vDelmatrice<>"" then
	xxarmatrice=split(strmat , "|")
	xxarvalore=split(strval, "|")
	xx=0
	strmat=""
	strval=""
	do while xx<Ubound(xxarmatrice)+1
		if xxarmatrice(xx)<>vDelmatrice then
			if strmat<>"" then
				strmat =strmat & "|"
				strval=strval & "|"
			end if
			strmat = strmat & xxarmatrice(xx)
			strval = strval & xxarvalore(xx)
		end if
		xx=xx+1
	loop
	xxarmatrice=""
	xxarvalore=""
end if
armatrice=split(strmat , "|")
arvalore=split(strval, "|")
vfiltro=""
xx=0
if expoqt=1 then
	sqlmaster="SELECT weblis.IDweblis, Elementi.ELEMENTO, weblis.ARTcodice, Marca.Marca, webmarca.linkmarca, weblis.costoweb, weblis.dispo, weblis.listinoweb, weblis.dataofferta, weblis.rotation, COUNT(Merce.IDmagazzino) AS qtaexpo, Listini.PREZZO FROM weblis INNER JOIN Elementi ON weblis.ARTcodice = Elementi.ARTcodice INNER JOIN Marca ON Elementi.IDMarca = Marca.IDMarca INNER JOIN webmarca ON Marca.Marca = webmarca.Marca INNER JOIN Merce ON Elementi.IDELEMENTO = Merce.IDElemento INNER JOIN Listini ON Merce.IDElemento = Listini.IDELEMENTO "
else
	sqlmaster="SELECT weblis.IDweblis, Elementi.ELEMENTO,weblis.ARTcodice, Marca.Marca, webmarca.linkmarca, weblis.costoweb, weblis.dispo, weblis.listinoweb, weblis.dataofferta, weblis.rotation FROM weblis INNER JOIN Elementi ON weblis.ARTcodice = Elementi.ARTcodice INNER JOIN Marca ON Elementi.IDMarca = Marca.IDMarca INNER JOIN webmarca ON Marca.Marca = webmarca.Marca "
end if
sqlmarca="SELECT COUNT(weblis.IDwebtipo2) AS totmarca, Marca.Marca FROM Elementi INNER JOIN Marca ON Elementi.IDMarca = Marca.IDMarca INNER JOIN weblis ON Elementi.ARTcodice = weblis.ARTcodice "
sqlmatrice="SELECT webric.valore, COUNT(webric.IDwebric) AS totvalo FROM Marca INNER JOIN Elementi ON Marca.IDMarca = Elementi.IDMarca INNER JOIN weblis INNER JOIN webric ON weblis.ARTcodice = webric.Artcodice ON Elementi.ARTcodice = webric.Artcodice "

sqladd1=""
sqladd2=""
if expoqt=1 and IDvtipo2=0 then
	sqlwere=""
else
	sqlwere="WHERE (weblis.IDwebtipo2 = " & IDvtipo2 & ") AND (weblis.dataagg = '"& DateForSQL(maxdataagg) &"')"
end if
if offerte=1 then
	sqlwere=sqlwere & " AND (weblis.listinoweb>weblis.costoweb) "

end if
do while xx<Ubound(armatrice)+1
	if armatrice(XX)="Marca" then
		sqlwere=sqlwere & " AND (Marca.Marca = '" & arvalore(xx) & "')"
	else
		if armatrice(XX)="Dimensione schermo" then
			sqladd1=sqladd1& "INNER JOIN (SELECT Artcodice FROM webric WHERE (matrice = '"& armatrice(XX) & "') AND (valore BETWEEN  '" & right(left(arvalore(xx),5),2) & "' AND '" & right(arvalore(xx),4) & "')) AS subquery_" & xx & " ON Elementi.ARTcodice = subquery_" & xx & ".Artcodice "
			sqladd2=sqladd2 & "INNER JOIN (SELECT Artcodice FROM webric WHERE (matrice = '"& armatrice(XX) & "') AND (valore BETWEEN  '" & right(left(arvalore(xx),5),2) & "' AND '" & right(arvalore(xx),4) & "')) AS subquery_" & xx & " ON weblis.ARTcodice = subquery_" & xx & ".Artcodice "
		else
			sqladd1=sqladd1& "INNER JOIN (SELECT Artcodice FROM webric WHERE (matrice = '"& armatrice(XX) & "') AND (valore = '" & arvalore(xx) & "')) AS subquery_" & xx & " ON Elementi.ARTcodice = subquery_" & xx & ".Artcodice "
			sqladd2=sqladd2& "INNER JOIN(SELECT Artcodice FROM webric WHERE (matrice = '"& armatrice(XX) & "') AND (valore = '" & arvalore(xx) & "')) AS subquery_" & xx & " ON weblis.ARTcodice = subquery_" & xx & ".Artcodice "
		end if
	end if
	'response.write("num:"&xx & " - armatrice:"& armatrice(XX) & " - arvalore:" & arvalore(xx) & "<br>")
	xx=xx+1
loop
if expoqt=1 then
	sqlmaster=sqlmaster & sqladd1 & sqlwere & "GROUP BY weblis.IDweblis, Elementi.ELEMENTO, weblis.ARTcodice, Marca.Marca, webmarca.linkmarca, weblis.costoweb, weblis.dispo, weblis.listinoweb, weblis.dataofferta, weblis.rotation, Listini.PREZZO "

else
	sqlmaster=sqlmaster & sqladd1 & sqlwere 
end if
sqlmarca=sqlmarca & sqladd1 & sqlwere & " GROUP BY Marca.Marca"

sqlmatrice=sqlmatrice & sqladd2 & sqlwere
if order=2 then
	sqlmaster=sqlmaster & " ORDER BY weblis.costoweb"
end if
if order=3 then
	sqlmaster=sqlmaster & " ORDER BY weblis.costoweb DESC"
end if
'response.write("filtro:"& sqlmaster & "<br>")


%>
<td id="main" valign="top">
<div style="position:relative; top: 8px;">
<div style="position:absolute; font-family: Arial; font-size: 2em;"><% response.write(vtipo2) %></div>
<div style="position:absolute; top: 8px; left:650px; font-family: Arial; font-size: 0.8em;color:#666666">aggiornamento del :<% response.write(maxdataagg) %></div>
</div>
<div style="position:relative; top: 40px;">
<div id="art_ricerca" style="display:block ; position:absolute; width: 620px; height: 150px;">
<div id="art_tipo1" style="display:block ; position:absolute; top:0px; left:0px; width: 100px; height: 150px;border: 1px solid #666666; background:#ffffff;">
<table border="0" width="100" cellspacing="0" cellpadding="0" bgcolor="#FFFFFF" style="z-index:100">
	<tr>
		<td style="font-size: 1.2em; padding-left:2px; background:#ffffff;"><b>Marca</b></font></td>
	</tr>
	<%
	xx=0
	numcolo=1
	vmatricemarca=""
	vvaloremarca=""	
	do while xx<Ubound(armatrice)+1
		if armatrice(xx)="Marca" then
			vmatricemarca="Marca"
			vvaloremarca=arvalore(xx)
		end if
		
		xx=xx+1
	loop

	if vmatricemarca<>"" then
	%>
	<tr>
	<td style="cursor:pointer;font-family: Arial; font-size: 1em; color:#ff6600; background:#ffffff;" onclick="$('#divblockpage').css('display','block'); location.href='index.asp?IDvtipo2=<% response.write(IDvtipo2 ) %>&vDelmatrice=Marca&strmat=<% response.write(strmat) %>&strval=<% response.write(strval) %>&pagesize=<% response.write(pagesize) %>&order=<% response.write(order) %>&offerte=<% response.write(offerte) %>&expoqt=<% response.write(expoqt) %>'"><% response.write(vvaloremarca) %></td>
	</tr>
	<%
	end if
	sql=sqlmarca
	rs.open sql,conn
	rigg=0
	do while not rs.EOF 
		rigg=rigg+1
		if rigg<7 then
			xvdiplay="block"
			overclass="clascol" 
		else
			xvdiplay="none"
			overclass="clascol" & numcolo
		end if
		if vmatricemarca<>"" and rigg<7 then
			if vvaloremarca<>trim(rs("Marca")) then
		%>
		<tr>
		<td style="font-family: Arial; font-size: 1em; color:#666666; background:#ffffff;"><% response.write(trim(rs("Marca")) & " (" & rs("totmarca")& ")") %></td>
		</tr>
		<%
			end if
		else
		%>
		<tr class="<% response.write(overclass) %>" style="display:<% response.write(xvdiplay) %>">
		<td style="cursor:pointer;font-family: Arial; font-size: 1em;; background:#ffffff;" onclick="$('#divblockpage').css('display','block'); location.href='index.asp?IDvtipo2=<% response.write(IDvtipo2 ) %>&vmatrice=Marca&vvalore=<% response.write(trim(rs("Marca"))) %>&strmat=<% response.write(strmat) %>&strval=<% response.write(strval) %>&pagesize=<% response.write(pagesize) %>&order=<% response.write(order) %>&offerte=<% response.write(offerte) %>&expoqt=<% response.write(expoqt) %>'" onmouseover="$(this).css('background','#D1E7EF');" onmouseout="$(this).css('background','#ffffff');"><% response.write(trim(rs("Marca")) & " (" & rs("totmarca")& ")") %></td>
		</tr>
		<%
		end if
		rs.movenext
	loop
	rs.close
	if rigg>6 and vmatricemarca<>"Marca" then
		%>
		<tr>
		<td id="tasttutto<% response.write(numcolo) %>" style="display:block; cursor:pointer; font-family: Arial; font-size: 1em; background:#ffffff;" onclick="$('#tasttutto<% response.write(numcolo) %>').css('display','none'); $('#tastriduci<% response.write(numcolo) %>').css('display','block'); $('#listaarti').css('top','410'); $('#art_tipo<% response.write(numcolo) %>').css('height','400'); $('.<% response.write(overclass) %>').css('display','block');" onmouseover="$(this).css('background','#D1E7EF');" onmouseout="$(this).css('background','#ffffff');" nowrap >tutti..</td>
		</tr>
		<tr>
		<td id="tastriduci<% response.write(numcolo) %>" style="display:none; cursor:pointer; font-family: Arial; font-size: 1em; background:#ffffff;" onclick="$('#tasttutto<% response.write(numcolo) %>').css('display','block'); $('#tastriduci<% response.write(numcolo) %>').css('display','none'); $('#listaarti').css('top','160'); $('#art_tipo<% response.write(numcolo) %>').css('height','150'); $('.<% response.write(overclass) %>').css('display','none');" onmouseover="$(this).css('background','#D1E7EF');" onmouseout="$(this).css('background','#ffffff');" nowrap >riduci ..</td>
		</tr>
		<%
	end if
	
	%>
</table>
</div>
<%
	sql="SELECT webric.matrice FROM weblis INNER JOIN webric ON weblis.ARTcodice = webric.Artcodice WHERE (weblis.IDwebtipo2 = "& IDvtipo2 &") GROUP BY webric.matrice,IDwebric ORDER BY IDwebric"
	rs.open sql,conn
	rigg=0
	do while rigg<7
	numcolo=numcolo+1
	rigg=rigg+1
	if not rs.EOF then
		xvmatrice=trim(rs("matrice"))
		xx=0
		vmatriceplus=""
		vvaloreplus=""	
		do while xx<Ubound(armatrice)+1
			if armatrice(xx)=xvmatrice then
				vmatriceplus=xvmatrice
				vvaloreplus=arvalore(xx)
			end if
			xx=xx+1
		loop

		%>
		<div id="art_tipo<% response.write(numcolo) %>" style="display:block ; position:absolute; top:2px; left:<% response.write((rigg*100)) %>px; width: 100px; height: 150px;border: 1px solid #666666; ">
		<table border="0" width="100" cellspacing="0" cellpadding="0">
			<tr>
				<td style="font-size: 1.2em;"><b><% response.write(xvmatrice) %></b></font></td>
			</tr>
			
			<%
			if vmatriceplus<>"" then
			%>
			<tr>
			<td style="cursor:pointer;font-family: Arial; font-size: 1em; color:#ff6600" onclick="$('#divblockpage').css('display','block'); location.href='index.asp?IDvtipo2=<% response.write(IDvtipo2 ) %>&vDelmatrice=<% response.write(xvmatrice) %>&strmat=<% response.write(strmat) %>&strval=<% response.write(strval) %>&pagesize=<% response.write(pagesize) %>&order=<% response.write(order) %>&offerte=<% response.write(offerte) %>&expoqt=<% response.write(expoqt) %>'"><% response.write(vvaloreplus) %></td>
			</tr>
			<%
			end if
	
			if xvmatrice="Dimensione schermo" then
				'response.write(sql)
				xx=1
				do while xx<7
					if xx=1 then
						sql="SELECT 'da 10 a 12,9' AS valore, COUNT(webric.IDwebric) AS totvalo FROM Marca INNER JOIN Elementi ON Marca.IDMarca = Elementi.IDMarca INNER JOIN weblis INNER JOIN webric ON weblis.ARTcodice = webric.Artcodice ON Elementi.ARTcodice = webric.Artcodice " & sqladd2 & sqlwere & " AND (webric.matrice = 'Dimensione schermo') AND (SUBSTRING(RTRIM(webric.valore), 1, LEN(RTRIM(webric.valore)) - 1) BETWEEN '10' AND '12,9')"
					end if
					if xx=2 then
						sql="SELECT 'da 13 a 14,9' AS valore, COUNT(webric.IDwebric) AS totvalo FROM Marca INNER JOIN Elementi ON Marca.IDMarca = Elementi.IDMarca INNER JOIN weblis INNER JOIN webric ON weblis.ARTcodice = webric.Artcodice ON Elementi.ARTcodice = webric.Artcodice " & sqladd2 & sqlwere & " AND (webric.matrice = 'Dimensione schermo') AND (SUBSTRING(RTRIM(webric.valore), 1, LEN(RTRIM(webric.valore)) - 1) BETWEEN '13' AND '14,9')"
					end if
					if xx=3 then
						sql="SELECT 'da 10 a 12,9' AS valore, COUNT(webric.IDwebric) AS totvalo FROM Marca INNER JOIN Elementi ON Marca.IDMarca = Elementi.IDMarca INNER JOIN weblis INNER JOIN webric ON weblis.ARTcodice = webric.Artcodice ON Elementi.ARTcodice = webric.Artcodice " & sqladd2 & sqlwere & " AND (webric.matrice = 'Dimensione schermo') AND (SUBSTRING(RTRIM(webric.valore), 1, LEN(RTRIM(webric.valore)) - 1) BETWEEN '15' AND '16,9')"
					end if
					if xx=4 then
						sql="SELECT 'da 17 a 19,9' AS valore, COUNT(webric.IDwebric) AS totvalo FROM Marca INNER JOIN Elementi ON Marca.IDMarca = Elementi.IDMarca INNER JOIN weblis INNER JOIN webric ON weblis.ARTcodice = webric.Artcodice ON Elementi.ARTcodice = webric.Artcodice " & sqladd2 & sqlwere & " AND (webric.matrice = 'Dimensione schermo') AND (SUBSTRING(RTRIM(webric.valore), 1, LEN(RTRIM(webric.valore)) - 1) BETWEEN '17' AND '19,9')"
					end if
					if xx=5 then
						sql="SELECT 'da 20 a 24,9' AS valore, COUNT(webric.IDwebric) AS totvalo FROM Marca INNER JOIN Elementi ON Marca.IDMarca = Elementi.IDMarca INNER JOIN weblis INNER JOIN webric ON weblis.ARTcodice = webric.Artcodice ON Elementi.ARTcodice = webric.Artcodice " & sqladd2 & sqlwere & " AND (webric.matrice = 'Dimensione schermo') AND (SUBSTRING(RTRIM(webric.valore), 1, LEN(RTRIM(webric.valore)) - 1) BETWEEN '20' AND '24,9')"
					end if
					if xx=6 then
						sql="SELECT 'da 25 a 60,9' AS valore, COUNT(webric.IDwebric) AS totvalo FROM Marca INNER JOIN Elementi ON Marca.IDMarca = Elementi.IDMarca INNER JOIN weblis INNER JOIN webric ON weblis.ARTcodice = webric.Artcodice ON Elementi.ARTcodice = webric.Artcodice " & sqladd2 & sqlwere & " AND (webric.matrice = 'Dimensione schermo') AND (SUBSTRING(RTRIM(webric.valore), 1, LEN(RTRIM(webric.valore)) - 1) BETWEEN '25' AND '60,9')"
					end if
					rs2.open sql,conn
					xvalore=trim(rs2("valore"))
					if vmatriceplus<>"" then
						if vvaloreplus<>xvalore then
							%>
							<tr>
							<td style="font-family: Arial; font-size: 1em; color:#666666"><% response.write(xvalore & " (" & rs2("totvalo")& ")") %></td>
							</tr>
							<%
						end if
					else
						%>
						<tr class="clascol" style="display:block">
						<td style="cursor:pointer; font-family: Arial; font-size: 1em;" onclick="$('#divblockpage').css('display','block'); location.href='index.asp?IDvtipo2=<% response.write(IDvtipo2 ) %>&vmatrice=<% response.write(xvmatrice) %>&vvalore=<% response.write(xvalore) %>&strmat=<% response.write(strmat) %>&strval=<% response.write(strval) %>&pagesize=<% response.write(pagesize) %>&order=<% response.write(order) %>&offerte=<% response.write(offerte) %>&expoqt=<% response.write(expoqt) %>'" onmouseover="$(this).css('background','#D1E7EF');" onmouseout="$(this).css('background','#ffffff');" nowrap ><% response.write(xvalore & " (" & rs2("totvalo")& ")") %></td>
						</tr>
						<%
					end if
					rs2.close
					xx=xx+1
				loop
			else
				sql=sqlmatrice &" AND (webric.matrice = '"& xvmatrice &"') GROUP BY webric.valore"
				'response.write(sql)
				rs2.open sql,conn
				subrig=0
				do while not rs2.EOF 
					subrig=subrig+1
					if subrig<7 then
						xvdiplay="block"
						overclass="clascol" 
					else
						xvdiplay="none"
						overclass="clascol" & numcolo
					end if
					 
				
					xvalore=replace(trim(rs2("valore")),chr(34),"")
					if vmatriceplus<>"" then
						if vvaloreplus<>xvalore and subrig<7 then
					%>
					<tr>
					<td style="font-family: Arial; font-size: 1em; color:#666666"><% response.write(xvalore & " (" & rs2("totvalo")& ")") %></td>
					</tr>
					<%
						end if
					else
					%>
					<tr class="<% response.write(overclass) %>" style="display:<% response.write(xvdiplay) %>">
					<td style="cursor:pointer; font-family: Arial; font-size: 1em;" onclick="$('#divblockpage').css('display','block'); location.href='index.asp?IDvtipo2=<% response.write(IDvtipo2 ) %>&vmatrice=<% response.write(xvmatrice) %>&vvalore=<% response.write(xvalore) %>&strmat=<% response.write(strmat) %>&strval=<% response.write(strval) %>&pagesize=<% response.write(pagesize) %>&order=<% response.write(order) %>&offerte=<% response.write(offerte) %>&expoqt=<% response.write(expoqt) %>'" onmouseover="$(this).css('background','#D1E7EF');" onmouseout="$(this).css('background','#ffffff');" nowrap ><% response.write(left(xvalore,15) & " (" & rs2("totvalo")& ")") %></td>
					</tr>
					<%
					end if
					rs2.movenext
				loop
				rs2.close
	 		end if
			if subrig>6 and vmatriceplus="" then
				%>
				<tr>
				<td id="tasttutto<% response.write(numcolo) %>" style="display:block; cursor:pointer; font-family: Arial; font-size: 1em;" onclick="$('#tasttutto<% response.write(numcolo) %>').css('display','none'); $('#tastriduci<% response.write(numcolo) %>').css('display','block'); $('#listaarti').css('top','410'); $('#art_tipo<% response.write(numcolo) %>').css('height','400'); $('.<% response.write(overclass) %>').css('display','block');" onmouseover="$(this).css('background','#D1E7EF');" onmouseout="$(this).css('background','#ffffff');" nowrap >tutti..</td>
				</tr>
				<tr>
				<td id="tastriduci<% response.write(numcolo) %>" style="display:none; cursor:pointer; font-family: Arial; font-size: 1em;" onclick="$('#tasttutto<% response.write(numcolo) %>').css('display','block'); $('#tastriduci<% response.write(numcolo) %>').css('display','none'); $('#listaarti').css('top','160'); $('#art_tipo<% response.write(numcolo) %>').css('height','150'); $('.<% response.write(overclass) %>').css('display','none');" onmouseover="$(this).css('background','#D1E7EF');" onmouseout="$(this).css('background','#ffffff');" nowrap >riduci ..</td>
				</tr>
				<%
			end if
			%>
		</table>
		</div>
		<%
		rs.movenext
	else
		%>
		<div id="art_tipo<% response.write(rigg) %>" style="display:block ; position:absolute; top:0px; left:<% response.write(rigg*100) %>px; width: 100px; height: 200px;border: 1px solid #666666"></div>
		<%
	end if
	loop
	rs.close
	%>
</div>
<div id="listaarti" style="position:relative; top: 160px; width: 620px;">

<div style="position:absolute; left:400px; top: 2px; width: 190px; height: 30px; background:#cccccc; ">
<div style="position:absolute; left:10px; width: 70px; margin-top: 7px; height: 23px">Ordina per :</div>
<div  style="position:absolute; left:70px; width: 40px; margin-top: 7px; height: 23px">
	<select name="pagesize" id="pagesize" onchange="$('#divblockpage').css('display','block'); location.href='index.asp?IDvtipo2=<% response.write(IDvtipo2 ) %>&strmat=<% response.write(strmat) %>&strval=<% response.write(strval) %>&pagesize=<% response.write(pagesize) %>&offerte=<% response.write(offerte) %>&expoqt=<% response.write(expoqt) %>&order=' + this.value" style="font-family:arial;color: #333333;font-size:11px;font-weight:normal;padding: 0px; margin: 0px; border: 1px solid #cecece">
	<option value="1" <% if order=1 then response.write("selected=""selected""") end if%>>Rilevanza</option>
	<option value="2" <% if order=2 then response.write("selected=""selected""") end if%>>Prezzo più basso</option>
	<option value="3" <% if order=3 then response.write("selected=""selected""") end if%>>Prezzo più alto</option>
	</select>
</div>
</div>
<div style="position:absolute; left:620px; top: 2px; width: 160px; height: 30px; background:#cccccc ">
<div style="position:absolute; left:10px; width: 29px; margin-top: 7px; height: 23px">Visualizza</div>
<div  style="position:absolute; left:60px; width: 40px; margin-top: 7px; height: 23px">
	<select name="pagesize" id="pagesize" onchange="$('#divblockpage').css('display','block'); location.href='index.asp?IDvtipo2=<% response.write(IDvtipo2 ) %>&strmat=<% response.write(strmat) %>&strval=<% response.write(strval) %>&order=<% response.write(order) %>&offerte=<% response.write(offerte) %>&expoqt=<% response.write(expoqt) %>&pagesize=' + this.value" style="font-family:arial;color: #333333;font-size:11px;font-weight:normal;padding: 0px; margin: 0px; border: 1px solid #cecece">
	<option value="10" <% if pagesize=10 then response.write("selected=""selected""") end if%> >10</option>
	<option value="20" <% if pagesize=20 then response.write("selected=""selected""") end if%>>20</option>
	<option value="30" <% if pagesize=30 then response.write("selected=""selected""") end if%>>30</option>
	<option value="40" <% if pagesize=40 then response.write("selected=""selected""") end if%>>40</option>
	<option value="50" <% if pagesize=50 then response.write("selected=""selected""") end if%>>50</option>
	</select>
</div>
<div style="position:absolute; left:100px; width: 70px; margin-top: 7px; height: 23px">per pagina</div>
</div>
<div style="position:absolute; top: 0px; left:300px;  cursor:pointer;" onclick="$('#divblockpage').css('display','block'); location.href='index.asp?IDvtipo2=<% response.write(IDvtipo2 ) %>&strmat=<% response.write(strmat) %>&strval=<% response.write(strval) %>&order=<% response.write(order) %>&pagesize=<% response.write(pagesize) %>&offerte=1&expoqt=<% response.write(expoqt) %>'"><img border="0" src="images/ICofferta.jpg" width="30" height="30"><div style="position:absolute; left:40px;width: 80px;font-family: Arial; font-size: 10px;text-align:center; <% if offerte=1 then response.write("color:#ffffff; background:#2968b5;") else response.write("color:#666666;") end if %>">in offerta</div></div>

<div style="position:absolute; top: 0px; left:785px; width: 15px; height: 15px; background:url('images/itemlist_dxup.gif') no-repeat 0px 0px"></div>
<div style="position:absolute; top: 30px; left:785px; width: 15px; height: 15px; background:url('images/itemlist_dxdw.gif') no-repeat 0px 0px"></div>
<div style="position:absolute; top: 15px; left:785px; width: 15px; height: 15px; background:url('images/itemlist_dxce.gif') repeat-y 0px 0px"></div>
<div style="position:absolute; top: 30px; left:0px; width: 15px; height: 15px; background:url('images/itemlist_sxdw.gif') no-repeat 0px 0px"></div>
<div style="position:absolute; top: 30px; left:15px; width: 770px; height: 15px; background:url('images/itemlist_cedw.gif') repeat-x 0px 0px"></div>




<%
pagecorre=clng("0" & request.querystring("pagecorre"))
if pagecorre=0 then
	pagecorre=1
end if
sql=sqlmaster
'response.write(sql)
rs.open sql,conn
rigg=0
totele=0
do while not rs.EOF 
	totele=totele+1
	if totele>(pagecorre*pagesize)-pagesize and totele<=(pagecorre*pagesize) then

	rigg=rigg+1
	vArtcode=trim(rs("ARTcodice"))
	vinofferta=0
	if csng(rs("costoweb"))<csng(rs("listinoweb")) then
		vinofferta=1
	end if
%>
<div class="itemlista" style="position:absolute; top: <% response.write(50+(rigg*250)-250) %>px;">
<div style="position:absolute; top: 0px; left:0px; width: 100px;text-align: center;"><img border="0" src="public/logobrand/<% response.write(trim(rs("linkmarca"))) %>" alt="<% response.write(trim(rs("Marca"))) %>" title="<% response.write(trim(rs("Marca"))) %>"></div>
<div style="position:absolute; top: 50px; left:0px; width: 100px;cursor:pointer;" onclick="$('#divblockpage').css('display','block'); location.href='index.asp?IDvtipo2=<% response.write(IDvtipo2 ) %>&strmat=<% response.write(strmat) %>&strval=<% response.write(strval) %>&order=<% response.write(order) %>&pagesize=<% response.write(pagesize) %>&schedaArt=<%response.write(vArtcode)%>&offerte=<% response.write(offerte) %>&expoqt=<% response.write(expoqt) %>'"><img border="0" src="public/artimage/<% response.write(replace(replace(vArtcode,"/","_"),"\","_")) %>.jpg" width="100" height="100"></div>
<div style="position:absolute; top: 0px; left:110px;width: 500px; font-family: Arial; font-size: 12pt;background:#cccccc; cursor:pointer;" onclick="$('#divblockpage').css('display','block'); location.href='index.asp?IDvtipo2=<% response.write(IDvtipo2 ) %>&strmat=<% response.write(strmat) %>&strval=<% response.write(strval) %>&order=<% response.write(order) %>&pagesize=<% response.write(pagesize) %>&schedaArt=<%response.write(vArtcode)%>&offerte=<% response.write(offerte) %>&expoqt=<% response.write(expoqt) %>'"><% response.write(trim(rs("ELEMENTO"))) %></div>
<div style="position:absolute; top: 30px; left:450px; width: 15px; height: 15px; background:url('images/itemlist_dxup.gif') no-repeat 0px 0px"></div>
<div style="position:absolute; top: 170px; left:450px; width: 15px; height: 15px; background:url('images/itemlist_dxdw.gif') no-repeat 0px 0px"></div>
<div style="position:absolute; top: 45px; left:450px; width: 15px; height: 125px; background:url('images/itemlist_dxce.gif') repeat-y 0px 0px"></div>
<div style="position:absolute; top: 170px; left:100px; width: 15px; height: 15px; background:url('images/itemlist_sxdw.gif') no-repeat 0px 0px"></div>
<div style="position:absolute; top: 170px; left:115px; width: 335px; height: 15px; background:url('images/itemlist_cedw.gif') repeat-x 0px 0px"></div>
<div style="position:absolute; top: 30px; left:110px; width: 340px;">
<table border="0" width="100%" id="table1">
	<%
	sql="SELECT matrice, valore FROM webric WHERE (Artcodice = '" & vArtcode & "')"
	rs2.open sql,conn
	subrig=0
	do while not rs2.EOF and subrig<8
		subrig=subrig+1
	%>
	<tr>
		<td><b><% response.write(trim(rs2("matrice"))) %>:</b> <% response.write(trim(rs2("valore"))) %></td>
	</tr>
	<%
		rs2.movenext
	loop
	rs2.close
	%>
</table>

</div>
<%
'***** mettere 1 al posto di 111 per visualizare offerte
if vinofferta=111 then
	%>
	<div style="position:absolute; top: 90px; left:470px; width: 140px;height: 30px;font-family: Arial; font-size: 10pt;text-align:right; color:#666666">listino :<%response.write(priceForm(rs("listinoweb")))%></div>
	<div style="position:absolute; top: 40px; left:500px; width: 120px;height: 30px;font-family: Arial; font-size: 8pt;text-align:left; color:#666666">offerta valida fino al: <%response.write(rs("dataofferta")-1)%> e salvo esaurimento scorte</div>
	<div style="position:absolute; top: 90px; left:560px;z-index: 2;"><img src="images/offertasbarrata.png" alt="offetta" /></div>
	<div style="position:absolute; top: 50px; left:0px;z-index: 2;"><img src="images/angolo_offerta.gif" alt="offetta" /></div>

	<%
end if
%>
<div id="vislistweba<%response.write(rs("IDweblis"))%>" style="position:absolute; top: 121px; left:471px; width: 140px;height: 30px;font-family: Arial; font-size: 14pt;text-align:right; color:#333333"><%response.write(priceForm(rs("listinoweb")))%></div>
<div id="vislistwebb<%response.write(rs("IDweblis"))%>" style="position:absolute; top: 120px; left:470px; width: 140px;height: 30px;font-family: Arial; font-size: 14pt;text-align:right; color:#cc6600"><%response.write(priceForm(rs("listinoweb")))%></div>
<div style="position:absolute; top: 150px; left:470px; width: 150px;height: 30px; background:url('images/tasto_aggcarrello.jpg') no-repeat 1px 1px; cursor:pointer;" onclick="location.href='index.asp?IDvtipo2=<% response.write(IDvtipo2 ) %>&strmat=<% response.write(strmat) %>&strval=<% response.write(strval) %>&order=<% response.write(order) %>&offerte=<% response.write(offerte) %>&pagesize=<% response.write(pagesize) %>&basketArt=<%response.write(vArtcode)%>&selebasket=1&expoqt=<% response.write(expoqt) %>'"></div>

<div style="position:absolute; top: 190px; left:450px; width: 15px; height: 15px; background:url('images/itemlist_dxup.gif') no-repeat 0px 0px"></div>
<div style="position:absolute; top: 230px; left:450px; width: 15px; height: 15px; background:url('images/itemlist_dxdw.gif') no-repeat 0px 0px"></div>
<div style="position:absolute; top: 205px; left:450px; width: 15px; height: 25px; background:url('images/itemlist_dxce.gif') repeat-y 0px 0px"></div>
<div style="position:absolute; top: 230px; left:0px; width: 15px; height: 15px; background:url('images/itemlist_sxdw.gif') no-repeat 0px 0px"></div>
<div style="position:absolute; top: 230px; left:15px; width: 435px; height: 15px; background:url('images/itemlist_cedw.gif') repeat-x 0px 0px"></div>
<div style="position:absolute; top: 210px; left:5px; width:430px;height: 10px;font-family: Arial; font-size: 10pt;text-align:left; color:#666666"> 
<% 
if expoqt=1 then
	%>
	<div style="position:absolute; top: 0px; left:0px;">Dipo : <%response.write(rs("dispo"))%> - Q.tà Expo : <%response.write(rs("qtaexpo"))%></div>
	
	<%
else
	if cint("0" & rs("dispo"))>0 then%>
	<div style="position:absolute; top: 0px; left:0px;"><img src="images/select2.gif" alt="Disponibile" /> Prodotto Disponibile in <b>3/4 gg</b></div>
	<%else%>
	<div style="position:absolute; top: 0px; left:0px;"><img src="images/select1.gif" alt="Non disponibile" /> Prodotto non disponibile con media di arrivo <b>1 settimana</b></div>
	<%
	end if
end if%>
</div>

<div style="position:absolute; top: 190px; left:605px; width: 15px; height: 15px; background:url('images/itemlist_dxup.gif') no-repeat 0px 0px"></div>
<div style="position:absolute; top: 230px; left:605px; width: 15px; height: 15px; background:url('images/itemlist_dxdw.gif') no-repeat 0px 0px"></div>
<div style="position:absolute; top: 205px; left:605px; width: 15px; height: 25px; background:url('images/itemlist_dxce.gif') repeat-y 0px 0px"></div>
<div style="position:absolute; top: 230px; left:470px; width: 15px; height: 15px; background:url('images/itemlist_sxdw.gif') no-repeat 0px 0px"></div>
<div style="position:absolute; top: 230px; left:485px; width: 120px; height: 15px; background:url('images/itemlist_cedw.gif') repeat-x 0px 0px"></div>
<div style="position:absolute; top: 211px; left:481px; width: 130px;height: 20px;font-family: Arial; font-size: 10pt;text-align:center; color:#333333"><%response.write(vArtcode)%></div>
<div style="position:absolute; top: 210px; left:480px; width: 130px;height: 20px;font-family: Arial; font-size: 10pt;text-align:center; color:#cc6600"><%response.write(vArtcode)%></div>
<% if cint("0" & livello)>4 then %>
	<div style="position:absolute; top: 50px; left: 340px; width: 105px; height: 120px;border: 1px solid #666666">Rotat.
	<img id="Rrotimg<%response.write(rs("IDweblis"))%>" src="images/select2.gif" alt="rotation" style="cursor:pointer;display:<%if rs("rotation")=true then response.write("block") else response.write("none") end if%>;" onclick="FRsubmaster.location.href='FRsubmas.asp?IDw=<%response.write(rs("IDweblis"))%>&act=1'"/>
	<img id="Vrotimg<%response.write(rs("IDweblis"))%>" src="images/select1.gif" alt="rotation" style="cursor:pointer;display:<%if rs("rotation")=true then response.write("none") else response.write("block") end if%>;" onclick="FRsubmaster.location.href='FRsubmas.asp?IDw=<%response.write(rs("IDweblis"))%>&act=1'"/>
	</div>
	<div style="position:absolute; top: 80px; left: 342px; width: 100px; height: 15px;">Cos.clone:<%response.write(priceForm(rs("costoweb")))%></div>
	<div style="position:absolute; top: 95px; left: 342px; width: 100px; height: 15px;">Web-ric(<%response.write(ricarico)%>)<input type="text" id="vlistiweb" name="vlistiweb" value="<%response.write(rs("listinoweb"))%>" onchange="FRsubmaster.location.href='FRsubmas.asp?IDw=<%response.write(rs("IDweblis"))%>&act=3&listinoweb='+ $(this).val()" size="5"></div>
	<% if expoqt=1 then %>
	<div style="position:absolute; top: 130px; left: 342px; width: 100px; height: 15px;">Expo N/IVA|IVA<input type="text" name="vpreexpo" value="<%response.write(rs("PREZZO"))%>" size="5"></div>
	<div style="position:absolute; top: 145px; left: 395px; width: 40px; height: 15px;border: 1px solid #666666;background-color: #ff3300;cursor:pointer;" onclick="FRsubmaster.location.href='FRsubmas.asp?IDw=<%response.write(rs("IDweblis"))%>&act=3&listinoweb=<%response.write(int((rs("PREZZO")*1.21/1.2)*100)/100)%>' "><%response.write(Formatnumber(rs("PREZZO")*1.21,2))%></div>
	<%
	end if
end if%>

</div>
<%
	end if
	rs.movenext
loop
rs.close

%>

<div style="position:absolute; left:20px; top: 0px; width: 620px; height: 30px;">

<div class="<%if pagecorre=1 then response.write("taspagenoatt") else response.write("taspageatt") end if%>" <%if pagecorre<>1 then%>onclick="location.href='index.asp?IDvtipo2=<% response.write(IDvtipo2 ) %>&strmat=<% response.write(strmat) %>&strval=<% response.write(strval) %>&pagecorre=1&pagesize=<% response.write(pagesize) %>&order=<% response.write(order) %>&offerte=<% response.write(offerte) %>&expoqt=<% response.write(expoqt) %>'"<%end if%>>&lt;&lt;</div>
<div style="float:left; width: 2px; height: 20px; background:#ffffff;"></div>
<div class="<%if pagecorre=1 then response.write("taspagenoatt") else response.write("taspageatt") end if%>" <%if pagecorre<>1 then%>onclick="location.href='index.asp?IDvtipo2=<% response.write(IDvtipo2 ) %>&strmat=<% response.write(strmat) %>&strval=<% response.write(strval) %>&pagecorre=<% response.write(pagecorre-1) %>&pagesize=<% response.write(pagesize) %>&order=<% response.write(order) %>&offerte=<% response.write(offerte) %>&expoqt=<% response.write(expoqt) %>'"<%end if%>>&lt;</div>
<div style="float:left; width: 2px; height: 20px; background:#ffffff;"></div>
<div class="<%if pagecorre=1 then response.write("taspagesel") else response.write("taspageatt") end if%>" <%if pagecorre<>1 then%>onclick="location.href='index.asp?IDvtipo2=<% response.write(IDvtipo2 ) %>&strmat=<% response.write(strmat) %>&strval=<% response.write(strval) %>&pagecorre=1&pagesize=<% response.write(pagesize) %>&order=<% response.write(order) %>&offerte=<% response.write(offerte) %>&expoqt=<% response.write(expoqt) %>'"<%end if%>>1</div>
<div style="float:left; width: 2px; height: 20px; background:#ffffff;"></div>
<%
xx=2	
if pagecorre>4 then
	xx=pagecorre-2
	%>
	<div style="float:left; width: 20px; height: 20px; background:#ffffff;">...</div>
	<%
end if
do while xx<fix(totele/pagesize)+1
	if xx>2+pagecorre and xx>6 then
		%>
	<div style="float:left; width: 20px; height: 20px; background:#ffffff;">...</div>
		<%
		xx=fix(totele/10)+1
	else
		%>
		<div class="<%if pagecorre=xx then response.write("taspagesel") else response.write("taspageatt") end if%>" <%if pagecorre<>xx then%>onclick="location.href='index.asp?IDvtipo2=<% response.write(IDvtipo2 ) %>&strmat=<% response.write(strmat) %>&strval=<% response.write(strval) %>&pagecorre=<%response.write(xx)%>&pagesize=<% response.write(pagesize) %>&order=<% response.write(order) %>&offerte=<% response.write(offerte) %>&expoqt=<% response.write(expoqt) %>'"<%end if%>><%response.write(xx)%></div>
		<div style="float:left; width: 2px; height: 20px; background:#ffffff;"></div>
		<%
	end if
	xx=xx+1
loop
if fix(totele/10)+1>1 then
%>
<div class="<%if pagecorre=fix(totele/10)+1 then response.write("taspagesel") else response.write("taspageatt") end if%>" <%if pagecorre<>fix(totele/10)+1 then%>onclick="location.href='index.asp?IDvtipo2=<% response.write(IDvtipo2 ) %>&strmat=<% response.write(strmat) %>&strval=<% response.write(strval) %>&pagecorre=<%response.write(fix(totele/pagesize)+1)%>&pagesize=<% response.write(pagesize) %>&order=<% response.write(order) %>&offerte=<% response.write(offerte) %>&expoqt=<% response.write(expoqt) %>'"<%end if%>><%response.write(fix(totele/pagesize)+1)%></div>
<div style="float:left; width: 2px; height: 20px; background:#ffffff;"></div>
<%end if%>
<div class="<%if pagecorre=fix(totele/pagesize)+1 then response.write("taspagenoatt") else response.write("taspageatt") end if%>" <%if pagecorre<>fix(totele/pagesize)+1 then%>onclick="location.href='&offerte=<% response.write(offerte) %>IDvtipo2=<% response.write(IDvtipo2 ) %>&strmat=<% response.write(strmat) %>&strval=<% response.write(strval) %>&pagecorre=<%response.write(pagecorre+1)%>&pagesize=<% response.write(pagesize) %>&order=<% response.write(order) %>&offerte=<% response.write(offerte) %>&expoqt=<% response.write(expoqt) %>'"<%end if%>>&gt;</div>
<div style="float:left; width: 2px; height: 20px; background:#ffffff;"></div>
<div class="<%if pagecorre=fix(totele/pagesize)+1 then response.write("taspagenoatt") else response.write("taspageatt") end if%>" <%if pagecorre<>fix(totele/pagesize)+1 then%>onclick="location.href='index.asp?IDvtipo2=<% response.write(IDvtipo2 ) %>&strmat=<% response.write(strmat) %>&strval=<% response.write(strval) %>&pagecorre=<%response.write(fix(totele/pagesize)+1)%>&pagesize=<% response.write(pagesize) %>&order=<% response.write(order) %>&offerte=<% response.write(offerte) %>&expoqt=<% response.write(expoqt) %>'"<%end if%>>&gt;&gt;</div>

</div>



</div>
<% if cint("0" & livello)>4 then %>
	<div style="display:none; position:absolute; top: 250px; left:450px; width: 35px; height: 26px;">
	<iframe id="FRsubmaster" name="FRsubmaster" width="100%" height="100%" src="FRsubmas.asp"></iframe>
	</div>
<%end if%></td>