<script language=javascript>
maxdd=31
</script>
<%
'IDB=clng("0" & request.querystring("IDB"))
'retforniIDsel=clng("0" & request.querystring("retforniIDsel"))
'retforniopesel=clng("0" & request.querystring("retforniopesel"))
'IDBnew=clng("0" & request.querystring("IDBnew"))

if session("TypeDB")=1 then
	addsql2=" (Scheda.IDAz = " & numsql & ") "
else 
	addsql2=""
end if
sql="SELECT ivabase FROM Proggressivi WHERE (IDAz=" & IDAz & ")"
rs.open sql,conn
if not rs.EOF then
	ivabase=cint("0" & rs("ivabase"))
end if
rs.close

vdatainiyy=request.form("vdatainiyy")
if vdatainiyy="" then
	'xvdatainiyy=year(date())
	'xvdatainimm=month(date())
	xvdatainiyy=1980
	xvdatainimm=1
	xvdatainidd=1
	xvdatafineyy=year(date())
	xvdatafinemm=month(date())
	xvdatafinedd=day(date())

else
	xvdatainiyy=vdatainiyy
	xvdatainimm=request.form("vdatainimm")
	xvdatainidd=request.form("vdatainidd")
	xvdatafineyy=request.form("vdatafineyy")
	xvdatafinemm=request.form("vdatafinemm")
	xvdatafinedd=request.form("vdatafinedd")
	colelemento="background-color: #99ff33;"
end if
vdataini=xvdatainidd & "/" & xvdatainimm & "/" & xvdatainiyy
xvdataini=vdataini

vdatafine=xvdatafinedd & "/" & xvdatafinemm & "/" & xvdatafineyy
xvdatafine=vdatafine

filtxt=""
xvordina1=cint("0" & request.form("vordina1"))
if xvordina1=0 then
	xvordina1=1
end if
Select Case xvordina1
	case 1
		filtxt=filtxt & " ORDER BY Cognome, Nome, Rivendi "
	case 2
		filtxt=filtxt & " ORDER BY Cognome DESC, Nome DESC, Rivendi DESC "
	case 3
		filtxt=filtxt & " ORDER BY ddare "
	case 4
		filtxt=filtxt & " ORDER BY ddare DESC "
	case 5
		filtxt=filtxt & " ORDER BY averepag "
	case 6
		filtxt=filtxt & " ORDER BY averepag DESC "
	case 7
		filtxt=filtxt & " ORDER BY saldo "
	case 8
		filtxt=filtxt & " ORDER BY saldo DESC "
end select


xriv=0



sql = "SELECT Cognome, Nome, Rivendi, dareordi, darepag, averepag, IDClienti, ISNULL(dareordi, 0) + ISNULL(darepag, 0) - ISNULL(averepag, 0) AS saldo,ISNULL(dareordi, 0) + ISNULL(darepag, 0) AS ddare FROM (SELECT Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.Rivendi, SUM(Scheda.Dare) AS dareordi, derivedtbl_1.darepag, derivedtbl_1.averepag , Anagrafico.IDClienti FROM Anagrafico LEFT OUTER JOIN (SELECT IDCliente, SUM(darex) AS darepag, SUM(averex) AS averepag FROM (SELECT IDCliente, SUM(Dare) AS darex, SUM(Avere) AS averex FROM DaAv WHERE ((Data) Between '" & DateForSQL(vdataini) & "' And '" & DateForSQL(vdatafine) & "') GROUP BY IDCliente UNION SELECT IDCliente, 0 AS Expr2, SUM(Importo) AS Expr1 FROM Finanziamenti WHERE ((Operazione = 1) AND ((Data) Between '" & DateForSQL(vdataini) & "' And '" & DateForSQL(vdatafine) & "')) GROUP BY IDCliente) AS derivedtbl_1_1 GROUP BY IDCliente) AS derivedtbl_1 ON Anagrafico.IDClienti = derivedtbl_1.IDCliente LEFT OUTER JOIN Scheda ON Anagrafico.IDClienti = Scheda.IDCliente WHERE ((Anagrafico.IDAz = " & IDAz & ") and ((Scheda.Data) Between '" & DateForSQL(vdataini) & "' And '" & DateForSQL(vdatafine) & "')) GROUP BY Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.Rivendi, derivedtbl_1.darepag, Anagrafico.IDClienti, derivedtbl_1.averepag )  AS derivedtbl_1 " & filtxt

