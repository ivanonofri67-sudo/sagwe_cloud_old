<!doctype html>
<html>
<head>
	<link rel="stylesheet" type="text/css" href="css/style2012.css">

<script src="http://code.jquery.com/jquery-latest.js"></script>
 
</head>
<body style="background-color: #cccccc;">
<%
Function DateForSQL(data)
  DateForSQL = Year(data)&right("00" & Month(data),2)&right("00" & Day(data),2)
End Function

IDAz=session("IDAz")
conn=session("conn")
Set rs = Server.CreateObject("ADODB.Recordset")
Set rs2 = Server.CreateObject("ADODB.Recordset")

FRtipo=request.querystring("FRtipo")
newins=request.querystring("newins")
velemento=request.querystring("velemento")
vcodicemod=request.querystring("vcodicemod")
vnocod=request.querystring("vnocod")
memvidtipo=request.querystring("memvidtipo")
memvidmarca=request.querystring("memvidmarca")
IDFat=clng("0" & request.querystring("IDFat"))
if FRtipo="tipo" then

	vidtipo=clng("0" & request.form("vidtipo"))
	if vidtipo>0 and vidtipo<1000000 then
		vtipo=trim(replace(request.form("vtipo"), "'", "''"))
		if vtipo<>"" then
			sql = "UPDATE Tipo SET Tipo.TIPO = '" & vtipo & "' WHERE (((Tipo.IDTipo)=" & vidtipo & "));"
			rs.open sql,conn
		end if
		memvidtipo=vidtipo
	end if
	if vidtipo=1000000 then
		vtipo=trim(replace(request.form("vtipo"), "'", "''"))
		if vtipo<>"" then
			if session("TypeDB")=0 then
				sql="INSERT INTO Tipo ( TIPO ) VALUES ('" & vtipo & "');"
			else
				sql="INSERT INTO Tipo ( TIPO, IDAz ) VALUES ('" & vtipo & "'," & IDAz  & ");"
			end if
			'response.write(sql)
			rs.open sql,conn
			sql = "SELECT Max(Tipo.IDTipo) AS MMax FROM Tipo;"
			rs.open sql,conn
			vidtipo =rs("MMax")
			rs.close
		end if
		memvidtipo=vidtipo
	end if
	%>
	<div style="position:absolute; overflow: auto; top:0px; left:0px; width: 260px; height: 160px; background-color: #cccccc; ">

	<table border="1" width="240" id="tabdaav" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#000000; border-left-style:solid; border-bottom-style:solid; padding-left:1px; padding-right:1px">
	<%
		sql="SELECT Tipo.IDTIPO, Tipo.TIPO FROM Tipo WHERE (IDAz=" & IDAz & ")" 
		rs.open sql,conn
	  	rigg=0
		do while not rs.EOF
			%>
		<tr><form method="POST" id="forminsartisub" action="InconsoleforniFRoperaFRinsartisub.asp?newins=<% response.write(newins) %>&IDFat=<% response.write(IDFat) %>&velemento=<% response.write(velemento) %>&vcodicemod=<% response.write(vcodicemod) %>&vnocod=<% response.write(vnocod) %>&memvidtipo=<% response.write(memvidmarca) %>&FRtipo=tipo"> 
   		<td height="15"><input type="text" id="vtipo" name="vtipo" size="40" maxlength="50" style="padding:0; font-size: 7pt; font-family: Arial; height:14;" value="<% response.write(trim(rs("TIPO"))) %>"></td>
    		<td width="5"><img border="0" style="cursor: pointer;" src="images/ICedit.gif" width="14" height="14" onclick="$('#forminsartisub').submit();" ></td>
    		<td width="5"><img border="0" style="cursor: pointer;" src="images/ICdel.gif" width="14" height="14" onclick="$('#forminsartisub').submit();" ></td>
			<input type="hidden" id="vidtipo" name="vidtipo" size="15" value="<% response.write(clng("0" & rs("IDTIPO"))) %>">
			</form>
      	</tr>
	      	<%
	      	rigg=rigg+1
	      	rs.movenext
		loop
		rs.close
		 %>
		<tr><form method="POST" id="forminsartisub2" action="InconsoleforniFRoperaFRinsartisub.asp?newins=<% response.write(newins) %>&IDFat=<% response.write(IDFat) %>&velemento=<% response.write(velemento) %>&vcodicemod=<% response.write(vcodicemod) %>&vnocod=<% response.write(vnocod) %>&memvidtipo=<% response.write(memvidmarca) %>&FRtipo=tipo"> 
   		<td height="15"><input type="text" id="vtipo" name="vtipo" size="40" maxlength="50" style="padding:0; font-size: 7pt; font-family: Arial; height:14; " value=""></td>
    		<td width="10" colspan="2" valign="top" ><div class="tasto_base" style="width: 30px;"><a href="#" onclick="$('#forminsartisub2').submit();">new</a></div></td>
			<input type="hidden" style="cursor: pointer;" id="vidtipo" name="vidtipo" size="15" value="1000000">
			</form>
      	</tr>

	</table>
	</div>
	<div class="tasto_base" style="top:0px; left:265px; width: 60px; height: 30px;"><a href="#" onclick="parent.location='InconsoleforniFRoperaFRinsarti.asp?newins=<% response.write(newins) %>&IDFat=<% response.write(IDFat) %>&velemento=<% response.write(velemento) %>&vcodicemod=<% response.write(vcodicemod) %>&vnocod=<% response.write(vnocod) %>&memvidtipo=<% response.write(memvidtipo) %>&memvidmarca=<% response.write(memvidmarca) %>'">Esci da gestione</a></div>

