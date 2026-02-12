<script language=javascript>
maxdd=31
</script>
<%
sql="SELECT ivabase FROM Proggressivi WHERE (IDAz = " & IDAz & ")"
rs.open sql,conn
if not rs.EOF then
	ivabase=cint("0" & rs("ivabase"))
end if
rs.close

vdatainiyy=request.form("vdatainiyy")
if vdatainiyy="" then
	xvdatainiyy=1980
	xvdatainimm=1
	xvdatainidd=1
	xvdatafineyy=year(date())
	xvdatafinemm=month(date())
	xvdatafinedd=day(date())
	xvtiprif=0
	xvvalrif=0
	sqladd1=""
	sqladd2=""
else
	xvdatainiyy=vdatainiyy
	xvdatainimm=request.form("vdatainimm")
	xvdatainidd=request.form("vdatainidd")
	xvdatafineyy=request.form("vdatafineyy")
	xvdatafinemm=request.form("vdatafinemm")
	xvdatafinedd=request.form("vdatafinedd")
	xvtiprif=request.form("vtiprif")
	if ISNull(request.form("vvalrif")) then
		xvvalrif=0
	else
		xvvalrif=csng(request.form("vvalrif"))
	end if
	vdataini=xvdatainidd & "/" & xvdatainimm & "/" & xvdatainiyy
	xvdataini=vdataini
	vdatafine=xvdatafinedd & "/" & xvdatafinemm & "/" & xvdatafineyy
	xvdatafine=vdatafine
	sqladd1="AND (derivedtbl_1.Data Between '" & DateForSQL(vdataini) & "' And '" & DateForSQL(vdatafine) & "') "
	if (xvtiprif=1) then
		sqladd2=" HAVING (SUM(derivedtbl_1.Dare - derivedtbl_1.Avere) > " & xvvalrif & ") "
	end if
	if (xvtiprif=2) then
		sqladd2=" HAVING (SUM(derivedtbl_1.Dare - derivedtbl_1.Avere) < " & xvvalrif & ") "
	end if
	if (xvtiprif=3) then
		sqladd2=" HAVING (SUM(derivedtbl_1.Dare - derivedtbl_1.Avere) = " & xvvalrif & ") "
	end if
	if (xvtiprif=4) then
		sqladd2=" HAVING (SUM(derivedtbl_1.Dare - derivedtbl_1.Avere) <> " & xvvalrif & ") "
	end if

	colelemento="background-color: #99ff33;"
end if




xriv=0
filtxt=""


sql="SELECT Ditte.IDDitta, Ditte.Ditta, SUM(derivedtbl_1.Dare) AS DareDit, SUM(derivedtbl_1.Avere) AS AvereDit, SUM(derivedtbl_1.Dare - derivedtbl_1.Avere) AS SaldoDit FROM (SELECT Data, Importo AS Dare, 0 AS Avere, IDDitta, Data AS DataEmissione, 1 AS Estratto, Mark, IDMastro, IDAz FROM Fatture UNION SELECT Data, 0 AS Expr2, Importo, IDDitta, DataEmissione, Estratto, Mark, IDBanca2, IDAz FROM Banca2 UNION SELECT Data, Dare, Avere, IDDitta, NULL AS DataEmissione, 1 AS Estratto, Mark, IDMastro, IDAz FROM  Mastro) AS derivedtbl_1 RIGHT OUTER JOIN Ditte ON derivedtbl_1.IDDitta = Ditte.IDDitta WHERE (Ditte.IDAz = " & IDAz & ")" & sqladd1 & " GROUP BY Ditte.IDDitta, Ditte.Ditta " & sqladd2

'response.write(sql)
%>
<div style="position:absolute; left:160px; width:805px">
<img src="images/tit-base.gif" alt="carrello" width="792" height="60" border="0">
<div style="position:absolute; left:20px; width:150px; top:20px;text-align:center;color:#ffffff;font-family: Arial;font-size: 15px;">RIEP.FORNITORI</div>
</div>

