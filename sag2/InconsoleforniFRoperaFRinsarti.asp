<!doctype html>
<html>
<head>

<link rel="stylesheet" type="text/css" href="css/style2012.css">
<script src="http://code.jquery.com/jquery-latest.js"></script>
<script type="text/javascript" src="js/sagweb2012.js"></script>

</head>

<script language=javascript>

function chimplis(ric,maximpo) {
//$('#vliscons').text(Math.round($('#vimpo').val()*1.<% response.write(vricarico) %>*100)/100); if ($('#vimpo').val()><% response.write(vlistino/(1+vricarico/100)) %>){$('#vliscons').css('background','#990000'); $('#vtxtliscons').css('color','#990000'); $('#vtxtliscons').text('Lstino superato');}else{$('#vliscons').css('background','#336600'); $('#vtxtliscons').css('color','#336600'); $('#vtxtliscons').text('Listino nei limiti');};
//alert(maximpo)
$('#vimpo').val($('#vimpo').val().replace('.',','))
var xric=(ric/100)+1
var xliscons=''+Math.round($('#vimpo').val().replace(',','.')*xric*100)/100
$('#vliscons').text(xliscons.replace('.',','));
if ($('#vimpo').val()>maximpo){
	$('#vliscons').css('background','#990000'); 
	$('#vtxtliscons').css('color','#990000');
	$('#vtxtliscons').text('Lstino superato');
}else{
	$('#vliscons').css('background','#336600'); 
	$('#vtxtliscons').css('color','#336600'); 
	$('#vtxtliscons').text('Listino nei limiti');
};
};
</script>

<body>
<%
Function DateForSQL(data)
  DateForSQL = Year(data)&right("00" & Month(data),2)&right("00" & Day(data),2)
End Function

IDAz=session("IDAz")
conn=session("conn")
Set rs = Server.CreateObject("ADODB.Recordset")
Set rs2 = Server.CreateObject("ADODB.Recordset")

IDFat=clng("0" & request.querystring("IDFat"))
vIDtipo=clng("0" & request.querystring("IDtipo"))
IDEle=clng("0" & request.querystring("IDEle"))
IDElemento=clng("0" & request.querystring("IDElemento"))
newins=clng("0" & request.querystring("newins"))
if newins=1 then
	velemento=trim(request.querystring("velemento"))
	vcodicemod=trim(request.querystring("vcodicemod"))
	if request.querystring("vnocod")="true" then
		vnocod=1
	else
		vnocod=0
	end if
end if
memvidtipo=clng("0" & request.querystring("memvidtipo"))
if memvidtipo>0 then
	vidtipo=memvidtipo
end if
memvidmarca=clng("0" & request.querystring("memvidmarca"))
if memvidmarca>0 then
	vidmarca=memvidmarca
end if
if request.form("vmodconf")="addarti" then
	velemento=trim(request.form("velemento"))
	vcodicemod=trim(request.form("vcodicemod"))
	vidtipo=trim(request.form("vidtipo"))
	vidmarca=trim(request.form("vidmarca"))
	if request.form("vnocod")="ok" then
		vnocod=1
	else
		vnocod=0
	end if
	if velemento<>"" then	
		sql="SELECT IDELEMENTO FROM Elementi WHERE (ELEMENTO = '" & replace(velemento , "'", "''") & "') AND (IDMarca = "& vidmarca &") AND (ARTcodice = '"& vcodicemod &"') AND (IDTIPO = "& vidtipo &") and (IDAz="  & IDAz & ")"
'response.write(sql)
		rs.open sql,conn
		if rs.EOF then
			rs.close
			sql ="INSERT INTO Elementi ( ELEMENTO,ARTcodice, IDMarca, IDTipo, NoCod, IDAz ) VALUES( '" & replace(velemento , "'", "''") & "','" & replace(vcodicemod, "'", "''") & "', " & vidmarca & ", " & vidtipo & "," & vnocod & "," & IDAz & ");"
			rs.open sql,conn
			sql = "SELECT Max(Elementi.IDELEMENTO) AS MMax FROM Elementi;"
			rs.open sql,conn
			IDElemento=clng("0" & rs("MMax"))
			rs.close

		else
			rs.close
		end if
	
	end if
	
