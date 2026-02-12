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

'newins=request.querystring("newins")
'velemento=request.querystring("velemento")
'vcodicemod=request.querystring("vcodicemod")
'vnocod=request.querystring("vnocod")
'memvidtipo=request.querystring("memvidtipo")
'memvidmarca=request.querystring("memvidmarca")

IDD=clng("0" & request.querystring("IDD"))
if FRtipo="genere" then
	vidtipo=clng("0" & request.form("vidtipo"))
	if vidtipo>0 and vidtipo<1000000 then
		vtipo=trim(replace(request.form("vtipo"), "'", "''"))
		if vtipo<>"" then
			sql = "UPDATE FatGenere SET FatGenere.Genere = '" & vtipo & "' WHERE (((FatGenere.IdFatGenere)=" & vidtipo & "));"
			rs.open sql,conn
			'response.write(sql)
		end if
		memvidtipo=vidtipo
	end if
	if vidtipo=1000000 then
		vtipo=trim(replace(request.form("vtipo"), "'", "''"))
		if vtipo<>"" then
			sql="INSERT INTO FatGenere ( Genere , IDAz ) VALUES ('" & vtipo & "'," & IDAz  & ");"
			'response.write(sql)
			rs.open sql,conn
			sql = "SELECT Max(FatGenere.IdFatGenere) AS MMax FROM FatGenere;"
			rs.open sql,conn
			vidtipo =rs("MMax")
			rs.close
		end if
		memvidtipo=vidtipo
	end if

%>

<div style="position:absolute; overflow: auto; top:0px; left:0px; width: 260px; height: 110px; background-color: #cccccc; ">

	<table border="1" width="240" id="tabdaav" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#000000; border-left-style:solid; border-bottom-style:solid; padding-left:1px; padding-right:1px">
	<%
		sql = "SELECT IdFatGenere, Genere FROM FatGenere WHERE (IDAz=" & IDAz & ")"
		rs.open sql,conn
	  	rigg=0
		do while not rs.EOF
			%>
		<tr><form method="POST" id="forminsartisub<% response.write(clng("0" & rs("IdFatGenere"))) %>" action="Inconsolefornigenere.asp?IDD=<% response.write(IDD) %>&FRtipo=genere"> 
   		<td height="15"><input type="text" id="vtipo" name="vtipo" size="40" maxlength="50" style="padding:0; font-size: 10px; font-family: Arial; height:14px;" value="<% response.write(trim(rs("Genere"))) %>"></td>
    		<td width="5"><img border="0" style="cursor: pointer;" src="images/ICedit.gif" width="14" height="14" onclick="$('#forminsartisub<% response.write(clng("0" & rs("IdFatGenere"))) %>').submit();" ></td>
    		<td width="5"><img border="0" style="cursor: pointer;" src="images/ICdel.gif" width="14" height="14" onclick="$('#forminsartisub<% response.write(clng("0" & rs("IdFatGenere"))) %>').submit();" ></td>
			<input type="hidden" id="vidtipo" name="vidtipo" size="15" value="<% response.write(clng("0" & rs("IdFatGenere"))) %>">
			</form>
      	</tr>
	      	<%
	      	rigg=rigg+1
	      	rs.movenext
		loop
		rs.close
		 %>
		<tr><form method="POST" id="forminsartisubx" action="Inconsolefornigenere.asp?IDD=<% response.write(IDD) %>&FRtipo=genere"> 
   		<td height="15"><input type="text" id="vtipo" name="vtipo" size="40" maxlength="50" style="padding:0; font-size: 10px; font-family: Arial; height:14px; " value=""></td>
    		<td width="10" colspan="2" valign="top" ><div class="tasto_base" style="width: 30px;"><a href="#" onclick="$('#forminsartisubx').submit();">new</a></div></td>
			<input type="hidden" style="cursor: pointer;" id="vidtipo" name="vidtipo" size="15" value="1000000">
			</form>
      	</tr>

	</table>
	</div>
	<div class="tasto_base" style="top:0px; left:265px; width: 60px; height: 30px;"><a href="#" onclick="parent.location='index.asp?page=console&consoleact=4&IDD=<% response.write(IDD) %>&actana=3'">Esci da gestione</a></div>
	

	<%
end if
%>