<%else
	vidmarca=clng("0" & request.form("vidmarca"))
	if vidmarca>0 and vidmarca<1000000 then
		vmarca=trim(replace(request.form("vmarca"), "'", "''"))
		if vmarca<>"" then
			sql = "UPDATE marca SET marca.marca = '" & vmarca & "' WHERE (((marca.IDmarca)=" & vidmarca & "));"
			rs.open sql,conn
		end if
		memvidmarca=vidmarca
	end if
	if vidmarca=1000000 then
		vmarca=trim(replace(request.form("vmarca"), "'", "''"))
		if vmarca<>"" then
			if session("TypeDB")=0 then
				sql="INSERT INTO marca ( marca ) VALUES ('" & vmarca & "');"
			else
				sql="INSERT INTO marca ( marca, IDAz ) VALUES ('" & vmarca & "'," & IDAz  & ");"
			end if
			'response.write(sql)
			rs.open sql,conn
			sql = "SELECT Max(marca.IDmarca) AS MMax FROM marca;"
			rs.open sql,conn
			vidmarca =rs("MMax")
			rs.close
		end if
		memvidmarca=vidmarca
	end if
	%>
	<div style="position:absolute; overflow: auto; top:0px; left:0px; width: 260px; height: 160px; ">

	<table border="1" width="240" id="tabdaav" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#FFFFFF; border-left-style:solid; border-bottom-style:solid; padding-left:1px; padding-right:1px">
	<%
		sql="SELECT marca.IDmarca, marca.marca FROM marca WHERE (IDAz=" & IDAz & ")"  
		rs.open sql,conn
	  	rigg=0
		do while not rs.EOF
			%>
		<tr><form method="POST" id="forminsartisub3"action="InconsoleforniFRoperaFRinsartisub.asp?newins=<% response.write(newins) %>&IDFat=<% response.write(IDFat) %>&velemento=<% response.write(velemento) %>&vcodicemod=<% response.write(vcodicemod) %>&vnocod=<% response.write(vnocod) %>&memvidtipo=<% response.write(memvidtipo) %>&FRtipo=marca"> 
   		<td height="15"><input type="text" id="vmarca" name="vmarca" size="40" maxlength="50" style="padding:0; font-size: 7pt; font-family: Arial; height:14;" value="<% response.write(trim(rs("marca"))) %>"></td>
    		<td width="5"><img border="0" style="cursor: pointer;" src="images/ICedit.gif" width="14" height="14" onclick="$('#forminsartisub3').submit();" ></td>
    		<td width="5"><img border="0" style="cursor: pointer;" src="images/ICdel.gif" width="14" height="14" onclick="$('#forminsartisub3').submit();" ></td>
			<input type="hidden" id="vidmarca" name="vidmarca" size="15" value="<% response.write(clng("0" & rs("IDmarca"))) %>">
			</form>
      	</tr>
	      	<%
	      	rigg=rigg+1
	      	rs.movenext
		loop
		rs.close
		 %>
		<tr><form method="POST" id="forminsartisub4"action="InconsoleforniFRoperaFRinsartisub.asp?newins=<% response.write(newins) %>&IDFat=<% response.write(IDFat) %>&velemento=<% response.write(velemento) %>&vcodicemod=<% response.write(vcodicemod) %>&vnocod=<% response.write(vnocod) %>&memvidtipo=<% response.write(memvidtipo) %>&FRtipo=marca"> 
   		<td height="15"><input type="text" id="vmarca" name="vmarca" size="40" maxlength="50" style="padding:0; font-size: 7pt; font-family: Arial; height:14; " value=""></td>
    		<td width="10" colspan="2" valign="top" ><div class="tasto_base" style="width: 30px;"><a href="#" onclick="$('#forminsartisub4').submit();">new</a></div></td>
			<input type="hidden" style="cursor: pointer;" id="vidmarca" name="vidmarca" size="15" value="1000000">
			</form>
      	</tr>

	</table>
	</div>
	<div class="tasto_base" style="top:0px; left:265px; width: 60px; height: 30px;"><a href="#" onclick="parent.location='InconsoleforniFRoperaFRinsarti.asp?newins=<% response.write(newins) %>&IDFat=<% response.write(IDFat) %>&velemento=<% response.write(velemento) %>&vcodicemod=<% response.write(vcodicemod) %>&vnocod=<% response.write(vnocod) %>&memvidtipo=<% response.write(memvidtipo) %>&memvidmarca=<% response.write(memvidmarca) %>'">Esci da gestione</a></div>

<%end if%>

</body>

</html>
