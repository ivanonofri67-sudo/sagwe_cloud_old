<!doctype html>
<html>
<head>
	<link rel="stylesheet" type="text/css" href="css/style2012.css">

<script src="http://code.jquery.com/jquery-latest.js"></script>
 
</head>

<body>

<%

IDAz=session("IDAz")
conn=session("conn")
Set rs = Server.CreateObject("ADODB.Recordset")
Set rs2 = Server.CreateObject("ADODB.Recordset")

IDc=clng("0" & request.querystring("IDc"))
IDOrd=clng("0" & request.querystring("IDOrd"))
FRtipo=cint("0" & request.querystring("FRtipo"))
addlis=cint("0" & request.querystring("addlis"))

vmodconf=request.form("vmodconf")
verrtxt=""
if vmodconf="cerca" then
	vcodins=request.form("vcodins")
	sql="SELECT Merce.IDmagazzino, Merce.ELEMENTO, Marca.Marca, Merce.TIPO, Elementi.NoCod FROM Marca INNER JOIN Elementi ON Marca.IDMarca = Elementi.IDMarca RIGHT OUTER JOIN Merce ON Elementi.IDELEMENTO = Merce.IDElemento WHERE (Merce.Codice = " & vcodins & ") AND ((Merce.IDOrdine = 0) or (Merce.IDOrdine IS NULL)) AND (Merce.IDAz = " & IDAz & ") GROUP BY Merce.IDmagazzino, Merce.ELEMENTO, Marca.Marca, Merce.TIPO, Elementi.NoCod "
'response.write(sql)
	rs.open sql,conn
	if not rs.EOF then
		vIDmagazzino=clng("0" & rs("IDmagazzino"))
		velemento=trim(rs("ELEMENTO"))
		vtipo=trim(rs("TIPO"))
		vmarca=trim(rs("Marca"))
		if rs("NoCod")=true then
			vNoCod=true
		else
			vNoCod=false
		end if
	else
		vmodconf=""
		verrtxt="codice :" & vcodins & " "
		vcodins=""
	end if
end if
if vmodconf="add" then
	vidmagazzino=request.form("vidmagazzino")
	sql = "UPDATE Merce SET Merce.IDOrdine = " & IDOrd & ",Merce.IDCliente = " & IDc & ", Merce.posizione = 1 WHERE (((Merce.IDmagazzino)=" & vidmagazzino & "));"
	rs.open sql,conn
	vmodconf=""
	%>
	<script language=javascript>top.FRarti.location='INconsoleVendiFRarti.asp?IDc=<% response.write(IDc) %>&IDOrd=<% response.write(IDOrd) %>';</script>
	<%

end if
if vmodconf="addlis2" then
	vtipo=request.form("vtipo")
	velemento=request.form("velemento")
	vmarca=request.form("vmarca")
	if vtipo="" then
		xvtipo="((Merce.TIPO = '') OR (Merce.TIPO IS NULL))"
	else
		xvtipo="(Merce.TIPO = '" & vtipo & "')"
	end if
	if vmarca="" then
		xvmarca="((Marca.Marca = '') OR (Marca.Marca IS NULL))"
	else
		xvmarca="(Marca.Marca = '" & vmarca & "')"
	end if
	vqta=cint("0" & request.form("vqta"))
	t=1
	xxpas=true
	verrtxt=""
	do while (t < vqta+1) and xxpas
			sql="SELECT Merce.IDmagazzino FROM Marca RIGHT OUTER JOIN Elementi ON Marca.IDMarca = Elementi.IDMarca RIGHT OUTER JOIN Merce ON Elementi.IDELEMENTO = Merce.IDElemento WHERE ((Merce.IDOrdine = 0) OR (Merce.IDOrdine IS NULL)) AND (Elementi.NoCod = 1) AND (Merce.ELEMENTO = '" & velemento & "') AND " & xvtipo & " AND " & xvmarca & " AND (Merce.IDAz = " & IDAz & ")"
		'response.write(sql)	
		rs.open sql,conn
		if not rs.EOF then
			vidmagazzino=rs("IDmagazzino")
			rs.close
			sql = "UPDATE Merce SET Merce.IDOrdine = " & IDOrd & ",Merce.IDCliente = " & IDc & ", Merce.posizione = 1 WHERE (((Merce.IDmagazzino)=" & vidmagazzino & "));"
			rs.open sql,conn
		else
			xxpas=false
			rs.close
			verrtxt="Errore : aggiunto " & t+1 & " articoli su " & vqta
		end if
		t=t+1
	loop
	vmodconf=""
	
	%>
	<script language=javascript>top.FRarti.location='INconsoleVendiFRarti.asp?IDc=<% response.write(IDc) %>&IDOrd=<% response.write(IDOrd) %>';</script>
	<%

