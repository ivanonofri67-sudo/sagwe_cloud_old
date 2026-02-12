<script language=javascript>
maxdd=31
</script>
<%

sql="SELECT ricarico, ivabase FROM Proggressivi WHERE (IDAz="  & IDAz & ")"
rs.open sql,conn
if rs.EOF then
	vricarico=0
	vivabase=0
else
	vricarico=csng(rs("ricarico"))
	vivabase=csng(rs("ivabase"))
end if
rs.close	

vdatainiyy=request.form("vdatainiyy")
if vdatainiyy="" then
	xvdatainiyy=year(date())
	xvdatainimm=month(date())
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
		filtxt=filtxt & " ORDER BY Scheda.Data "
	case 2
		filtxt=filtxt & " ORDER BY Scheda.Data DESC "
	case 3
		filtxt=filtxt & " ORDER BY Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.Rivendi "
	case 4
		filtxt=filtxt & " ORDER BY Anagrafico.Cognome DESC, Anagrafico.Nome DESC, Anagrafico.Rivendi DESC "
	case 5
		filtxt=filtxt & " ORDER BY Scheda.Dare "
	case 6
		filtxt=filtxt & " ORDER BY Scheda.Dare DESC "
end select

xriv=0


sql = "SELECT Scheda.Numero, Scheda.Data,  Anagrafico.Cognome, Anagrafico.nome, Anagrafico.Rivendi, Scheda.Dare, Scheda.impnoiv, Sum(Merce.Importo) AS Costo FROM ((Scheda INNER JOIN Anagrafico ON Scheda.IDCliente = Anagrafico.IDClienti) LEFT JOIN Merce ON Scheda.IdRiga = Merce.IDOrdine) WHERE (((Anagrafico.Riv)=" & xriv & ") AND (Anagrafico.IDAz = " & IDAz & ")) GROUP BY Scheda.Numero, Scheda.Data,  Anagrafico.Cognome, Anagrafico.nome, Anagrafico.Rivendi, Scheda.Dare, Scheda.impnoiv, Scheda.Operazione, Scheda.Genere HAVING (((Scheda.Data) Between '" & DateForSQL(vdataini) & "' And '" & DateForSQL(vdatafine) & "') AND ((Scheda.Operazione)=1) ) " & filtxt
'response.write(sql)
%>
<div style="position:absolute; left:160px; width:805px">
<img src="images/tit-base.gif" alt="carrello" width="792" height="60" border="0">
<div style="position:absolute; left:20px; width:150px; top:20px;text-align:center;color:#ffffff;font-family: Arial;font-size: 15px;">RIEP.VENDITE</div>
</div>

<div style="position:absolute; top:220px;left:0px; width:151px; height: 280px; border: 1px solid #666666;background-color: #cccccc;">
<div style="position:absolute; top:0px; left:0px; width: 150px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">Filtri ricerca</div>