'response.write(sql)
%>
<div style="position:absolute; left:160px; width:805px">
<img src="images/tit-base.gif" alt="carrello" width="792" height="60" border="0">
<div style="position:absolute; left:20px; width:150px; top:20px;text-align:center;color:#ffffff;font-family: Arial;font-size: 15px;">DARE/AVERE</div>
</div>

<div style="position:absolute; top:220px;left:0px; width:151px; height: 280px; border: 1px solid #666666;background-color: #cccccc;">
<div style="position:absolute; top:0px; left:0px; width: 150px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">Filtri ricerca</div>

<br>
<form method="POST" id="formFRRep" action="index.asp?page=console&consoleact=11" style="font-family: Arial; font-size: 10px">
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
				<input type="text" id="vdatafinedd" name="vdatafinedd" size="1" style="padding:0; font-size: 10px; font-family: Arial; height:14px; font-size: 10px;<% response.write(colelemento) %>" onchange="if ($('#vdatafinedd').val()<1 ){$('#vdatafinedd').val(1)}; if( $('#vdatafinedd').val()>maxdd) {$('#vdatafinedd').val(maxdd)}" value="<% response.write(xvdatafinedd) %>">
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
			
			<div style="position:absolute; top:90px; left:5px;">Ordinamento n.1<br>
				<select name="vordina1" style="padding:0; font-size: 10px; font-family: Arial; <% response.write(colelemento) %>" >
	       		<option <% if xvordina1=1 then response.write("selected") end if %> value="1">Data (Cresc.)</option>
	       		<option <% if xvordina1=2 then response.write("selected") end if %> value="2">Data (Decr.)</option>
	       		<option <% if xvordina1=3 then response.write("selected") end if %> value="3">Cliente (Cresc.)</option>
	       		<option <% if xvordina1=4 then response.write("selected") end if %> value="4">Cliente (Decr.)</option>
	       		<option <% if xvordina1=5 then response.write("selected") end if %> value="5">Importo (Cresc.)</option>
	       		<option <% if xvordina1=6 then response.write("selected") end if %> value="6">Importo (Decr.)</option>
       			</select>
			</div>
	<input type="hidden" id="confform" name="confform" value="mod">

	<div class="tasto_base" style="top:250px; left:90px; width:60px;"><a href="#" onclick="formFRRep.submit();">filtra</a></div>
	</form>
</div>

<div style="position:absolute; top:60px;left:160px; width:805px;">
<div style="position:absolute; top:0px; left:0px; width: 805px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">Situazione clienti dare /avere</div>
<div id="grid_tabdaav" style="position:absolute; overflow: auto; top:20px; left:0px; width: 805px; height: 450px;border: 1px solid #666666;">
	<table border="1" width="785" id="tabdaav" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#000000; border-left-style:solid; border-bottom-style:solid; padding-left:1px; padding-right:1px">
	<tr class="grid_tr" >
		<td width="620" height="12" style="font-family: arial; font-size: 10px;text-align:center;">Cliente</td>
		<td width="55" height="12" style="font-family: arial; font-size: 10px;text-align:center;">Dare</td>
		<td width="55" height="12" style="font-family: arial; font-size: 10px;text-align:center;">Avere</td>
		<td width="55" height="12" style="font-family: arial; font-size: 10px;text-align:center;">Saldo</td>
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
		if isnull(rs("dareordi")) then
			txdareordi=0
		else
			txdareordi=csng(rs("dareordi"))
		end if
		if isnull(rs("darepag")) then
			txdarepag=0
		else
			txdarepag=csng(rs("darepag"))
		end if
		txdare=txdareordi+txdarepag
		if isnull(rs("averepag")) then
			txavere=0
		else
			txavere=csng(rs("averepag"))
		end if
		
  		%>
		<tr class="rig_mini" <%	response.write("id=""ma" & rigg & """ ")%> onclick="//FRopera.location.href='InmagaFRopera.asp?&IDmaga=0';" >
  			<a  href="#">
  			<td width="620" height="12" style="font-family: arial; font-size: 10px;text-align:left;"><% response.write(rs("Cognome") & " " & rs("Nome") & rs("Rivendi")) %></td>
  			<td width="55" height="12" style="font-family: arial; font-size: 10px;text-align:right;"><% response.write(formatnumber(txdare,2)) %></td>
  			<td width="55" height="12" style="font-family: arial; font-size: 10px;text-align:right;"><% response.write(formatnumber(txavere,2)) %></td>
  			<td width="55" height="12" style="font-family: arial; font-size: 10px;text-align:right;"><% response.write(formatnumber(txdare-txavere,2)) %></td>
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