end if
if request.form("vmodconf")="addmer" then
	velemento=trim(request.form("velemento"))
	vcodicemod=trim(request.form("vcodicemod"))
	vtipo=trim(request.form("vtipo"))
	vidmarca=clng("0" & request.form("vidmarca"))
	vidtipo=clng("0" & request.form("vidtipo"))
	IDFat=clng("0" & request.form("vidfat"))
	if request.form("vnocod")="0" then
		vnocod=0
	else
		vnocod=1
	end if
	vqta=clng("0" & request.form("vqta"))
	vimpo=csng(request.form("vimpo"))
	videlemento=clng("0" & request.form("videlemento"))
	vidlistini=csng(request.form("vidlistini"))
	vlistino=csng(request.form("vlistino"))
	vlistinomem=csng(request.form("vlistinomem"))
	sql = "SELECT Proggressivi.CodMaga FROM Proggressivi WHERE (IDAz="  & IDAz & ")"
	rs.open sql,conn
	vCodic=clng("0" & rs("CodMaga"))
	rs.close
	t=1
	do while t < vqta+1
		if vnocod=1 then
			sql ="INSERT INTO Merce ( IDFat, Codice, TIPO, ELEMENTO, Importo, IDTIPO, IDELEMENTO,IDAz) VALUES(" & IDFat & ",0,'" & replace(vtipo, "'", "''") & "','" & replace(velemento, "'", "''") & "'," & replace(int(vimpo*100)/100,",",".") & "," & vidtipo & "," & videlemento & "," & IDAz & ")"
		else
			sql ="INSERT INTO Merce ( IDFat, Codice, TIPO, ELEMENTO, Importo, IDTIPO, IDELEMENTO,IDAz) VALUES(" & IDFat & "," & vCodic + t & ",'" & replace(vtipo, "'", "''") & "','" & replace(velemento, "'", "''") & "'," & replace(int(vimpo*100)/100,",",".") & "," & vidtipo & "," & videlemento & "," & IDAz & ")"
		end if				
'response.write(vimpo)
		rs.open sql,conn
		t=t+1
	loop
	if vNoCod=false then
		sql="UPDATE Proggressivi SET Proggressivi.CodMaga = " & (vCodic + t - 1) & " WHERE (IDAz="  & IDAz & ")" 
		rs.open sql,conn
	end if
	if vlistinomem<>vlistino then
		sql="SELECT IDDitta FROM Fatture WHERE (IDMastro = " & IDFat & ")"
		rs.open sql,conn
		if not rs.EOF then
			IDD=clng("0" & rs("IDDitta"))
			rs.close
			if vidlistini=0 then
				sql ="INSERT INTO Listini ( IDDITTA, IDTIPO, IDELEMENTO, PREZZO, IDAz ) VALUES( " & IDD & "," & vidtipo & "," & videlemento & "," & replace(int(vlistino*100)/100,",",".") & "," & IDAz & ")"
				rs.open sql,conn
			else
				sql = "UPDATE Listini SET Listini.IDDITTA = " & IDD & ", Listini.IDTIPO =" & vidtipo & ", Listini.IDELEMENTO=" & videlemento & ", Listini.PREZZO=" & replace(int(vlistino*100)/100,",",".") & " WHERE (IDLISTINI =" & vidlistini & ");"
				rs.open sql,conn
			end if
		else
			rs.close
		end if
		
'response.write(vlistino)
		
	end if
	newins=0
	IDElemento=0
	velemento=""
	vcodicemod=""
	%>
	<script language=javascript>parent.FRsub2.location='InconsoleforniFRoperaFRlistarti.asp?IDFat=<% response.write(IDFat) %>&IDD=<% response.write(IDD) %>&height=90';</script>
	<%
end if

if request.form("vmodconf")="cerca" then
	velemento=trim(request.form("velemento"))
	vcodicemod=trim(request.form("vcodicemod"))
end if
if request.form("vmodconf")="new" then
	velemento=trim(request.form("velemento"))
	vcodicemod=trim(request.form("vcodicemod"))
	newins=1
end if
%>

