
<%
IDF=clng("0" & request.querystring("IDF"))
'retforniIDsel=clng("0" & request.querystring("retforniIDsel"))
'retforniopesel=clng("0" & request.querystring("retforniopesel"))
IDFnew=clng("0" & request.querystring("IDFnew"))

if IDF=0 and IDFnew=0 then
	sql="SELECT IDFinanziaria FROM Finanziarie WHERE (IDAz=" & IDAz & ")"
	rs.open sql,conn
	if not rs.EOF then
		IDF=clng("0" & rs("IDFinanziaria"))
	else
		IDF=0
		IDFnew=1
	end if
	rs.close
end if
if request.form("confform")="mod" and trim(request.form("vfina"))<>"" then
	if IDF>0 then
		sql = "UPDATE Finanziarie SET Finanziarie.Finanziaria = '" & trim(replace(request.form("vfina"), "'", "''")) & "' WHERE (((Finanziarie.IDFinanziaria)=" & IDF & "))" 
		rs.open sql,conn
	else
		sql="SELECT IDFinanziaria FROM Finanziarie WHERE (Finanziaria= '"& trim(replace(request.form("vfina"), "'", "''")) &"') &"')"
		rs.open sql,conn
		if rs.EOF then
			rs.close
			if session("TypeDB")=0 then
				sql = "INSERT INTO Finanziarie (Finanziaria) VALUES('" & trim(replace(request.form("vfina"), "'", "''")) & "')"
			else
				sql = "INSERT INTO Finanziarie (Finanziaria, IDAz) VALUES('" & trim(replace(request.form("vfina"), "'", "''")) & "'," & IDAz & ")"
			end if
			rs.open sql,conn
			sql="SELECT MAX(IDFinanziaria) AS xIDB FROM Finanziarie "
			rs.open sql,conn
			IDF=clng("0" & rs("xIDB"))
			rs.close
			IDFnew=0
		else
			rs.close
			IDFnew=1
		end if
	end if
	
end if


xvfina=""
xvCC=""
xvTelefono =""
if IDF>0 and IDFnew=0 then
	sql="SELECT IDFinanziaria, Finanziaria FROM Finanziarie WHERE (IDFinanziaria = " & IDF & ")"
	rs.open sql,conn
	if not rs.EOF then
		xvfina=rs("Finanziaria")
		xvCC=""
		xvTelefono=""
	end if
	rs.close
end if

%>
<div style="position:absolute; left:160px; width:805px">
<img src="images/tit-base.gif" alt="carrello" width="792" height="60" border="0">
<div style="position:absolute; left:20px; width:150px; top:20px;text-align:center;color:#ffffff;font-family: Arial;font-size: 15px;">FINAZIARIE</div>
</div>

<div style="position:absolute; top:220px;left:0px; width:151px; height: 280px; border: 1px solid #666666;background-color: #cccccc;">

<div style="position:absolute; top:0px; left:0px; width: 150px; height: 40px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">Sel.Finanziaria
<% if IDFnew=0 then %>
<select size="1" name="vFina" onchange="location.href='index.asp?page=console&consoleact=9&IDF=' + this.value" style="font-family: Arial; font-size: 10px; color:#000000;">

	<%
	sql = "SELECT Finanziarie.IDFinanziaria, Finanziarie.Finanziaria FROM Finanziarie WHERE (IDAz=" & IDAz & ") ORDER BY Finanziarie.Finanziaria;"	
	rs.open sql,conn
	do while not rs.EOF
		%>
		<option value="<% response.write(rs("IDFinanziaria")) %>" <% if IDF = clng("0" & rs("IDFinanziaria")) then response.write("selected") end if %>><% response.write(rs("Finanziaria")) %></option>
		<%
        rs.movenext	
	loop
	rs.close
	%>
