<%

vmagamodo=1
if request.form("vmagamodo")="2" then
	vmagamodo=2
end if
vposizione=0
if request.form("vposizione")="1" then
	vposizione=1
end if
filtxt=""
velemento=request.form("velemento")
if velemento="" or velemento="<filtro descrizione ...>" then
	xvelemento="<filtro descrizione ...>"
else
	xvelemento=velemento
	filtxt=filtxt & " AND (Merce.elemento Like '%" & velemento & "%') "
	colelemento="background-color: #99ff33;"
end if
vmarca=request.form("vmarca")
if vmarca="" or vmarca="<filtro marca ...>" then
	xvmarca="<filtro marca ...>"
else
	xvmarca=vmarca
	filtxt=filtxt & " AND (Marca.marca Like '%" & vmarca & "%') "
	colmarca="background-color: #99ff33;"
end if
vtipo=request.form("vtipo")
if vtipo="" or vtipo="<filtro genere ...>" then
	xvtipo="<filtro genere ...>"
else
	xvtipo=vtipo
	filtxt=filtxt & " AND (Merce.tipo Like '%" & vtipo & "%') "	
	coltipo="background-color: #99ff33;"
end if
vnocod=request.form("vnocod")
if vnocod="1" then
	vnocod=1
	filtxt=filtxt & " AND (Elementi.nocod =1 ) "	
end if
if vnocod="0" then
	vnocod=0
	filtxt=filtxt & " AND (Elementi.nocod =0 ) "	
end if
if vnocod="2" or vnocod="" then
	vnocod=2
end if

if vmagamodo=1 then
	sql="SELECT  COUNT(Merce.Codice) AS qta, Marca.Marca, Merce.ELEMENTO, Merce.TIPO, SUM(Merce.Importo) AS totale FROM  Marca RIGHT OUTER JOIN Elementi ON Marca.IDMarca = Elementi.IDMarca RIGHT OUTER JOIN Merce ON Elementi.IDELEMENTO = Merce.IDElemento WHERE (Merce.IDAz = " & IDAz & ") AND (Merce.Posizione = " & vposizione & ")" & filtxt & " GROUP BY Marca.Marca, Merce.ELEMENTO, Merce.TIPO"
	sql="SELECT COUNT(Merce.Codice) AS qta, Marca.Marca, Merce.ELEMENTO, Merce.TIPO, SUM(Merce.Importo) AS totale, Listini.PREZZO FROM  Marca RIGHT OUTER JOIN Elementi ON Marca.IDMarca = Elementi.IDMarca RIGHT OUTER JOIN Merce ON Elementi.IDELEMENTO = Merce.IDElemento RIGHT OUTER JOIN Listini ON Elementi.IDELEMENTO = Listini.IDElemento WHERE (Merce.IDAz = " & IDAz & ") AND (Merce.Posizione = " & vposizione & ")" & filtxt & " GROUP BY Marca.Marca, Merce.ELEMENTO, Merce.TIPO, Listini.PREZZO"
else
	sql = "SELECT Merce.IDmagazzino, Merce.Codice, Marca.Marca, Merce.ELEMENTO, Merce.TIPO, Merce.Importo, Fatture.IDMastro, Fatture.Data, Fatture.NumeroFat, Ditte.Ditta, Merce.Posizione, Scheda.Numero, Scheda.Data AS dataordi, Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.IDClienti, Merce.IDAz FROM Marca RIGHT OUTER JOIN Elementi ON Marca.IDMarca = Elementi.IDMarca RIGHT OUTER JOIN Fatture INNER JOIN Ditte ON Fatture.IDDitta = Ditte.IDDitta RIGHT OUTER JOIN Anagrafico RIGHT OUTER JOIN Scheda RIGHT OUTER JOIN Merce ON Scheda.IdRiga = Merce.IDOrdine ON Anagrafico.IDClienti = Scheda.IDCliente ON Fatture.IDMastro = Merce.IDFat ON Elementi.IDELEMENTO = Merce.IDElemento WHERE (Merce.IDAz = " & IDAz & ") AND (Merce.Posizione = " & vposizione & ")" & filtxt 
end if

'response.write(sql)
%>
<div style="position:absolute; left:160px; width:805px">
<img src="images/tit-base.gif" alt="carrello" width="792" height="60" border="0">
<div style="position:absolute; left:20px; width:150px; top:20px;text-align:center;color:#ffffff;font-family: Arial;font-size: 15px;">MAGAZZINO</div>
</div>