<div style="position:absolute; top:220px;left:0px; width:151px; height: 280px; border: 1px solid #666666;background-color: #cccccc;">
<div style="position:absolute; top:0px; left:0px; width: 150px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">Filtri ricerca</div>

<br>
<form method="POST" id="formFRRep" action="index.asp?page=console&consoleact=13" style="font-family: Arial; font-size: 10px">
			<div style="position:absolute; top:25px; left:5px;">Dal (in formato dd/mm/yyyy)<br>
				<input type="text" id="vdatainidd" name="vdatainidd" size="1" style="padding:0; font-size: 10px; font-family: Arial; height:14px; font-size: 10px;<% response.write(colelemento) %>" onchange="if ($('#vdatainidd').val()<1 ){$('#vdatainidd').val(1)}; if( $('#vdatainidd').val()>maxdd) {$('#vdatainidd').val(maxdd)}" value="<% response.write(xvdatainidd) %>">
				<select name="vdatainimm" style="padding:0; font-size: 10px; font-family: Arial; <% response.write(colelemento) %>" onchange="if ((this.value==11) || (this.value==4) || (this.value==6) || (this.value==9)) {maxdd=30;} else { maxdd=31;}; if (this.value==2) {if (annobise($('#vdatainiyy').val())==true){maxdd=29;} else {maxdd=28}}; if($('#vdatainidd').val()>maxdd){$('#vdatainidd').val(maxdd)};">
	       		<option <% if xvdatainimm=1 then response.write("selected") end if %> value="1">Gennaio</option>
	       		<option <% if xvdatainimm=2 then response.write("selected") end if %> value="2">Febbraio</option>
	       		<option <% if xvdatainimm=3 then response.write("selected") end if %> value="3">Marzo</option>
	       		<option <% if xvdatainimm=4 then response.write("selected") end if %> value="4">Aprile</option>
	       		<option <% if xvdatainimm=5 then response.write("selected") end if %> value="5">Maggio</option>
	       		<option <% if xvdatainimm=6 then response.write("selected") end if %> value="6">Giugno</option>
	       		<option <% if xvdatainimm=7 then response.write("selected") end if %> value="7">Luglio</option>
	       		<option <% if xvdatainimm=8 then response.write("selected") end if %> value="8">Agosto</option>
	       		<option <% if xvdatainimm=9 then response.write("selected") end if %> value="9">Settembre</option>
	       		<option <% if xvdatainimm=10 then response.write("selected") end if %> value="10">Ottobre</option>
	       		<option <% if xvdatainimm=11 then response.write("selected") end if %> value="11">Novembre</option>
	       		<option <% if xvdatainimm=12 then response.write("selected") end if %> value="11">Dicembre</option>
       		</select>
				<input type="text" id="vdatainiyy" name="vdatainiyy" size="1" onchange="if ($('#vdatainiyy').val()<1980 ){$('#vdatainiyy').val(1980)}; if( $('#vdatainiyy').val()><% response.write(xvdatainiyy) %>) {$('#vdatainiyy').val(<% response.write(xvdatainiyy) %>)}" style="padding:0; font-size: 10px; font-family: Arial; height:14; font-size: 10px; <% response.write(colelemento) %>" value="<% response.write(xvdatainiyy) %>">
			</div>
			<div style="position:absolute; top:55px; left:5px;">Al (in formato dd/mm/yyyy)<br>
				<input type="text" id="vdatafinedd" name="vdatafinedd" size="1" style="padding:0; font-size: 10px; font-family: Arial; height:14px;<% response.write(colelemento) %>" onchange="if ($('#vdatafinedd').val()<1 ){$('#vdatafinedd').val(1)}; if( $('#vdatafinedd').val()>maxdd) {$('#vdatafinedd').val(maxdd)}" value="<% response.write(xvdatafinedd) %>">
				<select name="vdatafinemm" style="padding:0; font-size: 10px; font-family: Arial; <% response.write(colelemento) %>" onchange="if ((this.value==11) || (this.value==4) || (this.value==6) || (this.value==9)) {maxdd=30;} else { maxdd=31;}; if (this.value==2) {if (annobise($('#vdatafineyy').val())==true){maxdd=29;} else {maxdd=28}}; if($('#vdatafinedd').val()>maxdd){$('#vdatafinedd').val(maxdd)};">
	       		<option <% if xvdatafinemm=1 then response.write("selected") end if %> value="1">Gennaio</option>
	       		<option <% if xvdatafinemm=2 then response.write("selected") end if %> value="2">Febbraio</option>
	       		<option <% if xvdatafinemm=3 then response.write("selected") end if %> value="3">Marzo</option>
	       		<option <% if xvdatafinemm=4 then response.write("selected") end if %> value="4">Aprile</option>
	       		<option <% if xvdatafinemm=5 then response.write("selected") end if %> value="5">Maggio</option>
	       		<option <% if xvdatafinemm=6 then response.write("selected") end if %> value="6">Giugno</option>
	       		<option <% if xvdatafinemm=7 then response.write("selected") end if %> value="7">Luglio</option>
	       		<option <% if xvdatafinemm=8 then response.write("selected") end if %> value="8">Agosto</option>
	       		<option <% if xvdatafinemm=9 then response.write("selected") end if %> value="9">Settembre</option>
	       		<option <% if xvdatafinemm=10 then response.write("selected") end if %> value="10">Ottobre</option>
	       		<option <% if xvdatafinemm=11 then response.write("selected") end if %> value="11">Novembre</option>
	       		<option <% if xvdatafinemm=12 then response.write("selected") end if %> value="11">Dicembre</option>
       		</select>
				<input type="text" id="vdatafineyy" name="vdatafineyy" size="1" onchange="if ($('#vdatafineyy').val()<1980 ){$('#vdatafineyy').val(1980)}; if( $('#vdatafineyy').val()><% response.write(xvdatafineyy) %>) {$('#vdatafineyy').val(<% response.write(xvdatafineyy) %>)}" style="padding:0; font-size: 10px; font-family: Arial; height:14; font-size: 10px; <% response.write(colelemento) %>" value="<% response.write(xvdatafineyy) %>">
			</div>
			
			<div style="position:absolute; top:90px; left:5px;">Filtro su saldo<br>

			<select size="1" id="vtiprif" name="vtiprif" style="padding:0; font-size: 10px; font-family: Arial; <% response.write(colelemento) %>" onchange="if (this.value==0) { $('#disvvalrif').css('display','none'); } else { $('#disvvalrif').css('display','block');  } " >
			<option <% if xvtiprif=0 then response.write("selected ") end if %>value="0">Tutti</option>
			<option <% if xvtiprif=1 then response.write("selected ") end if %>value="1">Maggiore di</option>
			<option <% if xvtiprif=2 then response.write("selected ") end if %>value="2">Minore di</option>
			<option <% if xvtiprif=3 then response.write("selected ") end if %>value="3">Uguale a</option>
			<option <% if xvtiprif=4 then response.write("selected ") end if %>value="4">Diverso di</option>
			</select>
			</div>
			<div id="disvvalrif" style="position:absolute; display:<% if tiprif=0 then response.write("none") else response.write("block") end if %>; top:101px; left:95px;">
			<input type="text" name="vvalrif" ID="vvalrif" size="3" style="font-family: Arial; font-size: 10px" value="<% response.write(xvvalrif) %>">
			</div>
	<input type="hidden" id="confform" name="confform" value="mod">

	<div class="tasto_base" style="top:250px; left:90px; width:60px;"><a href="#" onclick="formFRRep.submit();">filtra</a></div>
	</form>