end if
if addlis=1 then
	IDSel=clng("0" & request.querystring("IDSel"))
	sql = "UPDATE Merce SET Merce.IDOrdine = " & IDOrd & ",Merce.IDCliente = " & IDc & ", Merce.posizione = 1 WHERE (((Merce.IDmagazzino)=" & IDSel & "));"
	rs.open sql,conn
	vmodconf=""
	IDSel=0
	addlis=0
	%>
	<script language=javascript>top.FRarti.location='INconsoleVendiFRarti.asp?IDc=<% response.write(IDc) %>&IDOrd=<% response.write(IDOrd) %>';</script>
	<%
end if




if FRtipo=1 then
%>
<div style="position:absolute; top:0px; left:0px; width: 315px; height: 45px; background: #cccccc; border : 1px solid #000000; padding: 0px 5px 0px; color:#008000; font-size: 12px;">

<font color="#000000" size="1">
	<form method="POST" id="formfrarti" action="InconsolevendiFRoperaFRarti.asp?IDc=<% response.write(IDc) %>&IDord=<% response.write(IDord) %>&FRtipo=1">
		<div style="position:absolute; top:5px; left:5px; width: 100px; font-size: 10px;">codice</div>
		<div style="position:absolute; top:5px; left:45px;"><input type="text" class="numeric" id="vcodins" name="vcodins" size="8" style="padding:0; font-size: 10px; font-family: Arial; height:14;" value="<% response.write(vcodins) %>"  onkeyup="if($(this).val()>0){$('#tastconfcod').css('display','none'); if(event.keyCode==13) {$('#formfrarti').submit();}} else {$('#tastconfcod').css('display','block');};"></div>
		<%if verrtxt="" then%>
		<div style="position:absolute; top:25px; left:5px; width: 300px;"><font size="1" color="#009900"><% response.write(vmarca & " - " & velemento) %></font></div>
		<%else%>
		<div style="position:absolute; top:25px; left:5px; width: 200px;"><font size="2" color="#CD0A0A"><% response.write(verrtxt) %> non trovato</font></div>
		<%end if%>
		<input type="hidden" id="vidmagazzino" name="vidmagazzino" size="15" value="<%response.write(vIDmagazzino)%>">
		<input type="hidden" id="vmodconf" name="vmodconf" size="15" value="<%if vmodconf="cerca" then response.write("add") else response.write("cerca") end if%>">

		<div style="position:absolute; top:0px; left:105px; width: 50px; font-size: 10px;">
		<%if vmodconf<>"cerca" then%>
		<input type="submit" style="cursor: pointer; font-size: 10px; font-family: Arial; width: 50px; height: 17px;" value="cerca">
		<script language=javascript> $('#vcodins').focus();</script>
		<%else%>
		<input type="submit" style="cursor: pointer; font-size: 10px; font-family: Arial; width: 150px; height: 17px" onload="focus();" value="Aggiungi a ordine">
		<%end if%>
		</div>
		<div id="tastconfcod" style="position:absolute; filter: alpha(opacity=50); -moz-opacity: 0.5; opacity: 0.5; background-color: #EEEEEE; top:0px; left:105px; width: 50px; height: 17px;"></div>
		<script language=javascript> if($('#vcodins').val()>0){$('#tastconfcod').css('display','none');}</script>
		

	</form>