<font color="#000000" size="1">
<%
if IDElemento>0 then
	sql="SELECT Elementi.ELEMENTO, Elementi.IDMarca, Elementi.IDTIPO, Elementi.NoCod, Elementi.ARTcodice, Marca.Marca, Tipo.TIPO FROM Elementi LEFT OUTER JOIN Tipo ON Elementi.IDTIPO = Tipo.IDTIPO LEFT OUTER JOIN Marca ON Elementi.IDMarca = Marca.IDMarca WHERE (Elementi.IDELEMENTO = " & IDElemento & ")"
	'response.write(sql)
	rs.open sql,conn
	if not rs.EOF then
		vELEMENTO=trim(rs("ELEMENTO"))
		vIDMarca=clng("0" & rs("IDMarca"))
		vIDTIPO=clng("0" & rs("IDTIPO"))
		vARTcodice=trim(rs("ARTcodice"))
		if rs("NoCod")=true then
			vNoCod=1
		else
			vNoCod=0
		end if
		vMarca=trim(rs("Marca"))
		vTIPO=trim(rs("TIPO"))
	end if
	rs.close
	sql="SELECT PREZZO, IDLISTINI FROM Listini WHERE (IDELEMENTO = " & IDElemento & ")"
	rs.open sql,conn
	if rs.EOF then
		vlistino=0
		vidlistini=0
	else
		vlistino=csng(rs("PREZZO"))
		vidlistini=clng("0" & rs("IDLISTINI"))
	end if
	rs.close	
	sql="SELECT ricarico FROM Proggressivi WHERE (IDAz="  & IDAz & ")"
	rs.open sql,conn
	if rs.EOF then
		vricarico=0
	else
		vricarico=csng(rs("ricarico"))
	end if
	rs.close	


%>

<div style="position:absolute; top:5px; left:5px; width: 290px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">Inserimento Articolo</div>
<div style="position:absolute; top:25px; left:5px; width: 360px; height:50px; border: solid 1px #000000;background-color: #cccccc;"></div>
<div style="position:absolute; top:25px; left:10px; width: 350px; font-size: 12px;color:#ff3300;"><% response.write(vTIPO) %></div>
<div style="position:absolute; top:25px; left:250px; width: 100px; font-size: 12px;color:#ff3300;"><% if vNoCod=1 then response.write("Senza Codifica") end if%></div>
<div style="position:absolute; top:40px; left:10px; width: 350px; font-size: 12px;color:#ff3300;"><% response.write(vMarca) %></div>
<div style="position:absolute; top:40px; left:200px; width: 150px; font-size: 12px;color:#ff3300;"><% response.write(vARTcodice) %></div>
<div style="position:absolute; top:55px; left:10px; width: 350px; font-size: 12px;color:#ff3300;"><% response.write(vELEMENTO) %></div>
<div style="position:absolute; top:80px; left:5px; width: 205px; height:65px; border: solid 1px #000000;background-color: #cccccc;"></div>
	<form method="POST" id="forminsarti" action="InconsoleforniFRoperaFRinsarti.asp">
		<div style="position:absolute; top:80px; left:10px; width: 100px; font-size: 1em;">Q.tà</div>
		<div style="position:absolute; top:95px; left:10px;"><input type="text" id="vqta" name="vqta" size="1" class="numeric" style="padding:0; font-size: 10px; font-family: Arial; height:12;background-color:#CCFF66;" value="1"></div>
		<div style="position:absolute; top:80px; left:50px; width: 100px; font-size: 1em;">Imponibile</div>
		<div style="position:absolute; top:95px; left:50px;"><input type="text" id="vimpo" name="vimpo" size="8" class="numeric" onkeyup="chimplis(<% response.write(vricarico) %>,<% response.write(vlistino/(1+vricarico/100)) %>);" style="padding:0; font-size: 10px; font-family: Arial; height:12;background-color:#CCFF66;" value="0"></div>
		<div style="position:absolute; top:80px; left:120px; width: 100px; font-size: 1em;">Listino no/iva</div>
		<div style="position:absolute; top:95px; left:120px;"><input type="text" id="vlistino" name="vlistino" size="8" class="numeric" onkeyup="$(this).val($(this).val().replace('.',','));" style="padding:0; font-size: 10px; font-family: Arial; height:12;background-color:#CCFF66;<% if vidlistini>0 then response.write("color:#336600") else response.write("color:#990000") end if%>" value="<% response.write(vlistino) %>"></div>
		<div style="position:absolute; top:80px; left:215px; width: 150px; height:65px; border: solid 1px #000000;background-color: #cccccc;">
		
		<div id="vtxtliscons" style="position:absolute; top:5px; left:5px; width: 140px; height:40; color:#336600;">Listino nei limiti</div>
		<div style="position:absolute; top:20px; left:5px; width: 140px; height:40;">ricarico base : <% response.write(vricarico) %></div>
		<div style="position:absolute; top:35px; left:5px; width: 140px; height:40;">calc.su imponibile : <div onclick="$('#vlistino').val($('#vliscons').text())" id="vliscons" style="cursor: pointer; background: #336600; left:30px; width: 70px;text-align:right" >0</div></div>
		
		</div>
		
		
		<input type="hidden" id="velemento" name="velemento" value="<% response.write(velemento) %>">
		<input type="hidden" id="vidfat" name="vidfat" value="<% response.write(IDFat) %>">
		<input type="hidden" id="videlemento" name="videlemento" value="<% response.write(IDelemento) %>">
		<input type="hidden" id="vidmarca" name="vidmarca" value="<% response.write(vIDMarca) %>">
		<input type="hidden" id="vidtipo" name="vidtipo" value="<% response.write(vIDTIPO) %>">
		<input type="hidden" id="vtipo" name="vtipo" value="<% response.write(vTIPO) %>">
		<input type="hidden" id="vidlistini" name="vidlistini" value="<% response.write(vidlistini) %>">
		<input type="hidden" id="vidlistini" name="vlistinomem" value="<% response.write(vlistino) %>">
		<input type="hidden" id="vnocod" name="vnocod" value="<% response.write(vNoCod) %>">
		<input type="hidden" id="vmodconf" name="vmodconf" size="15" value="addmer">
		<div class="tasto_base" style="top:5px; left:300px; width: 60px;"><a href="#" onclick="$('#forminsarti').submit();">aggiungi</a></div>

	</form>	

