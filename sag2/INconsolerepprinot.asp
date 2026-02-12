<script language=javascript>
maxdd=31
</script>
<%
'IDB=clng("0" & request.querystring("IDB"))
'retforniIDsel=clng("0" & request.querystring("retforniIDsel"))
'retforniopesel=clng("0" & request.querystring("retforniopesel"))
'IDBnew=clng("0" & request.querystring("IDBnew"))

sql="SELECT ivabase FROM Proggressivi WHERE (IDAz=" & IDAz & ")"
rs.open sql,conn
if not rs.EOF then
	ivabase=cint("0" & rs("ivabase"))
end if
rs.close

vdatainiyy=request.form("vdatainiyy")
if vdatainiyy="" then
	xvdatainiyy=year(date())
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


	sql = "SELECT IDFinanziaria FROM Finanziarie WHERE (PrNo = 1)"
	rs.open sql,conn
	if not rs.EOF then
		xxfina=""
		xxfina2=""
		do while not rs.EOF
			if xxfina<>"" then
				xxfina=xxfina & " OR "
				xxfina2=xxfina2 & " OR "
			end if
			xxfina=xxfina & "(IDFinanziaria = " & clng("0" & rs("IDFinanziaria")) & ")"
			xxfina2=xxfina2 & "(Finanziamenti.IDFinanziaria = " & clng("0" & rs("IDFinanziaria")) & ")"
			rs.movenext
		loop
	else
		xxfina="(IDFinanziaria = 999)"
		xxfina2="(Finanziamenti.IDFinanziaria = 999)"
	end if	
	rs.close
	sql = "SELECT IDBanca FROM Banca WHERE (PrNo = 1)"
	rs.open sql,conn
	if not rs.EOF then
		xxbanca=" AND "
		xxbanca2=" AND "
		xxbanca3=""
		do while not rs.EOF
			if xxbanca<>" AND " then
				xxbanca=xxbanca & " OR "
				xxbanca2=xxbanca2 & " OR "
				xxbanca3=xxbanca3 & " OR "
			end if
			xxbanca=xxbanca & "(Banca.IDBanca = " & clng("0" & rs("IDBanca"))& ")"
			xxbanca2=xxbanca2 &"(IDBanca = " & clng("0" & rs("IDBanca"))& ")"
			xxbanca3=xxbanca3 &"(Banca1.IDBanca = " & clng("0" & rs("IDBanca"))& ")"
			rs.movenext
		loop
	else
		xxbanca="AND (Banca.IDBanca = 999)"
		xxbanca2="AND (IDBanca = 999)"
		xxbanca3="(Banca1.IDBanca = 999)"
	end if	
	rs.close

	sql = "SELECT DataPN, OpePN, DescriPN, ImpoPN, Impo2PN, Descri2PN, Descri3PN FROM ( "	
		'sql=sql & "SELECT ChiusureFiscali.DataChiu AS DataPN, 10 AS OpePN, 'Des' AS DescriPN, ChiusureFiscali.Chiusura AS ImpoPN, PrimaNotaSubQ_1.Impo AS Impo2PN, "
		sql=sql & "SELECT ChiusureFiscali.DataChiu AS DataPN, 10 AS OpePN, 'Des' AS DescriPN, ChiusureFiscali.Rep1 + ChiusureFiscali.Rep2 + ChiusureFiscali.Rep3 + ChiusureFiscali.Rep4 AS ImpoPN, PrimaNotaSubQ_1.Impo AS Impo2PN, "
		
		sql=sql & "'Des' AS Descri2PN, 'Des' AS Descri3PN FROM ChiusureFiscali LEFT OUTER JOIN "
		sql=sql & "(SELECT IDFinanziamento AS Id, Data, SUM(Importo) AS Impo FROM Finanziamenti GROUP BY Data, IDFinanziaria, IDFinanziamento "
			sql=sql & "HAVING " & xxfina & ") AS PrimaNotaSubQ_1 ON ChiusureFiscali.DataChiu = PrimaNotaSubQ_1.Data "
		sql=sql & "UNION "
		sql=sql & "SELECT Finanziamenti.Data, 20 AS Expr1, Finanziarie.Finanziaria AS DescriPN, Finanziamenti.Importo AS ImpoPN, 0 AS Impo2PN, "
		sql=sql & "Anagrafico.Cognome AS Descri2PN, 'Des' AS Descri3PN FROM Anagrafico INNER JOIN Finanziamenti INNER JOIN "
		sql=sql & "Finanziarie ON Finanziamenti.IDFinanziaria = Finanziarie.IDFinanziaria ON Anagrafico.IDClienti = Finanziamenti.IDCliente "
			sql=sql & "WHERE (" & xxfina2 & ") "
		sql=sql & "GROUP BY Finanziamenti.Importo, Finanziamenti.Data, Finanziarie.Finanziaria, Anagrafico.Cognome "
		sql=sql & "UNION "
		sql=sql & "SELECT DaAv.Data AS DataPN, 30 AS OpePN, FatClie1.Intestazione AS DescriPN, DaAv.Avere AS ImpoPN, 0 AS Impo2PN, "
		sql=sql & "CAST(FatClie1.Numero AS varchar) AS Descri2PN, CAST(FatClie1.Data AS varchar) AS Descri3PN FROM FatClie1 INNER JOIN DaAv INNER JOIN "
		sql=sql & "RelFat ON DaAv.IDDaAv = RelFat.IDDaAv ON FatClie1.IDFat = RelFat.IDFat1 "
		sql=sql & "UNION "
		sql=sql & "SELECT Banca2.Data, 40 + Banca2.Operazione AS OpePN, Ditte.Ditta + N' : ' + Banca2.Descrizione AS DescriPN, Banca2.Importo AS ImpoPN, "
		sql=sql & "0 AS Impo2PN, Banca2.Numero AS Descri2PN, Banca.Banca AS Descri3PN FROM Banca2 "
		sql=sql & "INNER JOIN Ditte ON Banca2.IDDitta = Ditte.IDDitta INNER JOIN Banca ON Banca2.IDBanca = Banca.IDBanca "
			sql=sql & "WHERE ((Banca2.Estratto = 1) " & xxbanca & ") "
		sql=sql & "UNION "
	'	sql=sql & "SELECT Data AS DataPN, 50 AS OpePN, Banca AS DescriPN, SommaDiDare AS ImpoPN, SommaDiDare AS Impo2PN, 'Des' AS Descri2PN, "
	'	sql=sql & "'Des' AS Descri3PN FROM "
	'	sql=sql & "(SELECT     Banca1.Data, SUM(Banca1.Dare) AS SommaDiDare, Banca_1.Banca FROM Banca1 "
	'	sql=sql & "INNER JOIN Banca AS Banca_1 ON Banca1.IDBanca = Banca_1.IDBanca "
	'		sql=sql & "WHERE (Banca1.Operazione = 4) OR (Banca1.Operazione = 9) "
	'	sql=sql & "GROUP BY Banca1.Data, Banca_1.Banca, Banca1.IDBanca "
	'		sql=sql & "HAVING " & xxbanca3 & ") AS PrimaNotaSubQ2 "
		sql=sql & "SELECT Data AS DataPN, 50 AS OpePN, Banca AS DescriPN, SommaDiDare AS ImpoPN, SommaDiDare AS Impo2PN, 'Des' AS Descri2PN, "
		sql=sql & "'Des' AS Descri3PN FROM "
		sql=sql & "(SELECT Banca1.Data, SUM(Banca1.Dare) AS SommaDiDare, Banca.Banca FROM Banca1 "
		sql=sql & "INNER JOIN Banca ON Banca1.IDBanca = Banca.IDBanca "
			sql=sql & "WHERE (Banca1.Operazione = 4) OR (Banca1.Operazione = 9) "
		sql=sql & "GROUP BY Banca1.Data, Banca.Banca, Banca1.IDBanca "
			sql=sql & "HAVING " & xxbanca3 & ") AS PrimaNotaSubQ2 "
		sql=sql & "UNION "
		sql=sql & "SELECT Data AS DataPN, 60 AS OpePN, 'Pos' AS DescriPN, Dare AS ImpoPN, 0 AS Impo2PN, 'Des' AS Descri2PN, 'Des' AS Descri3PN "
		sql=sql & "FROM Banca1 "
			sql=sql & "WHERE ((Operazione = 7) " & xxbanca2 & ") "
		sql=sql & "UNION "
		sql=sql & "SELECT Data AS DataPN, 70 AS OpePN, 'Prelievo' AS DescriPN, Avere AS ImpoPN, 0 AS Impo2PN, 'Des' AS Descri2PN, 'Des' AS Descri3PN "
		sql=sql & "FROM Banca1 "
			sql=sql & "WHERE ((Operazione = 5) " & xxbanca2 & ") "
		sql=sql & "UNION "
		sql=sql & "SELECT Data AS DataPN, 80 AS OpePN, Descrizione AS DescriPN, Dare AS ImpoPN, Avere AS Impo2PN, 'Des' AS Descri2PN, 'Des' AS Descri3PN "
		sql=sql & "FROM Banca1 "
			sql=sql & "WHERE ((Operazione = 11) " & xxbanca2 & ") "
		
	sql=sql & ") AS PrimaNota "
	sql=sql & "WHERE (DataPN BETWEEN '" & DateForSQL(vdataini) & "' AND '" & DateForSQL(vdatafine) & "') "
	sql=sql & "ORDER BY DataPN "