</font>
</div>
<%
else
	if addlis=0 then
		velemento=trim(request.form("velemento"))
		vidmagazzino=request.form("vidmagazzino")
		if request.form("vnocod")="ok" then
			vnocod=1
		else
			vnocod=0
		end if
		'if velemento="" then
		'	xvelemento="<Cerca elemento ...>"
		'else
			xvelemento=velemento
		'end if
		%>
		<div style="position:absolute; top:0px; left:0px; width: 315px; height: 30px; background: #cccccc; border : 1px solid #000000; padding: 0px 5px 0px; color:#008000; font-size: 12px;">

		<font color="#00000" size="1">
			<form method="POST" action="InconsolevendiFRoperaFRarti.asp?IDc=<% response.write(IDc) %>&IDord=<% response.write(IDord) %>&FRtipo=2">
				<div style="position:absolute; top:1px; left:5px; width: 100px; font-size: 10px;">Cerca elemento</div>
				<div style="position:absolute; top:13px; left:5px;"><input type="text" id="velemento" name="velemento" size="35" style="padding:0; font-size: 10px; font-family: Arial; height:14; " value="<% response.write(xvelemento) %>"  ></div>
				<div style="position:absolute; top:15px; left:180px; width: 100px; font-size: 10px;">Senza codifica</div>
				<div style="position:absolute; top:12px; left:260px;"><input type="checkbox" id="vnocod" name="vnocod" <% if vnocod=1 then response.write("checked ") end if %>value="ok" style="font-weight: 700"></div>
				<input type="hidden" id="vidmagazzino" name="vidmagazzino" size="15" value="<%response.write(vIDmagazzino)%>">
				<input type="hidden" id="vmodconf" name="vmodconf" size="15" value="cerca2">
				<div style="position:absolute; top:11px; left:285px; width: 50px; font-size: 10px;">
				<input type="submit" style="cursor: pointer; font-size: 10px; font-family: Arial; width: 50; height: 15" value="cerca">
				</div>
			</form>
			<%if verrtxt<>"" then%>
				<div style="position:absolute; top:5px; left:295px; width: 100px;"><font size="1" color="#CD0A0A"><% response.write(verrtxt) %></font></div>
			<%end if%>

		</font>
		</div>
		<%
		if vmodconf="cerca2" then
		%>
		<div style="position:absolute; overflow: auto; top:35px; left:5px; width: 435px; height: 180px; font-size: 10px;">
			<table border="1" width="420" id="tabdaav" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#000000; border-left-style:solid; border-bottom-style:solid; padding-left:1px; padding-right:1px">
				<% if vnocod=1 then	%>
				<tr class="grid_tr">
		  			<td width="40" style=" text-align:left;" >Q.ta</td>
		    		<td width="50" style=" text-align:left;" >Genere</td>
		    		<td width="50" style=" text-align:left;">Marca</td>
		    		<td width="280" style=" text-align:left;">Descrizione</td>
		      	</tr>
		      	<% else %>
				<tr class="grid_tr">
		  			<td width="40" style=" text-align:left;">Codice</td>
		    		<td width="50" style=" text-align:left;">Genere</td>
		    		<td width="50" style=" text-align:left;">Marca</td>
		    		<td width="280" style=" text-align:left;">Descrizione</td>
		      	</tr>
		      	<% end if %>
			</table>
			<table border="1" width="420" id="tabdaav" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#000000; border-left-style:solid; border-bottom-style:solid; padding-left:1px; padding-right:1px">
			<%
			if vnocod=1 then
					sql="SELECT Merce.TIPO, Merce.ELEMENTO, Marca.Marca, COUNT(Merce.IDmagazzino) AS qta FROM Marca RIGHT OUTER JOIN Elementi ON Marca.IDMarca = Elementi.IDMarca RIGHT OUTER JOIN Merce ON Elementi.IDELEMENTO = Merce.IDElemento WHERE ((Merce.IDOrdine = 0) OR (Merce.IDOrdine IS NULL)) AND (Elementi.NoCod = 1) AND (Merce.IDAz = " & IDAz & ") GROUP BY Merce.TIPO, Merce.ELEMENTO, Marca.Marca HAVING (Merce.ELEMENTO LIKE '%" & velemento & "%')"
