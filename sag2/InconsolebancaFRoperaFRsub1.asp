<!doctype html>
<html>
<head>
	<link rel="stylesheet" type="text/css" href="css/style2012.css">

<script src="http://code.jquery.com/jquery-latest.js"></script>
 
</head>
 
<script language=javascript>
idmem = "";	
dispdaav=1;
function overtr(oj, act) {
 	if (idmem !== oj) {
		 if (act == 1) { $("#" +oj).css("background","#626161")};	
		 if (act == 2) { $("#" +oj).css("background","#313030")};	
 	};
 	if (act==3) {
 		if (idmem !== "") {
 			$("#" + idmem).css("background","#313030");
 		};
 		$("#" + oj).css("background","#336600");
 		idmem=oj;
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

FRTipo=clng("0" & request.querystring("FRTipo"))
act=clng("0" & request.querystring("act"))
IDSel=clng("0" & request.querystring("IDSel"))
IDSel2=clng("0" & request.querystring("IDSel2"))
IDB=clng("0" & request.querystring("IDB"))
piu=clng("0" & request.querystring("piu"))
frope=clng("0" & request.querystring("frope"))

if FRTipo=0 then
	if piu>0 then
		sql = "UPDATE DaAv SET DaAv.IDCesBan = " & IDSel & " WHERE (((DaAv.IDDaAv)=" & piu & "));"
		rs.open sql,conn
			%>
			<script language=javascript>parent.location.href='InconsolebancaFRopera.asp?IDB=<% response.write(IDB) %>&opesel=<% response.write(frope) %>&IDsel=<% response.write(IDsel) %>&FRtipo=1'</script>
			<%
		
	end if

	if frope = 7 Then
		sql = "SELECT DaAv.IDDaAv, Anagrafico.Cognome ,Anagrafico.Nome,Anagrafico.Rivendi, DaAv.Data, DaAv.operazione, DaAv.numero, DaAv.Descrizione, DaAv.Avere AS Importo, DaAv.[Data Scadenza], DaAv.[Banca Appoggio], DaAv.Firmatario, DaAv.Ced "
		sql = sql & "FROM DaAv INNER JOIN Anagrafico ON DaAv.IDCliente = Anagrafico.IDClienti "
		sql = sql & "WHERE (((DaAv.Ced) Is Null Or (DaAv.Ced)='') AND ((DaAv.IDCesBan) Is Null Or (DaAv.IDCesBan)=0) AND ((DaAv.Operazione) =7) AND ((DaAv.IDCesDit) Is Null Or (DaAv.IDCesDit)=0) and (DaAv.IDAz=" & IDAz & ")) "
		sql = sql & "ORDER BY DaAv.[Data],Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.Rivendi;"	
	ElseIf frope  = 12 Or frope = 18 Then
		sql = "SELECT DaAv.IDDaAv, Anagrafico.Cognome ,Anagrafico.Nome,Anagrafico.Rivendi, DaAv.Data, DaAv.operazione, DaAv.numero, DaAv.Descrizione, DaAv.Avere AS Importo, DaAv.[Data Scadenza], DaAv.[Banca Appoggio], DaAv.Firmatario, DaAv.Ced "
		sql = sql & "FROM DaAv INNER JOIN Anagrafico ON DaAv.IDCliente = Anagrafico.IDClienti "
		sql = sql & "WHERE (((DaAv.Ced) Is Null Or (DaAv.Ced)='') AND ((DaAv.IDCesBan) Is Null Or (DaAv.IDCesBan)=0) AND ((DaAv.Operazione) =" & frope  & ") AND ((DaAv.IDCesDit) Is Null Or (DaAv.IDCesDit)=0) and (DaAv.IDAz=" & IDAz & ")) "
		sql = sql & "ORDER BY DaAv.[Data],Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.Rivendi;"
	Else
		sql = "SELECT DaAv.IDDaAv, Anagrafico.Cognome ,Anagrafico.Nome,Anagrafico.Rivendi, DaAv.Data, DaAv.operazione, DaAv.numero, DaAv.Descrizione, DaAv.Avere AS Importo, DaAv.[Data Scadenza], DaAv.[Banca Appoggio], DaAv.Firmatario, DaAv.Ced "
		sql = sql & "FROM DaAv INNER JOIN Anagrafico ON DaAv.IDCliente = Anagrafico.IDClienti "
		sql = sql & "WHERE (((DaAv.Ced) Is Null Or (DaAv.Ced)='') AND ((DaAv.IDCesBan) Is Null Or (DaAv.IDCesBan)=0) AND ((DaAv.Operazione) Between 3 And 6) AND ((DaAv.IDCesDit) Is Null Or (DaAv.IDCesDit)=0) and (DaAv.IDAz=" & IDAz & ")) "
		sql = sql & "ORDER BY DaAv.[Data Scadenza],Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.Rivendi ;"
	
	End If
	%>
	<div style="position:absolute; top:0px; left:0px; width: 320px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">Effetti disponibili in portafolio</div>
	<%
else
	if piu>0 then
		sql = "UPDATE DaAv SET DaAv.IDCesBan = 0 WHERE (((DaAv.IDDaAv)=" & piu & "));"
		rs.open sql,conn
			%>
			<script language=javascript>parent.location.href='InconsolebancaFRopera.asp?IDB=<% response.write(IDB) %>&opesel=<% response.write(frope) %>&IDsel=<% response.write(IDsel) %>&FRtipo=1'</script>
			<%
		
	end if

	if frope = 7 Then
		sql = "SELECT DaAv.IDDaAv, Anagrafico.Cognome ,Anagrafico.Nome,Anagrafico.Rivendi, DaAv.Data, DaAv.operazione, DaAv.numero, DaAv.Descrizione, DaAv.Avere AS Importo, DaAv.[Data Scadenza], DaAv.[Banca Appoggio], DaAv.Firmatario, DaAv.IDCesBan "
		sql = sql & "FROM DaAv INNER JOIN Anagrafico ON DaAv.IDCliente = Anagrafico.IDClienti "
		sql = sql & "WHERE (((DaAv.IDCesBan)=" & IDSel & ") AND ((DaAv.IDCesDit)=0 Or (DaAv.IDCesDit) Is Null) AND ((DaAv.Operazione) =7) AND ((DaAv.Ced) Is Null Or (DaAv.Ced)='') and (DaAv.IDAz=" & IDAz & ")) "
		sql = sql & "ORDER BY DaAv.[Data],Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.Rivendi;"
	
	ElseIf frope  = 12 Or frope = 18 Then
		sql = "SELECT DaAv.IDDaAv, Anagrafico.Cognome ,Anagrafico.Nome,Anagrafico.Rivendi, DaAv.Data, DaAv.operazione, DaAv.numero, DaAv.Descrizione, DaAv.Avere AS Importo, DaAv.[Data Scadenza], DaAv.[Banca Appoggio], DaAv.Firmatario, DaAv.IDCesBan "
		sql = sql & "FROM DaAv INNER JOIN Anagrafico ON DaAv.IDCliente = Anagrafico.IDClienti "
		sql = sql & "WHERE (((DaAv.IDCesBan)=" & IDSel & ") AND ((DaAv.IDCesDit)=0 Or (DaAv.IDCesDit) Is Null) AND ((DaAv.Operazione) =" & frope   & ") AND ((DaAv.Ced) Is Null Or (DaAv.Ced)='') and (DaAv.IDAz=" & IDAz & ")) "
		sql = sql & "ORDER BY DaAv.[Data],Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.Rivendi;"
	Else
		sql = "SELECT DaAv.IDDaAv, Anagrafico.Cognome ,Anagrafico.Nome,Anagrafico.Rivendi, DaAv.Data, DaAv.operazione, DaAv.numero, DaAv.Descrizione, DaAv.Avere AS Importo, DaAv.[Data Scadenza], DaAv.[Banca Appoggio], DaAv.Firmatario, DaAv.IDCesBan "
		sql = sql & "FROM DaAv INNER JOIN Anagrafico ON DaAv.IDCliente = Anagrafico.IDClienti "
		sql = sql & "WHERE (((DaAv.IDCesBan)=" & IDSel & ") AND ((DaAv.IDCesDit)=0 Or (DaAv.IDCesDit) Is Null) AND ((DaAv.Operazione) Between 3 And 6) AND ((DaAv.Ced) Is Null Or (DaAv.Ced)='') and (DaAv.IDAz=" & IDAz & ")) "
		sql = sql & "ORDER BY DaAv.[Data Scadenza],Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.Rivendi ;"
	End If
	%>
	<div style="position:absolute; top:0px; left:0px; width: 320px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">Effetti allegati all'operazione</div>
	<%
end if
'response.write(sql)
rs.open sql,conn



%>
<div id="grid_tabbansub1" style="position:absolute; overflow: auto; top:25px; left:0px; width: 320px; height: 140px;">
	<table border="1" width="300px" id="tabPrNoV1" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#000000; border-left-style:solid; border-bottom-style:solid; padding-left:1px; padding-right:1px">
	<%
	tot=0
	rigg =1
	do while not rs.EOF
    tot = tot + rs("Importo")
    vOperazione=rs("operazione")
    txtTipo="ope=" & vOperazione
	Select Case vOperazione
		Case 2
			txtTipo="Contanti"
		Case 3
			txtTipo="Ass.n°" & rs("numero")			
		Case 4
			txtTipo="Eff.n°" & rs("numero")
		Case 5
			txtTipo="Cambiali"
		Case 6
			txtTipo="Tratte"
		Case 7
			txtTipo="Pos"
		Case 12
			txtTipo="Ri.Ba."
		Case 18
			txtTipo="Bonifico"			
		End Select
	%>
		<tr class="rig_mini" <%	response.write("id=""d" & rigg & """ ")	%> >
				<a href="InconsolebancaFRoperaFRsub1.asp?IDB=<% response.write(IDB) %>&IDsel2=<% response.write(rs("IDDaAv")) %>&IDsel=<% response.write(IDsel) %>&frope=<% response.write(frope) %>&FRTipo=<% response.write(FRTipo) %>">
				<td width="80%"><% response.write(txtTipo) %></td>
				<td width="10%"><% response.write(rs("Data")) %></td>
				<td width="10%"><% response.write(Formatnumber(rs("Importo"),2)) %></td>
				</a>
				<td width="100%" style="text-align:right;">
				<% 
				if FRTipo=0 then
					if plu<>3 then 
					%>
    				<INPUT TYPE="button" style="cursor: pointer;" VALUE="+" onClick="document.location='InconsolebancaFRoperaFRsub1.asp?piu=<% response.write(rs("IDDaAv")) %>&IDB=<% response.write(IDB) %>&IDsel=<% response.write(IDsel) %>&IDsel2=<% response.write(IDsel2) %>&frope=<% response.write(frope) %>&FRTipo=<% response.write(FRTipo) %>,&ooo=2'" style="font-size: 10px; width: 20; height:15; text-align:center">
    				<% 
    				end if
    			else
    				%>
	    			<INPUT TYPE="button" style="cursor: pointer;" VALUE="-" onClick="document.location='InconsolebancaFRoperaFRsub1.asp?piu=<% response.write(rs("IDDaAv")) %>&IDB=<% response.write(IDB) %>&IDsel=<% response.write(IDsel) %>&IDsel2=<% response.write(IDsel2) %>&frope=<% response.write(frope) %>&FRTipo=<% response.write(FRTipo) %>'" style="font-size: 10px; width: 20; height:15; text-align:center"></td>
				
    				<%
    			end if
    			%>
    			</td>
		</tr>
		<%
		if clng("0" & rs("IDDaAv"))=IDsel2 then
		%>
		<tr>
			<td colspan="4">
			<table border="0" cellpadding="0" style="border-collapse: collapse; font-family:Arial; font-size:0.8em; color:#FFFFFF" width="100%" id="table3">
				<tr>
					<td width="5%" style="border-right-style: solid; border-right-width: 1px">&nbsp;</td>
					<td style="border-left-style:solid; border-left-width:1px; border-top-style:solid; border-top-width:1px; border-bottom-style:solid; border-bottom-width:1px">
					<% response.write(rs("Cognome") & " " & rs("Nome") & rs("rivendi")) %></td>
					<td style="border-right-style:solid; border-right-width:1px; border-top-style:solid; border-top-width:1px; border-bottom-style:solid; border-bottom-width:1px">
					<% response.write(rs("Firmatario")) %></td>
				</tr>
				<tr>
					<td width="5%" style="border-right-style: solid; border-right-width: 1px">&nbsp;</td>
					<td style="border-style: solid; border-width: 1px">
					<% response.write(rs("Descrizione")) %></td>
					<td style="border-left-style: solid; border-left-width: 1px; border-top-style:solid; border-top-width:1px">
					<% response.write(rs("Banca Appoggio")) %></td>
				</tr>
				<tr>
					<td width="5%" style="border-right-style: solid; border-right-width: 1px">&nbsp;</td>
					<td style="border-style: solid; border-width: 1px">
					scad.: <% response.write(rs("Data Scadenza")) %></td>
					<td style="border-left-style: solid; border-left-width: 1px; border-top-style:solid; border-top-width:1px"></td>
				</tr>
			</table>
			</td>
		</tr>
		<%
		end if
	rigg=rigg+1
	rs.movenext
    Loop
    rs.close
	%>
	</table>
	
</div>

</font>


</body>

</html>