xriv=0
filtxt=""



'response.write(sql)
%>
<div style="position:absolute; left:160px; width:805px">
<img src="images/tit-base.gif" alt="carrello" width="792" height="60" border="0">
<div style="position:absolute; left:20px; width:150px; top:20px;text-align:center;color:#ffffff;font-family: Arial;font-size: 15px;">PRIMA NOTA</div>
</div>
<div style="position:absolute; top:220px;left:0px; width:151px; height: 280px; border: 1px solid #666666;background-color: #cccccc;">
<div style="position:absolute; top:0px; left:0px; width: 150px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">Filtri ricerca</div>

<br>
<form method="POST" id="formFRRep" action="index.asp?page=console&consoleact=14" style="font-family: Arial; font-size: 10px">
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
			
	<input type="hidden" id="confform" name="confform" value="mod">

	<div class="tasto_base" style="top:220px; left:90px; width:60px;"><a href="#" onclick="formFRRep.submit();">filtra</a></div>
	<div class="tasto_base" id="opencorri" style="top:250px; left:90px; width:60px;"><a href="#" onclick="$('#divFRCorri').css('display','block'); $('#opencorri').css('display','none'); $('#closecorri').css('display','block'); $('#tastodisadel').css('display','block');">Corrispettivi</a></div>
	<div class="tasto_base" id="closecorri" style="top:250px; left:80px; width:70px; display:none;"><a href="#" onclick="formFRRep.submit();">Chiudi Corris.</a></div>
	</form>

