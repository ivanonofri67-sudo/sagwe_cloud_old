<!doctype html>
<html>
<head>
	<link rel="stylesheet" type="text/css" href="css/style2012.css">

<script src="http://code.jquery.com/jquery-latest.js"></script>
 
</head>
 
<script language=javascript>xvmodi=0;</script>

<body>
<%
Function DateForSQL(data)
  DateForSQL = Year(data)&right("00" & Month(data),2)&right("00" & Day(data),2)
End Function

IDAz=session("IDAz")
conn=session("conn")
Set rs = Server.CreateObject("ADODB.Recordset")
Set rs2 = Server.CreateObject("ADODB.Recordset")
IDF=clng("0" & request.querystring("IDF"))
IDSel=clng("0" & request.querystring("IDSel"))

if request.form("confform")="mod" then
	xvrate=cint(request.form("vrate"))
	if xvrate<1 then
		xvrate=0
	end if
	
		sql="UPDATE Finanziamenti SET Finanziamenti.Operazione= " & request.form("voperazione") & ",Finanziamenti.rate= " & xvrate & ",Finanziamenti.note= '" & trim(replace(request.form("vnote"), "'", "''")) & "' WHERE (((Finanziamenti.IDFinanziamento)=" & IDsel & "));"
	rs.open sql,conn
	%>
	<script language=javascript>xvmodi=1;</script>
	<%
end if

sql="SELECT Finanziamenti.IDFinanziamento, Anagrafico.IDClienti, Finanziamenti.Data, Finanziamenti.Importo, Finanziamenti.Rate, Finanziamenti.Note, Finanziamenti.Ok, Finanziamenti.Operazione, Finanziamenti.IDFinanziaria, Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.Rivendi FROM Finanziamenti INNER JOIN Anagrafico ON Finanziamenti.IDCliente = Anagrafico.IDClienti WHERE (Finanziamenti.IDFinanziamento = " & IDSel & ")"
'response.write(conn)
rs.open sql,conn
if not rs.EOF then
	xvdata=rs("Data")
	xvnome=rs("Cognome") & " " & rs("Nome") & rs("Rivendi")
	xvimporto=csng(rs("Importo"))
	xvoperazione=cint("0" & rs("Operazione"))
	xvrate=cint("0" & rs("Rate"))
	xvnote=rs("Note")
end if
rs.close
%>
<div id="grid_daav" style="position:absolute; top:0px; left:0px; width: 398px; height: 398px">	
<form method="POST" id="formfinasub" action="Inconsolefinasub1.asp?IDF=<% response.write(IDF) %>&IDsel=<% response.write(IDsel) %>">

	<div style="position:absolute; top:15px; left:15px; width: 370px; height: 55px;border : 1px solid #000000;background-color: #cccccc;">
		<div style="position:absolute; top:-5px; left:5px; width: 100px; height: 15px;font-size: 10px; background:#313030; text-align: center">Finanziamento</div>
		<div style="position:absolute; top:10px; left:2px;width: 70px; font-size: 1em;">Data richiesta</div>
		<div style="position:absolute; top:10px; left:70px;width: 100px; font-size: 1em; color : #CCFF99;"><% response.write(xvdata) %></div>
		<div style="position:absolute; top:25px; left:2px;width: 70px; font-size: 1em;">Cliente</div>
		<div style="position:absolute; top:25px; left:70px;width: 100px; font-size: 1em; color : #CCFF99;"><% response.write(xvnome) %></div>
		<div style="position:absolute; top:40px; left:2px;width: 70px; font-size: 1em;">Importo</div>
		<div style="position:absolute; top:40px; left:70px;width: 100px; font-size: 1em; color : #CCFF99;"><% response.write(Formatnumber(xvimporto,2)) %></div>
	</div>
	
	<div style="position:absolute; top:85px; left:15px; width: 370px; height: 90px;border : 1px solid #000000;background-color: #cccccc;">
		<div style="position:absolute; top:-5px; left:5px; width: 100px; height: 15px;font-size: 10px; background:#313030; text-align: center">Stato finanziamento</div>
		<div style="position:absolute; top:10px; left:2px;width: 70px; font-size: 1em;">Stato</div>
		<div style="position:absolute; top:10px; left:70px;width: 100px; font-size: 1em;">
			<select size="1" name="voperazione" style="font-size: 10px; font-family: Arial">
				<option value="0" <% if xvoperazione=0 then response.write("selected") end if %>>Richiesto</option>
				<option value="1" <% if xvoperazione=1 then response.write("selected") end if %>>Pagato</option>
				<option value="2" <% if xvoperazione=2 then response.write("selected") end if %>>Annullato</option>
			</select>
		</div>
		<div style="position:absolute; top:30px; left:2px;width: 70px; font-size: 1em;">Rate</div>
			<div style="position:absolute; top:30px; left:70px;width: 100px; font-size: 1em; color : #CCFF99;"><input class="numeric" type="text" name="vrate" id="vrate" size="3" style="font-size: 1em; font-family: Arial" value="<% response.write(xvrate) %>" ></div>
		<div style="position:absolute; top:45px; left:2px;width: 70px; font-size: 1em;">Note</div>
			<div style="position:absolute; top:60px; left:2px;width: 100px; font-size: 1em; color : #CCFF99;"><input type="text" name="vnote" id="vnote" size="60" style="font-size: 1em; font-family: Arial" value="<% response.write(xvnote) %>" ></div>
	</div>
	<input type="hidden" id="confform" name="confform" value="mod">

<div class="tasto_base" style="position:absolute; top:190px; left:300px; width: 60px; "><a href="#" onclick="$('#formfinasub').submit();">Conf. modifiche</a></div>
<div class="tasto_base" style="position:absolute; top:220px; left:300px; width: 60px;"><a href="#" onclick="if (xvmodi==0) {$('#FRopera', parent.document).css('display','none'); $('#disaFR',parent.document).css('display','none');} else { top.location='index.asp?page=INfina';};">Chiudi finestra</a></div>
</form>
</div>


</body>

</html>
