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


%>
<div style="position:absolute; top:0px; left:0px; width: 460px; height: 20px; background-color: #cccccc;">
<div style="position:absolute; top:0px; left:10px; width: 300px; height: 20px;color:#000000;"><b>Articoli dell'ordine</b></div>
<div style="position:absolute; top:0px; left:330px; width: 100px; height: 12px; border-left: 1px solid white;text-align:center;color:#000000;}">Costo imponibile</div>
</div>
<div id="grid_tabarti" style="position:absolute; overflow: auto; top:20px; left:0px; width: 460px; height: 120px;">
	<% 
	IDc=clng("0" & request.querystring("IDc"))
	if IDc>0 then 
		IDOrd=clng("0" & request.querystring("IDOrd"))
		IDSel=clng("0" & request.querystring("IDSel"))

		if IDSel>0 then
			sql = "UPDATE Merce SET Merce.Posizione = 0, Merce.IDCliente = 0, Merce.IDOrdine = 0 WHERE (((Merce.IDmagazzino)=" & IDSel & "));"
			rs.open sql,conn
			IDSel=0
		end if

		%>   
		<table border="1" width="460" id="tabdaav" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#FFFFFF; border-left-style:solid; border-bottom-style:solid; padding-left:1px; padding-right:1px">
		<%
 		if IDOrd>0 then
  			sql="SELECT Merce.IDmagazzino, Merce.Codice, Merce.TIPO, Merce.ELEMENTO, Merce.Importo, Marca.Marca FROM Marca INNER JOIN Elementi ON Marca.IDMarca = Elementi.IDMarca RIGHT OUTER JOIN Merce ON Elementi.IDELEMENTO = Merce.IDElemento WHERE (Merce.IDOrdine = " & IDOrd & ")"
  			rs.open sql,conn
  			'response.write(sql)
		  	rigg=0
  			do while not rs.EOF
  			%>
  			<tr class="rig_mini" <%
				if retordiidordi=clng("0" & rs("IDMagazzino")) then
					response.write("id=""gridpass2"" ")
				else
					response.write("id=""ar" & rigg & """ ")
				end if
  				%> onclick="jvIDmagazzino=<% response.write(rs("IDmagazzino")) %>; $('#tastodisadel').css('display','block'); $('#tastoconfdel').css('display','block'); $('#tastoconfdel').animate({ width:'250'}, 1000);" >
  				<a href="#">
    			<td width="50" style="text-align:left;"><% response.write(rs("Codice")) %></td>
    			<td width="50" style="text-align:left"><% response.write(rs("marca")) %></td>
    			<td  style="text-align:left"><% response.write(rs("Elemento")) %></td>
    			<td width="50" style="text-align:right"><% response.write(formatnumber(csng(rs("Importo")),2)) %></td>
  				</a>
  			</tr>
  			    <%
    			rs.movenext
    	  		rigg=rigg+1
    		loop
    		rs.close
		end if    
		%>	
	</table>
	<%
	end if    
	%>	
</div>

<div id="tastodisadel" style="display:none; position:absolute; filter: alpha(opacity=0); -moz-opacity: 1.0; opacity: 1.0; background-color: #EEEEEE; top:0px; left:0px; width: 460px; height: 140px;"></div>
<div id="tastoconfdel" style="display:none; position:absolute;background:#ffffff; border: 1px solid #000000; top:80px; left:10px; width: 0px; height: 50px; ">
<div style="position:absolute; top:10px; left:10px;">Confermi rientro in magazzinodell'articolo ?</div><font size="2"><div style="position:absolute; top:25px; left:50px; width: 20px; height: 12px; background: #336600; color=#FFFFFF;text-align:center;">
<a href="#" style="text-decoration : none; color=#FFFFFF;" onclick="location.href='InconsolevendiFRarti.asp?IDc=<% response.write(IDc) %> &IDOrd=<% response.write(IDOrd) %>&IDSel='+jvIDmagazzino">SI</a></div>
<div style="position:absolute; top:25px; left:100px; width: 20px; height: 12px ;background: #800000;text-align:center;">
<a href="#" style="text-decoration : none; color=#FFFFFF;" onclick="$('#tastoconfdel').animate({ width:'0'}, 1000, function() {$('#tastodisadel').css('display','none'); $('#tastoconfdel').css('display','none');});">NO</a></div></font>
</div>

</body>

</html>