<br>
<form method="POST" id="formFRRep" action="index.asp?page=console&consoleact=10" style="font-family: Arial; font-size: 10px">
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
<div style="position:absolute; top:0px; left:0px; width: 805px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">Ordini vendite</div>
<div id="grid_tabdaav" style="position:absolute; overflow: auto; top:20px; left:0px; width: 805px; height: 450px;border: 1px solid #666666;">
	<table border="1" width="785" id="tabdaav" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#000000; border-left-style:solid; border-bottom-style:solid; padding-left:1px; padding-right:1px">
	<tr class="grid_tr" >
		<td width="55" height="12" style="font-family: arial; font-size: 10px;text-align:center;">Data</td>
		<td width="55" height="12" style="font-family: arial; font-size: 10px;text-align:center;">Numero</td>
		<td width="225" height="12" style="font-family: arial; font-size: 10px;text-align:center;">Cliente</td>
		<td width="55" height="12" style="font-family: arial; font-size: 10px;text-align:center;">Importo</td>
		<td width="55" height="12" style="font-family: arial; font-size: 10px;text-align:center;">Imponibile</td>
		<td width="55" height="12" style="font-family: arial; font-size: 10px;text-align:center;">Costo Ivato</td>
		<td width="55" height="12" style="font-family: arial; font-size: 10px;text-align:center;">Costo senza iva</td>
		<td width="45" height="12" style="font-family: arial; font-size: 10px;text-align:center;">Ricarico Acquisto</td>
		<td width="45" height="12" style="font-family: arial; font-size: 10px;text-align:center;">Ricarico Vendita</td>
		<td height="12" style="font-family: arial; font-size: 10px;text-align:center;">stato su ricarico base : <% response.write(vricarico) %>%</td>
   	</tr>
	</table>
	<table border="1" width="785" id="tabdaav" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#000000; border-left-style:solid; border-bottom-style:solid; padding-left:1px; padding-right:1px">

	<%
  	'response.write(sql)
  	rs.open sql,conn
  	rigg=0
	vTot1=0
	vTot2=0
	vTot3=0
	vTot5=0
	vTot6=0
	do while not rs.EOF
		if isnull(rs("costo")) then
			txcosto=0
			txCostIva=0
		else
			txcosto=csng(rs("costo"))
			txCostIva=txcosto*((vivabase/100)+1)
		end if
		if isnull(rs("dare")) then
			txdare=0
		else
			txdare=csng(rs("dare"))
		end if
		if isnull(rs("impnoiv")) then
			tximpnoiv=0
		else
			tximpnoiv=csng(rs("impnoiv"))
		end if
    	if txcosto=0 or txdare=0 then
    		RicAcq=0
    		RicVen=0
    	else
    		RicAcq=((tximpnoiv/txcosto)-1)*100
    		RicVen=((tximpnoiv-txcosto)/(tximpnoiv))*100
    	end if
		if txcosto=0 then
			xvRicAcq=100
		else		
			xvRicAcq=RicAcq-vricarico
			if xvRicAcq>100 then
				xvRicAcq=100
			end if
			if xvRicAcq<-95 then
				xvRicAcq=-95
			end if
		end if
		vbarricimp=int(xvRicAcq/2)+50

   		%>
		<tr class="rig_mini" <%	response.write("id=""ma" & rigg & """ ")%> onclick="FRopera.location.href='InmagaFRopera.asp?&IDmaga=0';" >
  			<a  href="#">
  			<td width="55" height="12" style="font-family: arial; font-size: 10px;text-align:left;"><% response.write(rs("Data")) %></td>
  			<td width="55" height="12" style="font-family: arial; font-size: 10px;text-align:left;"><% response.write(rs("Numero")) %></td>
  			<td width="220" height="12" style="font-family: arial; font-size: 10px;text-align:left;"><% response.write(rs("Cognome") & " " & rs("Nome") & rs("Rivendi")) %></td>
  			<td width="55" height="12" style="font-family: arial; font-size: 10px;text-align:right;"><% response.write(formatnumber(txdare,2)) %></td>
  			<td width="55" height="12" style="font-family: arial; font-size: 10px;text-align:right;"><% response.write(formatnumber(tximpnoiv,2)) %></td>
  			<td width="55" height="12" style="font-family: arial; font-size: 10px;text-align:right;"><% response.write(formatnumber(txCostIva,2)) %></td>
  			<td width="55" height="12" style="font-family: arial; font-size: 10px;text-align:right;"><% response.write(formatnumber(txcosto,2)) %></td>
  			<td width="45" height="12" style="font-family: arial; font-size: 10px;text-align:right;"><% response.write(formatnumber(RicAcq,2)) %>%</td>
  			<td width="45" height="12" style="font-family: arial; font-size: 10px;text-align:right;"><% response.write(formatnumber(RicVen,2)) %>%</td>
  			<td  height="12" style="font-family: arial; font-size: 10px;text-align:left;"><div style="position:relative;top:0px; left:0px; width: <% response.write(vbarricimp) %>px; height: 9px; background: url(images/graf1.jpg) no-repeat;"></div></td>
			</a>
      	</tr>
      	<%
      	rigg=rigg+1
   		vTot1=vTot1 + txdare
   		vTot2=vTot2 + tximpnoiv
   		vTot3=vTot3 + txcosto
   		vTot4=vTot4 + txCostIva
      	rs.movenext
	loop
	rs.close
    if vTot3<>0 then
	    vTot5 =((vTot2/vTot3)-1)*100
	end if   
    if vTot2<>0 then
	    vTot6= ((vTot2-vTot3)/(vTot2))*100
	end if   	 
	%>


	</table>
</div>

<div style="position:absolute; top:480px; left:0px; width: 805px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">Totali e statistiche</div>
<div id="grid_tabdaav" style="position:absolute; top:500px; left:0px; width: 805px; height: 60px;border: 1px solid #666666; background-color: #cccccc;">
<div style="position:absolute; top:5px; left:10px; width: 180px; height: 15px; border: 1px solid #666666;color:#000000;">Totale Ordini c/iva : 
	<div style="position:absolute; top:0px; left:120px; width: 55px;text-align:right;"><% response.write(Formatnumber(vTot1,2)) %></div></div>
<div style="position:absolute; top:20px; left:10px; width: 180px; height: 15px; border: 1px solid #666666;color:#000000;">Totale Costo c/iva : 
	<div style="position:absolute; top:0px; left:120px; width: 55px;text-align:right;"><% response.write(Formatnumber(vTot4,2)) %></div></div>
<div style="position:absolute; top:35px; left:10px; width: 180px; height: 15px; border: 1px solid #666666;color:#000000;">Totale c/iva : 
	<div style="position:absolute; top:0px; left:120px; width: 55px;text-align:right;"><% response.write(Formatnumber(vTot1-vTot4,2)) %></div></div>

<div style="position:absolute; top:5px; left:210px; width: 180px; height: 15px; border: 1px solid #666666;color:#000000;">Totale Ordini no iva : 
	<div style="position:absolute; top:0px; left:120px; width: 55px;text-align:right;"><% response.write(Formatnumber(vTot2,2)) %></div></div>
<div style="position:absolute; top:20px; left:210px; width: 180px; height: 15px; border: 1px solid #666666;color:#000000;">Totale Costo no iva : 
	<div style="position:absolute; top:0px; left:120px; width: 55px;text-align:right;"><% response.write(Formatnumber(vTot3,2)) %></div></div>
<div style="position:absolute; top:35px; left:210px; width: 180px; height: 15px; border: 1px solid #666666;color:#000000;">Totale no iva : 
	<div style="position:absolute; top:0px; left:120px; width: 55px;text-align:right;"><% response.write(Formatnumber(vTot2-vTot3,2)) %></div></div>
<div style="position:absolute; top:5px; left:410px; width: 180px; height: 15px; border: 1px solid #666666;color:#000000;">Ric.da Acquisto : 
	<div style="position:absolute; top:0px; left:120px; width: 55px;text-align:right;"><% response.write(Formatnumber(vTot5,2)) %>%</div></div>
<div style="position:absolute; top:20px; left:410px; width: 180px; height: 15px; border: 1px solid #666666;color:#000000;">Ric.da Venduto : 
	<div style="position:absolute; top:0px; left:120px; width: 55px;text-align:right;"><% response.write(Formatnumber(vTot6,2)) %>%</div></div>

</div>
</div>