</select>
<%else%>
<font color="#FF0000"><br>Ins.Nuova finanziaria</font>
<%end if%>
</div>
<div id="anafinfis" style="position:absolute; top:0px; left:0px; width: 155px; height: 220px; display : <%if IDFnew=0 then response.write("block") else response.write("none") end if%>;">
	<div style="position:absolute; top:55px; left:10px; width: 120px;">e-mail<div style="position:absolute; top:15px; left:5px;"><font color="#CCFF99" size="1"><% response.write(xvCC) %></font></div></div>
	<div style="position:absolute; top:85px; left:10px; width: 120px;">Telefono<div style="position:absolute; top:15px; left:5px;"><font color="#CCFF99" size="1"><% response.write(xvTelefono ) %></font></div></div>
	<div class="tasto_base" style="top:120px; left:90px; width: 60px;"><a href="#" onclick="$('#anafinfis').css('display','none'); $('#anafinfor').css('display','block');">Modifica</a></div>
	<div class="tasto_base" style="top:150px; left:90px; width: 60px;"><a href="#" onclick="location.href='index.asp?page=console&consoleact=9&IDF=0&FRtipo=1&IDFnew=1'">New Banca</a></div>
	<%
	if mid(accesstxt,52,1)="0" then 
		%>
		<div style="position:absolute; top:120px; right:0px; width: 70px; height: 25px;"><div style="position:absolute; filter: alpha(opacity=60); -moz-opacity: 1.0; opacity: 1.0; background-color: #EEEEEE; top:6px; left:1px; width: 70px; height: 13px;"></div></div>
		<div style="position:absolute; top:150px; right:0px; width: 70px; height: 25px;"><div style="position:absolute; filter: alpha(opacity=60); -moz-opacity: 1.0; opacity: 1.0; background-color: #EEEEEE; top:6px; left:1px; width: 70px; height: 13px;"></div></div>
		<%
	end if
	%>
</div>
<div id="anafinfor" style="position:absolute; top:55px; left:0px; width: 155px; height: 220px; display : <%if IDFnew=1 then response.write("block") else response.write("none") end if%>;">
	<form method="POST" id="formFRfat" action="index.asp?page=console&consoleact=9&IDF=<% response.write(IDf) %>&FRtipo=1&IDFnew=<% response.write(IDFnew) %>" style="font-family: Arial; font-size: 10px">
	<div id="divvfina" style="position:absolute; top:0px; left:5px; width: 90px; height: 12px;">Nome Finanziaria<div style="position:absolute; top:15px; left:0px;">
		<input type="text" id="vfina" name="vfina" size="25" maxlength="20" style="padding:0; font-size: 10px; font-family: Arial; height:12;" value="<% response.write(xvfina) %>"></div></div>
	<div id="divvcc" style="position:absolute; top:35px; left:5px; width: 100px; height: 12px;">e-mail<div style="position:absolute; top:15px; left:0px;">
		<input type="text" id="vcc" name="vcc" size="15" style="padding:0; font-size: 10px; font-family: Arial; height:12;" value="<% response.write(xvcc) %>"></div></div>
	<div id="divvtelefono" style="position:absolute; top:70px; left:5px; width: 70px; height: 12px;">telefono<div style="position:absolute; top:15px; left:0px;">
		<input type="text" id="vTelefono" name="vTelefono" size="15" style="padding:0; font-size: 10px; font-family: Arial; height:12;" value="<% response.write(xvTelefono) %>"></div></div>
	<input type="hidden" id="confform" name="confform" value="mod">

	<div class="tasto_base" style="top:150px; left:90px; width: 60px;"><a href="#" onclick="$('#formFRfat').submit();">Salva</a></div>
	</form>
</div>

</div>

