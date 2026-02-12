<td id="main" valign="top">

<%
strmat="" & request.querystring("strmat")
strval="" & request.querystring("strval")
pagesize=cint("0" & request.querystring("pagesize"))
order=cint("0" & request.querystring("order"))
offerte=cint("0" & request.querystring("offerte"))

sql="SELECT Elementi.ARTcodice, Elementi.ELEMENTO, Marca.Marca, webmarca.linkmarca, weblis.IDweblis, weblis.scheda, weblis.descrizione, weblis.linkAGG, weblis.linkExe, weblis.costoweb, weblis.dispo, weblis.listinoweb, weblis.dataofferta, weblis.rotation  FROM Elementi INNER JOIN Marca ON Elementi.IDMarca = Marca.IDMarca INNER JOIN webmarca ON Marca.Marca = webmarca.Marca INNER JOIN weblis ON Elementi.ARTcodice = weblis.ARTcodice WHERE (Elementi.ARTcodice = N'" & schedaArt & "')"
'response.write(sql)
rs.open sql,conn
rigg=0
totele=0
if not rs.EOF then

	if rs("linkExe")=false then
		%>
		<div style="display:block; position:absolute; top:900px; ">
		<iframe id="FRsub1" name="FRsub1" src="#" ></iframe>
		</div>

		<script language=javascript>
		//$(document).ready( function() { 
		//alert("asd");
			$("#divblockpage").css("display","block");
			FRsub1.location='Inconsoleweb4sub.asp?xIDweb=<%response.write(rs("IDweblis"))%>&ritorno=mainscheda&IDvtipo2=<% response.write(IDvtipo2 ) %>&strmat=<% response.write(strmat) %>&strval=<% response.write(strval) %>&order=<% response.write(order) %>&pagesize=<% response.write(pagesize) %>&schedaArt=<%response.write(schedaArt )%>';
		//});
		</script>
		<%
	else	
		vArtcode=trim(rs("ARTcodice"))
		%>

<div style="position:relative; top: 20px;">
<div id="artscheda" style="position:relative; top: 0px; width: 620px;">
<div style="position:absolute; top: 0px; left:0px;width: 500px; font-family: Arial; font-size: 12pt;background:#cccccc"><% response.write(trim(rs("ELEMENTO"))) %></div>
<div style="position:absolute; top: 0px; left:500px; width: 100px;text-align: center;"><img border="0" src="public/logobrand/<% response.write(trim(rs("linkmarca"))) %>" alt="<% response.write(trim(rs("Marca"))) %>" title="<% response.write(trim(rs("Marca"))) %>"></div>
<div style="position:absolute; top: 50px; left:0px; width: 250px;"><img border="0" src="public/artimage/<% response.write(replace(replace(vArtcode,"/","_"),"\","_")) %>_big.jpg" width="250" height="250"></div>

<div style="position:absolute; top: 30px; left:595px; width: 15px; height: 15px; background:url('images/itemlist_dxup.gif') no-repeat 0px 0px"></div>
<div style="position:absolute; top: 190px; left:595px; width: 15px; height: 15px; background:url('images/itemlist_dxdw.gif') no-repeat 0px 0px"></div>
<div style="position:absolute; top: 45px; left:595px; width: 15px; height: 145px; background:url('images/itemlist_dxce.gif') repeat-y 0px 0px"></div>
<div style="position:absolute; top: 190px; left:260px; width: 15px; height: 15px; background:url('images/itemlist_sxdw.gif') no-repeat 0px 0px"></div>
<div style="position:absolute; top: 190px; left:275px; width: 320px; height: 15px; background:url('images/itemlist_cedw.gif') repeat-x 0px 0px"></div>
<div style="position:absolute; top: 45px; left:280px;width: 300px; font-family: Arial; font-size: 8pt;color:#666666">Codice :<% response.write(vArtcode ) %></div>
<div style="position:absolute; top: 65px; left:280px; width: 300px;">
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
		if csng(rs("costoweb"))<csng(rs("listinoweb")) then
			%>
	<div style="position:absolute; top: 205px; left:250px; width: 160px;height: 30px;font-family: Arial; font-size: 10pt;text-align:right; color:#666666">listino :<%response.write(priceForm(rs("listinoweb")))%></div>
	<div style="position:absolute; top: 255px; left:250px; width: 250px;height: 30px;font-family: Arial; font-size: 8pt;text-align:left; color:#666666">offerta valida fino al: <%response.write(rs("dataofferta")-1)%> e salvo esaurimento scorte</div>
	<div style="position:absolute; top:205px; left:360px;z-index: 2;"><img src="images/offertasbarrata.png" alt="offetta" /></div>
	<div style="position:absolute; top:205px; left:250px;z-index: 2;"><img src="images/ICofferta.jpg" alt="offetta" /></div>
			<%
		end if
		%>	
<div style="position:absolute; top: 221px; left:271px; width: 140px;height: 30px;font-family: Arial; font-size: 14pt;text-align:right; color:#333333"><%response.write(priceForm(rs("costoweb")))%></div>
<div style="position:absolute; top: 220px; left:270px; width: 140px;height: 30px;font-family: Arial; font-size: 14pt;text-align:right; color:#cc6600"><%response.write(priceForm(rs("costoweb")))%></div>
<div style="position:absolute; top: 220px; left:450px; width: 150px;height: 30px; background:url('images/tasto_aggcarrello.jpg') no-repeat 1px 1px" onclick="location.href='index.asp?IDvtipo2=<% response.write(IDvtipo2 ) %>&strmat=<% response.write(strmat) %>&strval=<% response.write(strval) %>&order=<% response.write(order) %>&offerte=<% response.write(offerte) %>&pagesize=<% response.write(pagesize) %>&basketArt=<%response.write(vArtcode)%>&selebasket=1'"></div>