<%
else
	if newins=0 then
	%>


	<form method="POST" id="forminsarti2" action="InconsoleforniFRoperaFRinsarti.asp?IDFat=<% response.write(IDFat) %>">
		<div style="position:absolute; top:0px; left:0px; width: 195px; height: 35px; border: 1px solid #666666;font-family: Arial; font-size: 10px;color:#008000;background-color: #cccccc;">Descrizione elemento</div>
		<div style="position:absolute; top:15px; left:5px;"><input type="text" id="velemento" name="velemento" size="36" maxlength="50" style="padding:0; font-size: 10px; font-family: Arial; height:14;" value="<% response.write(velemento) %>"></div>
		<div style="position:absolute; top:0px; left:200px; width: 90px; height: 35px; border: 1px solid #666666;font-family: Arial; font-size: 10px;color:#008000;background-color: #cccccc; font-size: 10px;">Codice MOD</div>
		<div style="position:absolute; top:15px; left:205px;"><input type="text" id="vcodicemod" name="vcodicemod" size="13" maxlength="50" style="padding:0; font-size: 10px; font-family: Arial; height:14;" value="<% response.write(vcodicemod) %>"></div>
		<input type="hidden" id="vmodconf" name="vmodconf" size="15" value="cerca">
		<div class="tasto_base" style="top:0px; left:300px; width: 60px;"><a href="#" onclick="$('#forminsarti2').submit();">Cerca</a></div>
		<div class="tasto_base" style="top:20px; left:300px; width: 60px;"><a href="#" onclick="$('#vmodconf').val('new'); $('#forminsarti2').submit();">Nuovo</a></div>

	</form>	
	<%
		if (trim(velemento)<>"" or trim(vcodicemod)<>"") then
		%>
	<div style="position:absolute; overflow: auto; top:40px; left:0px; width: 372px; height: 170px; font-size:10px;">
	
	
		<table border="1" width="355px" id="table1" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#FFFFFF; border-left-style:solid; border-bottom-style:solid; padding-left:1px; padding-right:1px" >
		<%
			'response.write(CONN)
			sql = "SELECT Elementi.IDELEMENTO, Elementi.ELEMENTO, Elementi.ARTcodice, Tipo.TIPO, Marca.Marca FROM Elementi LEFT OUTER JOIN Marca ON Elementi.IDMarca = Marca.IDMarca LEFT OUTER JOIN Tipo ON Elementi.IDTIPO = Tipo.IDTIPO WHERE ("
			if trim(velemento)<>"" then
				sql=sql & "(Elementi.ELEMENTO LIKE N'%" & velemento & "%')"
			end if	
			if (trim(velemento)<>"" and trim(vcodicemod)<>"") then
				sql=sql & " OR "
			end if
			if trim(vcodicemod)<>"" then
				sql=sql & "(Elementi.ARTcodice LIKE N'%" & vcodicemod & "%')"
			end if
			sql=sql & ") AND (Elementi.IDAz = " & IDAz & ")"
			'response.write(sql )
		  	rs.open sql,conn
		  	rigg=0
			do while not rs.EOF
				%>
			<tr class="rig_mini" style="height:30px" <%
				if retforniIDsel=clng("0" & rs("IDELEMENTO")) then
					response.write("id=""gridpass"" ")
				else
					response.write("id=""d" & rigg & """ ")
				end if
	  		%> onclick="location.href='InconsoleforniFRoperaFRinsarti.asp?IDElemento=<% response.write(clng("0" & rs("IDELEMENTO"))) %>&IDFat=<% response.write(IDFat) %>';" >
	  			<a  href="#">
	    		<td style="width:215px ;height:28px ;text-align:left;"><% response.write(rs("ELEMENTO")) %></td>
	    		<td style="width:110px ;height:28px ;text-align:left;"><% response.write(rs("ARTcodice")) %></td>
	    		<td style="width:30px ;height:28px ;text-align:left;"><% response.write(left(rs("Marca"),5)) %></td>
				</a>
	      	</tr>
	      	<%
		      	rigg=rigg+1
		      	rs.movenext
			loop
			rs.close
			if rigg=0 then
				%>	
			<tr class="grid_tr"> 
	    		<td width="100%" style="background-color: #cccccc;text-align:right;height:30px;color:#FF0000;font-size: 14px">Nessun articolo trovato trovato , crea nuovo ^^^^^</td>
			</tr>
				<% 
			end if %>
	
		</table>
	</div>
		<%
		end if %>
	</font>
	<% else %>
	<form method="POST" id="forminsarti3" action="InconsoleforniFRoperaFRinsarti.asp?IDFat=<% response.write(IDFat) %>">
		<div style="position:absolute; top:5px; left:5px; width: 290px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">Creazione nuovo articolo</div>
		<div style="position:absolute; top:25px; left:5px; width: 360px; height:185px; border: solid 1px #666666;background-color: #cccccc;"></div>
		<div style="position:absolute; top:30px; left:5px; width: 100px; font-size: 10px;">Descrizione</div>
		<div style="position:absolute; top:30px; left:90px;"><input type="text" id="velemento" name="velemento" size="50" style="padding:0; font-size: 10px; font-family: Arial; height:14;" value="<% response.write(velemento) %>"></div>
		<div style="position:absolute; top:50px; left:5px; width: 100px; font-size: 10px;">Codice MOD</div>
		<div style="position:absolute; top:50px; left:90px;"><input type="text" id="vcodicemod" name="vcodicemod" size="10" style="padding:0; font-size: 10px; font-family: Arial; height:14;" value="<% response.write(vcodicemod) %>"></div>
		<div style="position:absolute; top:48px; left:180px;"><input type="checkbox" id="vnocod" name="vnocod" <% if vnocod=1 then response.write("checked ") end if %>value="ok" style="font-weight: 700"></div>
		<div style="position:absolute; top:51px; left:200px; width: 100px; font-size: 10px;">Senza codifica</div>
		<div style="position:absolute; top:70px; left:12px; width: 150px; height: 40px; border: 1px solid #666666; font-size: 10px;">Genere</div>
		<div class="tasto_base" style="top:72px; left:90px; width: 60px;"><a href="#" onclick="$('#FRsubinsarti1').css('display','block'); FRsubinsarti1FR.location.href='InconsoleforniFRoperaFRinsartisub.asp?newins=<% response.write(newins) %>&IDFat=<% response.write(IDFat) %>&velemento=' + $('#velemento').val() + '&vcodicemod=' + $('#vcodicemod').val() + '&vnocod=' + ($('#vnocod:checked').length == 1) + '&memvidmarca=' + $('#vIDmarca').val() +' &memvidtipo=<% response.write(vIDtipo) %>&FRtipo=tipo'; ">gestisci</a></div>

		<div style="position:absolute; top:88px; left:15px;">
		<select size="1" name="vIDtipo" ID="vIDtipo" style="font-family: Arial; font-size: 10px; border-style: solid; border-width: 0; height:12; padding-top:0; padding-bottom:0;width: 145px;">
		<option value="0">Seleziona...</option>
		<%
		sql="SELECT Tipo.IDTIPO, Tipo.TIPO FROM Tipo WHERE (IDAz="  & IDAz & ")"
		rs.open sql,conn
		do while not rs.EOF
	        %>
	        <option value="<% response.write(rs("IDTIPO")) %>" <% if vIDtipo = clng("0" & rs("IDTIPO")) then response.write("selected") end if %>><% response.write(rs("TIPO")) %></option>
	        <%
			rs.movenext
		loop
		rs.close
		%>
		</select>
		</div>
		<div style="position:absolute; top:70px; left:165px; width: 150px; height: 40px; border: 1px solid #666666; font-size: 10px;">Marca</div>
		<div class="tasto_base" style="top:72px; left:250px; width: 60px;"><a href="#" onclick="$('#FRsubinsarti2').css('display','block'); FRsubinsarti2FR.location.href='InconsoleforniFRoperaFRinsartisub.asp?newins=<% response.write(newins) %>&IDFat=<% response.write(IDFat) %>&velemento=' + $('#velemento').val() + '&vcodicemod=' + $('#vcodicemod').val() + '&vnocod=' + ($('#vnocod:checked').length == 1) + '&memvidtipo=' + $('#vIDtipo').val() +' &memvidmarca=<% response.write(vIDmarca) %>&FRtipo=marca'; ">gestisci</a></div>
		<div style="position:absolute; top:88px; left:168px;">
		<select size="1" name="vIDmarca" ID="vIDmarca" style="font-family: Arial; font-size: 10px; border-style: solid; border-width: 0; height:12; padding-top:0; padding-bottom:0";width: 145px;>
		<option value="0">Seleziona...</option>
		<%
		sql="SELECT Marca.IDMarca, Marca.Marca FROM Marca WHERE (IDAz="  & IDAz & ") ORDER BY Marca"
		rs.open sql,conn
		do while not rs.EOF
	        %>
	        <option value="<% response.write(rs("IDMarca")) %>" <% if vIDmarca = clng("0" & rs("IDMarca")) then response.write("selected") end if %>><% response.write(rs("Marca")) %></option>
	        <%
			rs.movenext
		loop
		rs.close
		%>
		</select>
		</div>
		<input type="hidden" name="vmodconf" size="15" value="addarti">
		<div class="tasto_base" style="top:5px; left:300px; width: 60px;"><a href="#" onclick="$('#forminsarti3').submit();">Salva</a></div>

	</form>	
	<div id="FRsubinsarti1" style="position:absolute; display:none; top:0px; left:0px;">
		<div style="position:absolute; top:25px; left:5px; width: 360px; height:185px; border: solid 1px #666666;background-color: #cccccc;"></div>
		<div style="position:absolute; top:25px; left:10px; width: 320px; height: 20px; border: 1px solid #666666;color:#008000;">Genere</div>

		<div style="position:absolute; top:40px; left:10px; width: 340px; height: 160px; border: 1px solid #666666; ">
		<iframe  id="FRsubinsarti1FR" width="100%" height="100%" src="InconsoleforniFRoperaFRinsartisub.asp?newins=<% response.write(newins) %>&IDFat=<% response.write(IDFat) %>&velemento=<% response.write(velemento) %>&vcodicemod=<% response.write(vcodicemod) %>&memvidtipo=<% response.write(vIDtipo) %>&FRtipo=tipo" marginwidth="1" marginheight="1" align="top" border="0" frameborder="0" scrolling="no"></iframe>
		</div>
	</div>
	<div id="FRsubinsarti2" style="position:absolute; display:none; top:0px; left:0px;">
		<div style="position:absolute; top:25px; left:5px; width: 360px; height:185px; border: solid 1px #666666;background-color: #cccccc;"></div>
		<div style="position:absolute; top:25px; left:10px; width: 320px; height: 20px; border: 1px solid #666666;color:#008000;">Marca</div>

		<div style="position:absolute; top:40px; left:10px; width: 340px; height: 160px; border: 1px solid #666666; ">
		<iframe  id="FRsubinsarti2FR" width="100%" height="100%" src="InconsoleforniFRoperaFRinsartisub.asp?newins=<% response.write(newins) %>&IDFat=<% response.write(IDFat) %>&velemento=<% response.write(velemento) %>&vcodicemod=<% response.write(vcodicemod) %>&memvidtipo=<% response.write(vIDtipo) %>&FRtipo=marca" marginwidth="1" marginheight="1" align="top" border="0" frameborder="0" scrolling="no"></iframe>
		</div>
	</div>
	<%
	end if
end if %>

</body>

</html>