</div>

<div style="position:absolute; top:60px;left:160px; width:805px;">
<div style="position:absolute; top:0px; left:0px; width: 805px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">Prima Nota</div>
<div id="grid_tabdaav" style="position:absolute; overflow: auto; top:20px; left:0px; width: 805px; height: 530px;border: 1px solid #666666;">
	<table border="1" width="785" id="tabdaav" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#000000; border-left-style:solid; border-bottom-style:solid; padding-left:1px; padding-right:1px">
		<tr class="grid_tr" >
		<td width="45" height="12" style="font-family: arial; font-size: 10px;text-align:center;">Data</td>
		<td width="450" height="12" style="font-family: arial; font-size: 10px;text-align:center;">Descrizione</td>
		<td width="60" height="12" style="font-family: arial; font-size: 10px;text-align:center;">Entrate Cassa</td>
		<td width="60" height="12" style="font-family: arial; font-size: 10px;text-align:center;">Uscite Cassa</td>
		<td width="60" height="12" style="font-family: arial; font-size: 10px;text-align:center;">Entrate Banca</td>
		<td width="60" height="12" style="font-family: arial; font-size: 10px;text-align:center;">Uscite Banca</td>
		<td  height="12" style="font-family: arial; font-size: 10px"></td>
   		</tr>
	</table>
	<table border="1" width="785" id="tabdaav" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#000000; border-left-style:solid; border-bottom-style:solid; padding-left:1px; padding-right:1px">

	<%
  	'response.write(sql)
  	rs.open sql,conn
  	rigg=0
	do while not rs.EOF
		DataPN=rs("DataPN")
		OpePN=clng("0" & rs("OpePN"))
		DescriPN=rs("DescriPN")
		ImpoPN=csng("0" & rs("ImpoPN"))
		Impo2PN=csng("0" & rs("Impo2PN"))
		Descri2PN=rs("Descri2PN")
		Descri3PN=rs("Descri3PN")
		if OpePN=10 then
			vDataPN=DataPN
			vDescriPN="Incasso corrispettivi € " & Formatnumber(ImpoPN,2)
			if Impo2PN>0 then
				vDescriPN=vDescriPN & " - € " & Formatnumber(Impo2PN,2)
			end if
			VEntCassa=ImpoPN-Impo2PN
			vUscCassa=0
			vEntBanca=0
			vUscBanca=0
		end if
		if OpePN=20 then
			vDataPN=DataPN
			vDescriPN= "Incasso Finanziamento " & DescriPN & " : " & Descri2PN 
			VEntCassa=ImpoPN
			vUscCassa=0
			vEntBanca=0
			vUscBanca=0
		end if	
		if OpePN=30 then
			vDataPN=DataPN
			vDescriPN= "Incasso Fat. " & DescriPN & " n°" & Descri2PN & " del " & Cdate(Descri3PN)
			VEntCassa=ImpoPN
			vUscCassa=0
			vEntBanca=0
			vUscBanca=0
		end if	
		if OpePN>39 and OpePN<50  then
			vDataPN=DataPN
			vDescriPN= "Pagata Fat. " & DescriPN 
			if OpePN-40=1 then
				vDescriPN=vDescriPN & " A/B n°" & Descri2PN
			else
				if OpePN-40=2 then
					vDescriPN=vDescriPN & " Ri.Ba."
				else
					vDescriPN=vDescriPN & " Bonifico"
				end if
			end if
			vDescriPN=vDescriPN & " " & Descri3PN
			VEntCassa=0
			vUscCassa=0
			vEntBanca=0
			vUscBanca=ImpoPN
		end if			

	
		if OpePN=50 then
			vDataPN=DataPN
			vDescriPN= "Versamento : " & DescriPN 
			VEntCassa=0
			vUscCassa=ImpoPN
			vEntBanca=ImpoPN
			vUscBanca=0
		end if		
		if OpePN=60 then
			vDataPN=DataPN
			vDescriPN= "Pos"
			VEntCassa=0
			vUscCassa=ImpoPN
			vEntBanca=ImpoPN
			vUscBanca=0
		end if		
		if OpePN=70 then
			vDataPN=DataPN
			vDescriPN= "Prelievo"
			VEntCassa=ImpoPN
			vUscCassa=0
			vEntBanca=0
			vUscBanca=ImpoPN
		end if	
		if OpePN=80 then
			vDataPN=DataPN
			vDescriPN= DescriPN 
			VEntCassa=0
			vUscCassa=0
			vEntBanca=ImpoPN
			vUscBanca=Impo2PN
		end if					

   		%>
		<tr class="rig_mini" <%	response.write("id=""ma" & rigg & """ ")%> >
  			<a  href="#">
  			<td width="45" height="12" style="font-family: arial; font-size: 10px;text-align:left;"><% response.write(vDataPN)%></td>
  			<td width="450" height="12" style="font-family: arial; font-size: 10px;text-align:left;"><% response.write(vDescriPN)%></td>
  			<td width="60" height="12" style="font-family: arial; font-size: 10px;text-align:right;"><% response.write(Formatnumber(VEntCassa,2))%></td>
  			<td width="60" height="12" style="font-family: arial; font-size: 10px;text-align:right;"><% response.write(Formatnumber(vUscCassa,2))%></td>
  			<td width="60" height="12" style="font-family: arial; font-size: 10px;text-align:right;"><% response.write(Formatnumber(vEntBanca,2))%></td>
  			<td width="60" height="12" style="font-family: arial; font-size: 10px;text-align:right;"><% response.write(Formatnumber(vUscBanca,2))%></td>
  			<td  height="12" style="font-family: arial; font-size: 10px"></td>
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
<div id="tastodisadel" style="display:none; position:absolute; filter: alpha(opacity=50); -moz-opacity: 1.0; opacity: 1.0; background-color: #EEEEEE; top:0px; left0px; width: 805px; height: 560px"></div>
<div id="divFRCorri" style="position:absolute; display:none; top:20px; left:0px; width: 400px; height: 600px;border: 1px solid #666666;" >
 <iframe name="FRCorri" width="100%" height="100%" src="INconsolerepprinotFR1.asp?vis=0&ope=<% response.write(opesel) %>&IDDaAv=<% response.write(IDsel) %>&IDc=<% response.write(IDc) %>" marginwidth="1" marginheight="1" align="top" border="0" frameborder="0" scrolling="no"></iframe>
</div>

</div>