<div style="position:absolute; top:220px;left:0px; width:151px; height: 280px; border: 1px solid #666666;background-color: #cccccc;">
<div style="position:absolute; top:0px; left:0px; width: 150px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">Filtri ricerca</div>
<form method="POST" id="formFRfat" action="index.asp?page=console&consoleact=7" style="font-family: Arial; font-size: 10px">
		<div style="position:absolute; top:20px; left:0px; width: 150px; height: 45px; border: 1px solid #666666;">Modo lista magazzino
			<div style="position:absolute; top:10px; left:0px;"><input type="radio" id="vmagamodo1" name="vmagamodo" <% if vmagamodo=1 then response.write("checked") end if %> value="1" style="font-weight: 700; cursor : pointer;">Riepilogo</div>
			<div style="position:absolute; top:23px; left:0px;"><input type="radio" id="vmagamodo2" name="vmagamodo" <% if vmagamodo=2 then response.write("checked") end if %> value="2" style="font-weight: 700; cursor : pointer;">Dettaglio</div>
		</div>
		<div style="position:absolute; top:70px; left:0px; width: 150px; height: 115px; border: 1px solid #666666;">Filtri su campi
			<div style="position:absolute; top:12px; left:5px;"><input type="text" id="velemento" name="velemento" size="28" style="padding:0; font-size: 10px; font-family: Arial; height:14;  <% response.write(colelemento) %>" value="<% response.write(xvelemento) %>" onfocus="if ($('#velemento').val()=='<filtro descrizione ...>') {$('#velemento').val('');};" onblur="if ($('#velemento').val()=='') {$('#velemento').val('<filtro descrizione ...>');};" ></div>
			<div style="position:absolute; top:27px; left:5px;"><input type="text" id="vmarca" name="vmarca" size="28" style="padding:0; font-size: 10px; font-family: Arial; height:14; <% response.write(colmarca) %>" value="<% response.write(xvmarca) %>" onfocus="if ($('#vmarca').val()=='<filtro marca ...>') {$('#vmarca').val('');};" onblur="if ($('#vmarca').val()=='') {$('#vmarca').val('<filtro marca ...>');};" ></div>
			<div style="position:absolute; top:42px; left:5px;"><input type="text" id="vtipo" name="vtipo" size="28" style="padding:0; font-size: 10px; font-family: Arial; height:14;  <% response.write(coltipo) %>" value="<% response.write(xvtipo) %>" onfocus="if ($('#vtipo').val()=='<filtro genere ...>') {$('#vtipo').val('');};" onblur="if ($('#vtipo').val()=='') {$('#vtipo').val('<filtro genere ...>');};" ></div>
			<div style="position:absolute; top:57px; left:0px;"><input type="radio" id="vnocod1" name="vnocod" <% if vnocod=2 then response.write("checked") end if %> value="2" style="font-weight: 700; cursor : pointer;">con e senza codice</div>
			<div style="position:absolute; top:72px; left:0px;"><input type="radio" id="vnocod2" name="vnocod" <% if vnocod=0 then response.write("checked") end if %> value="0" style="font-weight: 700; cursor : pointer;">con codice</div>
			<div style="position:absolute; top:87px; left:0px;"><input type="radio" id="vnocod2" name="vnocod" <% if vnocod=1 then response.write("checked") end if %> value="1" style="font-weight: 700; cursor : pointer;">senza codice</div>
		</div>
		<div style="position:absolute; top:190px; left:0px; width: 150px; height: 45px; border: 1px solid #666666;">Posizione articolo
			<div style="position:absolute; top:10px; left:0px;"><input type="radio" id="vposizione1" name="vposizione" <% if vposizione=0 then response.write("checked") end if %> value="0" style="font-weight: 700; cursor : pointer;">In Magazzino</div>
			<div style="position:absolute; top:23px; left:0px;"><input type="radio" id="vposizione2" name="vposizione" <% if vposizione=1 then response.write("checked") end if %> value="1" style="font-weight: 700; cursor : pointer;">Venduto</div>
		</div>
	<input type="hidden" id="confform" name="confform" value="mod">

	<div class="tasto_base" style="top:250px; left:90px; width:60px;"><a href="#" onclick="formFRfat.submit();">filtra</a></div>
	</form>
</div>