</div>

<div style="position:absolute; top:60px;left:160px; width:805px;">
<div style="position:absolute; top:0px; left:0px; width: 805px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">Situazione Fornitori</div>
<div id="grid_tabdaav" style="position:absolute; overflow: auto; top:20px; left:0px; width: 805px; height: 450px;border: 1px solid #666666;">
	<table border="1" width="785" id="tabdaav" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#000000; border-left-style:solid; border-bottom-style:solid; padding-left:1px; padding-right:1px">
	<tr class="grid_tr" >
		<td width="200" height="12" style="font-family: arial; font-size: 10px;text-align:center;">Fornitore</td>
		<td width="45" height="12" style="font-family: arial; font-size: 10px;text-align:center;">Dare</td>
		<td width="45" height="12" style="font-family: arial; font-size: 10px;text-align:center;">Avere</td>
		<td width="45" height="12" style="font-family: arial; font-size: 10px;text-align:center;">Saldo</td>
		<td  height="12" style="font-family: arial; font-size: 10px"></td>
   	</tr>
   	</table>
	<table border="1" width="785" id="tabdaav" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#000000; border-left-style:solid; border-bottom-style:solid; padding-left:1px; padding-right:1px">

	<%
  	'response.write(sql)
  	rs.open sql,conn
  	rigg=0
	vTotdare=0
	vTotavere=0
	do while not rs.EOF
		if isnull(rs("DareDit")) then
			txdare=0
		else
			txdare=csng(rs("DareDit"))
		end if
		if isnull(rs("AvereDit")) then
			txavere=0
		else
			txavere=csng(rs("AvereDit"))
		end if

   		%>
		<tr class="rig_mini" <%	response.write("id=""ma" & rigg & """ ")%> onclick="top.location.href='index.asp?page=console&consoleact=4&IDD=<% response.write(rs("IDDitta")) %>';" >
  			<a  href="#">
  			<td width="200" height="17" style="font-family: arial; font-size: 10px;text-align:left;"><% response.write(rs("Ditta")) %></td>
  			<td width="45" height="17" style="font-family: arial; font-size: 10px;text-align:right;"><% response.write(formatnumber(txdare,2)) %></td>
  			<td width="45" height="17" style="font-family: arial; font-size: 10px;text-align:right;"><% response.write(formatnumber(txavere,2)) %></td>
  			<td width="45" height="17" style="font-family: arial; font-size: 10px;text-align:right;"><% response.write(formatnumber(txdare-txavere,2)) %></td>
  			<td style="font-family: arial; font-size: 10px"></td>
			</a>
      	</tr>
      	<%
      	rigg=rigg+1
   		vTotdare=vTotdare+ txdare
   		vTotavere=vTotavere+ txavere
      	rs.movenext
	loop
	rs.close
	%>

	
	
	</table>
</div>
</div>

<div style="position:absolute; top:60px;left:160px; width:805px;">


<div style="position:absolute; top:480px; left:0px; width: 805px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">Totali e statistiche</div>
<div id="grid_tabdaav" style="position:absolute; top:500px; left:0px; width: 805px; height: 60px;border: 1px solid #666666; background-color: #cccccc;">
<div style="position:absolute; top:5px; left:10px; width: 180px; height: 15px; border: 1px solid #666666;color:#000000;">Totale Dare : 
	<div style="position:absolute; top:0px; left:120px; width: 55px;text-align:right;"><% response.write(Formatnumber(vTotdare,2)) %></div></div>

<div style="position:absolute; top:5px; left:210px; width: 180px; height: 15px; border: 1px solid #666666;color:#000000;">Totale Avere : 
	<div style="position:absolute; top:0px; left:120px; width: 55px;text-align:right;"><% response.write(Formatnumber(vTotavere,2)) %></div></div>

<div style="position:absolute; top:5px; left:410px; width: 180px; height: 15px; border: 1px solid #666666;color:#000000;">Totale Saldo : 
	<div style="position:absolute; top:0px; left:120px; width: 55px;text-align:right;"><% response.write(Formatnumber(vTotdare-vTotavere,2)) %></div></div>

</div>
</div>