'response.write(sql)			  	
			  	rs.open sql,conn
			  	rigg=0
				do while not rs.EOF
					%>
				<tr class="rig_mini" <% response.write("id=""d" & rigg & """ ") 	%>  onclick="location.href='InconsolevendiFRoperaFRarti.asp?IDc=<% response.write(IDc) %>&IDord=<% response.write(IDord) %>&FRtipo=2&addlis=2&vtipo=<% response.write(trim(rs("TIPO"))) %>&vmarca=<% response.write(trim(rs("marca"))) %>&velemento=<% response.write(trim(rs("ELEMENTO"))) %>';" >
		  			<a  href="#">
		    		<td width="40" style="text-align:left;"><% response.write(rs("Qta")) %></td>
		    		<td width="50" style="text-align:left;"><% response.write(rs("TIPO")) %></td>
		    		<td width="50" style="text-align:left;"><% response.write(rs("Marca")) %></td>
		    		<td width="280" style="text-align:left;"><% response.write(rs("ELEMENTO")) %></td>
					</a>
		      	</tr>
		      	<%
			      	rigg=rigg+1
			      	rs.movenext
				loop
				rs.close
			else
					sql="SELECT Merce.IDmagazzino, Merce.Codice, Merce.TIPO, Merce.ELEMENTO, Marca.Marca FROM Marca RIGHT OUTER JOIN Elementi ON Marca.IDMarca = Elementi.IDMarca RIGHT OUTER JOIN Merce ON Elementi.IDELEMENTO = Merce.IDElemento WHERE  (Merce.ELEMENTO LIKE '%" & velemento & "%') AND ((Merce.IDOrdine = 0) OR (Merce.IDOrdine IS NULL)) AND ((Elementi.NoCod = 0) OR (Elementi.NoCod IS NULL)) AND (Merce.IDAz = " & IDAz & ")"
			  	rs.open sql,conn
			  	rigg=0
				do while not rs.EOF
					%>
				<tr class="rig_mini" <%response.write("id=""d" & rigg & """ ") 	%> onclick="location.href='InconsolevendiFRoperaFRarti.asp?IDc=<% response.write(IDc) %>&IDord=<% response.write(IDord) %>&FRtipo=2&addlis=1&IDSel=<% response.write(rs("IDmagazzino")) %>';" >
		  			<a  href="#">
		    		<td width="40" style="text-align:left;"><% response.write(rs("Codice")) %></td>
		    		<td width="50" style="text-align:left;"><% response.write(rs("TIPO")) %></td>
		    		<td width="50" style="text-align:left;"><% response.write(rs("Marca")) %></td>
		    		<td width="280" style="text-align:left;"><% response.write(rs("ELEMENTO")) %></td>
					</a>
		      	</tr>
		      	<%
			      	rigg=rigg+1
			      	rs.movenext
				loop
				rs.close
			end if
			if rigg=0 then
				%>	
				<tr class="grid_tr"> 
		    		<td width="100%" style=" text-align:right;color:#ff0000;">Nessun articolo trovato trovato </td>
				</tr>
				<script language=javascript> $('#velemento').focus();</script>
				<% 
			end if %>
			</table>
		</div>
		<%
		end if
	else
		vtipo=request.querystring("vtipo")
		vmarca=request.querystring("vmarca")
		velemento=request.querystring("velemento")
		if vtipo="" then
			xvtipo="((Merce.TIPO = '') OR (Merce.TIPO IS NULL))"
		else
			xvtipo="(Merce.TIPO = '" & vtipo & "')"
		end if
		if vmarca="" then
			xvmarca="((Marca.Marca = '') OR (Marca.Marca IS NULL))"
		else
			xvmarca="(Marca.Marca = '" & vmarca & "')"
		end if
	
			sql="SELECT Merce.TIPO, Merce.ELEMENTO, Marca.Marca, COUNT(Merce.IDmagazzino) AS qta FROM Marca RIGHT OUTER JOIN Elementi ON Marca.IDMarca = Elementi.IDMarca RIGHT OUTER JOIN Merce ON Elementi.IDELEMENTO = Merce.IDElemento WHERE ((Merce.IDOrdine = 0) OR (Merce.IDOrdine IS NULL)) AND (Elementi.NoCod = 1) AND (Merce.IDAz = " & IDAz & ") GROUP BY Merce.TIPO, Merce.ELEMENTO, Marca.Marca HAVING (Merce.ELEMENTO = '" & velemento & "') AND " & xvtipo & " AND " & xvmarca

		rs.open sql,conn
		if not rs.EOF then
			vqtamax=clng("0" & rs("qta"))
		else
			vqtamax=0
		end if
		rs.close
	
		%>
		<font color="#000000" size="1">
			<form method="POST" action="InconsolevendiFRoperaFRarti.asp?IDc=<% response.write(IDc) %>&IDord=<% response.write(IDord) %>&FRtipo=2">
				<div style="position:absolute; top:5px; left:0px; width: 100px; font-size: 10px;">Imposta quantità (max : <% response.write(vqtamax) %>)</div>
				<div style="position:absolute; top:5px; left:100px;"><input type="text" id="vqta" name="vqta" size="1" style="padding:0; font-size: 10px; font-family: Arial; height:14;" value="1" onblur="if ((Math.round('0'+$('#vqta').val())==0) || (Math.round('0'+$('#vqta').val())><% response.write(vqtamax) %>)) {$('#vqta').val(0);$('#vqta').focus();};" ></div>
				<div style="position:absolute; top:25px; left:5px; width: 200px;"><font size="2" color="#CCFF99"><% response.write(vmarca) %></font></div>
				<div style="position:absolute; top:45px; left:5px; width: 200px;"><font size="2" color="#CCFF99"><% response.write(velemento) %></font></div>
				<div style="position:absolute; top:65px; left:5px; width: 200px;"><font size="2" color="#CCFF99"><% response.write(vtipo) %></font></div>
				<input type="hidden" id="vmodconf" name="vmarca" size="15" value="<% response.write(vmarca) %>">
				<input type="hidden" id="vmodconf" name="velemento" size="15" value="<% response.write(velemento) %>">
				<input type="hidden" id="vmodconf" name="vtipo" size="15" value="<% response.write(vtipo) %>">
				<input type="hidden" id="vmodconf" name="vmodconf" size="15" value="addlis2">
				<div style="position:absolute; top:5px; left:240px; width: 50px; font-size: 10px;">
				<input type="submit" style="cursor: pointer; font-size: 10px; font-family: Arial; width: 50; height: 15" value="Aggiungi">
				</div>
			</form>
		</font>



		<%
	end if
end if
%>

</body>
</html>