<div style="position:absolute; top:60px;left:160px; width:805px;">
<div style="position:absolute; top:0px; left:0px; width: 805px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">Articoli magazzino</div>
<div id="grid_tabdaav" style="position:absolute; overflow: auto; top:20px; left:0px; width: 805px; height: 470px;border: 1px solid #666666;">
	<table border="1" width="785" id="tabdaav" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#000000; border-left-style:solid; border-bottom-style:solid; padding-left:1px; padding-right:1px">
		<tr class="grid_tr">
    		<td width="50" height="15" style="font-family: arial; font-size: 10px;text-align:center;">Data</td>
    		<td nowrap width="200" height="15" style="font-family: arial; font-size: 10px;text-align:center;">Interstatario</td>
    		<td width="50" height="15" style="font-family: arial; font-size: 10px;text-align:center;">Importo</td>
    		<td width="20" height="15" style="font-family: arial; font-size: 10px;text-align:center;">Rate</td>
    		<td width="40" height="15" style="font-family: arial; font-size: 10px;text-align:center;">Stato</td>
    		<td height="15" style="font-family: arial; font-size: 10px;text-align:center;">Note</td>
      	</tr>
	<%
	if IDF>0 then
	sql = "SELECT Finanziamenti.IDFinanziamento, Finanziamenti.Data, Anagrafico.Cognome, Anagrafico.nome, Anagrafico.Rivendi, Finanziamenti.Importo, Finanziamenti.Rate, Finanziamenti.Ok, Finanziamenti.Operazione, Finanziamenti.Note, Finanziamenti.IDFinanziaria FROM Anagrafico INNER JOIN Finanziamenti ON Anagrafico.IDClienti = Finanziamenti.IDCliente WHERE (((Finanziamenti.IDFinanziaria)=" & IDF & ")) ORDER BY Finanziamenti.Data;"

  	'response.write(sql)
  	rs.open sql,conn
  	rigg=0
	TotDare=0
    TotAvere=0
    TotAvere2=0

	do while not rs.EOF
		xvoperazione=cint(rs("Operazione"))
   		%>
		<tr class="rig_mini <%
		if retforniIDsel=clng("0" & rs("IDFinanziamento")) then
			response.write(" rig_minisel")
		end if
  		%>" id="b<%response.write(rigg )%>" onclick=" $('#FRopera').css('display','block'); $('#disaFR').css('display','block'); FRopera.location.href='Inconsolefinasub1.asp?IDF=<% response.write(IDF) %>&IDsel=<% response.write(rs("IDFinanziamento")) %>';" >
  			<a  href="#">
    		<td width="50" height="15" style="font-family: arial; font-size: 10px;text-align:left;"><% response.write(rs("Data")) %></td>
    		<td nowrap width="200" height="15" style="font-family: arial; font-size: 10px;text-align:left;"><% response.write(rs("Cognome") & " " & rs("Nome") & rs("Rivendi")) %></td>
    		<td width="50" height="15" style="font-family: arial; font-size: 10px;text-align:left;"><% response.write(Formatnumber(rs("Importo"),2)) %></td>
    		<td width="20" height="15" style="font-family: arial; font-size: 10px;text-align:center;"><% response.write(rs("Rate")) %></td>
    		<td width="40" height="15" style="font-family: arial; font-size: 10px;text-align:center;"><% if xvoperazione=0 then response.write("Richiesto") else if xvoperazione=1 then response.write("Pagato") else response.write("Annullato") end if end if %></td>
    		<td nowrap  height="15" style="font-family: arial; font-size: 10px;text-align:left;"><% response.write(rs("Note")) %></td>
			</a>
      	</tr>
      	<%
      	rigg=rigg+1
      '	totdare=totdare + rs("Dare")
      '	totavere=totavere + rs("Avere")
      	rs.movenext
	loop
	rs.close
	end if
	%>
	</table>
</div>
</div>
<div id="disaFR" style="display:none; position:absolute; filter: alpha(opacity=50); -moz-opacity: 0.5; opacity: 0.5; background-color: #EEEEEE; top:60px; left:160px; width: 805px; height: 615px"></div>
<div id="FRopera" style="position:absolute; display :none; top:100px; left:500px; width:400px; height:400px;">
	<iframe name="FRopera" width="100%" height="100%" src="Inconsolefinasub1.asp" scrolling="no"></iframe></div>