<div style="position:absolute; top:60px;left:160px; width:805px;">
<div style="position:absolute; top:0px; left:0px; width: 805px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">Articoli magazzino</div>
<div id="grid_tabdaav" style="position:absolute; overflow: auto; top:20px; left:0px; width: 805px; height: 250px;border: 1px solid #666666;">

	<%
	if vmagamodo=1 then
		%>
		<table border="1" width="785" id="tabdaav" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#000000; border-left-style:solid; border-bottom-style:solid; padding-left:1px; padding-right:1px">

			<tr class="grid_tr2" >
	    		<td width="35" style="font-family: arial; font-size: 10px">Q.tà</td>
	    		<td width="80" style="font-family: arial; font-size: 10px">Marca</td>
	    		<td width="550" style="font-family: arial; font-size: 10px">Descrizione</td>
	    		<td width="80" style="font-family: arial; font-size: 10px">Genere</td>
	    		<td width="40" style="font-family: arial; font-size: 10px">imponibile</td>
	    		<td  style="font-family: arial; font-size: 10px">.</td>
	      	</tr>
		</table>
		<table border="1" width="785" id="tabdaav" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#FFFFFF; border-left-style:solid; border-bottom-style:solid; padding-left:1px; padding-right:1px">

		<%
	  	'response.write(sql)
	  	rs.open sql,conn
	  	rigg=0
		totimporto=0
		qtaarticoli=0
	
		do while not rs.EOF
	   		%>
			<tr class="rig_mini" <%	response.write("id=""ma" & rigg & """ ")%> onclick="FRopera.location.href='InconsolemagaFRopera.asp?&IDmaga=0';" >
	  			<a  href="#">
	    		<td width="35" style="font-family: arial; font-size: 10px"><% response.write(rs("qta")) %></td>
	    		<td width="80" style="font-family: arial; font-size: 10px"><% response.write(left(rs("Marca"),10)) %></td>
	    		<td width="510" style="font-family: arial; font-size: 10px"><% response.write(left(rs("ELEMENTO"),40)) %></td>
	    		<td width="80" style="font-family: arial; font-size: 10px"><% response.write(left(rs("TIPO"),10)) %></td>
	    		<td width="40" style="font-family: arial; font-size: 10px"><% response.write(Formatnumber(rs("PREZZO")*1.21,2)) %></td>
	    		<td  style="font-family: arial; font-size: 10px"><% response.write(" " ) %></td>
	    		
				</a>
	      	</tr>
	      	<%
	      	rigg=rigg+1
	      	totimporto=totimporto + rs("totale")
	      	qtaarticoli=qtaarticoli + rs("qta")
	      	'response.write("qtaarticoli="& qtaarticoli)
	      	rs.movenext
		loop
		rs.close
	else
		%>
		<table border="1" width="785" id="tabdaav" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#000000; border-left-style:solid; border-bottom-style:solid; padding-left:1px; padding-right:1px">

			<tr class="rig_tr2">
	    		<td width="35" style="font-family: arial; font-size: 10px">Codice</td>
	    		<td width="80" style="font-family: arial; font-size: 10px">Marca</td>
	    		<td nowrap width="350" style="font-family: arial; font-size: 10px">Descrizione</td>
	    		<td width="80" style="font-family: arial; font-size: 10px">Genere</td>
	    		<td width="40" style="font-family: arial; font-size: 10px">Imponibile</td>
	    		<td nowrap width="150" style="font-family: arial; font-size: 10px">Provenienza</td>
	    		<td  style="font-family: arial; font-size: 10px">Posizione</td>
	      	</tr>
    	</table>
		<table border="1" width="785" id="tabdaav" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#FFFFFF; border-left-style:solid; border-bottom-style:solid; padding-left:1px; padding-right:1px">

		<%
	  	'response.write(sql)
	  	rs.open sql,conn
	  	rigg=0
		totimporto=0
		qtaarticoli=0
		do while not rs.EOF
			vposizione="In magazzino"
			if cint("0" & rs("Posizione"))=1 then
				vposizione="ord." & rs("Numero") & " del " & rs("dataordi") & " (" & left(rs("cognome") & " " & rs("nome"), 30) & ")"
			end if
		
	   		%>
			<tr class="rig_mini<%
			if retforniIDsel=clng("0" & rs("IDmagazzino")) then
				response.write(" rig_minisel")
			end if
				
	  		%>" id="d<%response.write(rigg)%>" onclick="FRopera.location.href='InconsolemagaFRopera.asp?&IDmaga=<% response.write(rs("IDmagazzino")) %>';" >
	  			<a  href="#">
	    		<td width="35" style="font-family: arial; font-size: 10px"><% response.write(rs("Codice")) %></td>
	    		<td width="80" style="font-family: arial; font-size: 10px"><% response.write(left(rs("Marca"),10)) %></td>
	    		<td width="350" style="font-family: arial; font-size: 10px"><% response.write(left(rs("ELEMENTO"),40)) %></td>
	    		<td width="80" style="font-family: arial; font-size: 10px"><% response.write(left(rs("TIPO"),10)) %></td>
	    		<td width="40" style="font-family: arial; font-size: 10px"><% response.write(Formatnumber(rs("Importo"),2)) %></td>
	    		<td nowrap width="150" style="font-family: arial; font-size: 10px"><% response.write(left(rs("Ditta"),15) & " - Fat." & rs("NumeroFat") & " del " & rs("Data") ) %></td>
	    		<td  style="font-family: arial; font-size: 10px"><% response.write(vposizione) %></td>
	    		
				</a>
	      	</tr>
	      	<%
	      	rigg=rigg+1
	      	totimporto=totimporto + rs("Importo")
	      	qtaarticoli=qtaarticoli + 1
	      	rs.movenext
		loop
		rs.close
	end if
	%>
	</table>
</div>
<div style="position:absolute; top:270px; left:0px; width: 805px; height: 200px;">
<iframe name="FRopera" src="InconsolemagaFRopera.asp?IDMaga=0" marginwidth="1" marginheight="1"  border="0" frameborder="0" width="100%" height="100%" scrolling="no"></iframe>
</div>

</div>