<div style="position:absolute; top: 320px; left:0px;">
<div style="position:absolute; top: 50px; left:0px; width: 15px; height: 15px; background:url('images/bordosche_sxup.gif') no-repeat 0px 0px"></div>
<div style="position:absolute; top: 50px; left:15px; width: 590px; height: 15px; background:url('images/bordosche_ceup.gif') repeat-x 0px 0px"></div>
<div style="position:absolute; top: 50px; left:605px; width: 15px; height: 15px; background:url('images/bordosche_dxup.gif') no-repeat 0px 0px"></div>

<div id="schedivtxt1" style="position:absolute; top: 80px; left:20px; width: 580px; height: 370px; overflow:auto;font-family: Arial; font-size: 14pt; color:#000000;"><%response.write(rs("scheda"))%></div>
<div id="schedivtxt2" style="display:none;position:absolute; top: 80px; left:20px; width: 580px; height: 370px; overflow:auto;font-family: Arial; font-size: 10pt; color:#000000;"><%response.write(rs("descrizione"))%></div>
<div style="position:absolute; top: 65px; left:0px; width: 15px; height: 400px; background:url('images/bordosche_sxce.gif') repeat-y 0px 0px"></div>
<div style="position:absolute; top: 65px; left:605px; width: 15px;height: 400px; background:url('images/bordosche_dxce.gif') repeat-y 0px 0px"></div>
<div style="position:absolute; top: 450px; left:0px; width: 15px; height: 15px; background:url('images/bordosche_sxdw.gif') no-repeat 0px 0px"></div>
<div style="position:absolute; top: 450px; left:15px; width: 590px; height: 15px; background:url('images/bordosche_cedw.gif') repeat-x 0px 0px"></div>
<div style="position:absolute; top: 450px; left:605px; width: 15px; height: 15px; background:url('images/bordosche_dxdw.gif') no-repeat 0px 0px"></div>
<div Id="schediv1" style="position:absolute; top: 17px; left:20px; width: 147px; height: 48px; background:url('images/bordosche_winopen.gif') no-repeat 0px 0px">
<div style="position:absolute; top: 15px; left:20px;width: 107px; text-align:center">Scheda Tecnica</div>
<div style="position:absolute; top: 15px; left:180px;width: 107px; text-align:center;background:#666666;color:#ffffff; cursor:pointer"onclick="$('#schediv1').css('display','none');$('#schediv2').css('display','block');$('#schedivtxt1').css('display','none');$('#schedivtxt2').css('display','block');">Descrizione</div>
</div>
<div Id="schediv2" style="display:none; position:absolute; top: 17px; left:160px; width: 147px; height: 48px; background:url('images/bordosche_winopen.gif') no-repeat 0px 0px" >
<div style="position:absolute; top: 15px; left:20px;width: 107px; text-align:center">Descrizione</div>
<div style="position:absolute; top: 15px; left:-117px;width: 107px; text-align:center;background:#666666;color:#ffffff; cursor:pointer" onclick="$('#schediv2').css('display','none');$('#schediv1').css('display','block');$('#schedivtxt2').css('display','none');$('#schedivtxt1').css('display','block');">Scheda Tecnica</div>
</div>
<div style="position:absolute; top: 480px; left:20px; width: 580px;  font-family: Arial;padding: 6px; font-size: 8pt; color:#666666;border : 1px solid #666666">Non viene rilasciata alcuna garanzia né dichiarazione in relazione all'accuratezza di tali informazioni e si declina qualsiasi responsabilità per errori tipografici o d'altro tipo, per omissioni nel contenuto o per un'errata associazione di accessori e di consumabili al prodotto principale.</div>
</div>

<% if cint("0" & livello)>4 then %>
	<div style="position:absolute; top: 300px; left: 380px; width: 65px; height: 30px;border: 1px solid #666666">Rotat.
	<img id="Rrotimg<%response.write(rs("IDweblis"))%>" src="images/select2.gif" alt="rotation" style="cursor:pointer;display:<%if rs("rotation")=true then response.write("block") else response.write("none") end if%>;" onclick="FRsubmaster.location.href='FRsubmas.asp?IDw=<%response.write(rs("IDweblis"))%>&act=1'"/>
	<img id="Vrotimg<%response.write(rs("IDweblis"))%>" src="images/select1.gif" alt="rotation" style="cursor:pointer;display:<%if rs("rotation")=true then response.write("none") else response.write("block") end if%>;" onclick="FRsubmaster.location.href='FRsubmas.asp?IDw=<%response.write(rs("IDweblis"))%>&act=1'"/>
	</div>

<%end if%>
</div>
</div>
	<%
	end if
end if
rs.close
%>
<% if cint("0" & livello)>4 then %>
	<div style="display:none; position:absolute; top: 250px; left:450px; width: 150px; height: 150px;">
	<iframe id="FRsubmaster" name="FRsubmaster" width="100%" height="100%" src="FRsubmas.asp"></iframe>
	</div>
<%end if%>

</td>