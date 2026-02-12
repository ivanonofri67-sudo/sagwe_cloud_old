<script type="text/javascript">
dispdaav=1;

function expa(xdis) {
 //alert(dispdaav + "-" + xdis);
 	var pss=true
 	if (xdis!=null) {
 		if (dispdaav==xdis) {
 			pss=false;
 			//dispdaav=xdis;
 		};
 	};
 	if (dispdaav==1) {
 		if (pss) {
 			dispdaav=2;
			//$("#grid_tasupdaav").css("display","none");
			$("#grid_tabdaav").css("display","none");
			$("#grid_daav").animate({ height: "60"}, 500 , function() {
				//$("#grid_bassa").css("display","block");
				//$("#grid_bassasx").css("display","block");
				//$("#grid_bassadx").css("display","block");
				//$("#grid_daavsfo").css("display","block");
				$("#grid_daavdare").css("top","25px");
				$("#grid_daavavere").css("top","25px");
				$("#grid_daavsaldo").css("top","39px");
				$("#grid_daavtotdes").css("top","25px");
			});
			$("#grid_ordi").animate({ top:"70"}, 500, function() {
				$("#grid_ordi").css("overflow","visible");
				//$("#grid_bassaordi").css("display","none");
				//$("#grid_bassasxordi").css("display","none");
				//$("#grid_bassadxordi").css("display","none");
				//$("#grid_tasdwdaav").css("display","block");
				//$("#grid_tasdwordi").css("display","block");
				$("#grid_arti").show("500");

			});
		};
	} else {
		if (pss) {
			dispdaav=1;
			//$("#grid_tasdwdaav").css("display","none");
			//$("#grid_tasdwordi").css("display","none");
		 	//$("#grid_bassa").css("display","none");
			//$("#grid_bassasx").css("display","none");
			//$("#grid_bassadx").css("display","none");
			//$("#grid_daavsfo").css("display","none");
			$("#grid_daav").animate({ height: "200"}, 500, function() {$("#grid_daav").css("overflow","visible");});
			$("#grid_daavdare").css("top","168px");
			$("#grid_daavavere").css("top","168px");
			$("#grid_daavsaldo").css("top","182px");
			$("#grid_daavtotdes").css("top","168px");
			$("#grid_tabdaav").show("500");
			$("#grid_arti").hide("500");
			$("#grid_ordi").animate({ top:"210"}, 500, function() {
				//$("#grid_bassaordi").css("display","block");
				//$("#grid_bassasxordi").css("display","block");
				//$("#grid_bassadxordi").css("display","block");
			//	$("#grid_tasupdaav").css("display","block");
			//	$("#grid_tasupordi").css("display","block");
			})
		};
	};
 };




</script>
<%
SRCCli=request.querystring("SRCCli")
IDc=clng("0" & request.querystring("IDc"))



%>	

<div style="position:absolute; left:160px; width:805px">
<img src="images/tit-base.gif" alt="carrello" width="792" height="60" border="0">
<div style="position:absolute; left:20px; width:150px; top:20px;text-align:center;color:#ffffff;font-family: Arial;font-size: 15px;">GESTIONE VENDITE</div>
</div>

<div style="position:absolute; top:60px; left:160px; width:805px;">

<div style="position:absolute; top:0px;left:0px; width: 200px; height: 25px; border: 1px solid #666666;font-family: Arial; font-size: 1em; background-color: #cccccc"><b>Ricerca Clie.</b>
<input type="text" id="SRCCli" name="SRCCli" value="<% response.write(SRCCli) %>" size="15" <%if trim(SRCCli)<>"" then response.write("style=""background-color: #FFCC66""") end if %> style="font-size: 10px; font-family: Arial;">
<input type="button" style="font-size: 10px; font-family: Arial; width:15; height:15" value="ok" onclick="location.href='index.asp?page=console&consoleact=3&SRCCli='+ $('#SRCCli').val()">
</div>

<div style="position:absolute;  overflow: auto; top:25px;left:0px; width: 200px; height: 130px; border: 1px solid #666666;font-family: Arial; font-size: 1em;">
	<table border="0" width="180" id="table1" >
	<%
	if len(SRCCli)>0 then
		sql ="SELECT Anagrafico.IDClienti, Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.rivendi FROM Anagrafico "
		sql = sql & "WHERE (IDAz=" & IDAz & ") AND (Cognome LIKE N'%" & SRCCli & "%') OR (Nome LIKE N'%" & SRCCli & "%') OR (Rivendi LIKE N'%" & SRCCli & "%') ORDER BY Cognome, Nome, Rivendi;"
	else
		sql ="SELECT Anagrafico.IDClienti, Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.rivendi FROM Anagrafico " 
		sql = sql & "WHERE (IDAz=" & IDAz & ") ORDER BY Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.rivendi;"
	end if

	rs.open sql,conn
    do while not rs.EOF
		%>
		<tr>
			<td class="rig_mini<%if clng("0" & rs("IDClienti"))=IDc then response.write("sel") end if%>" style="pointer:cursor;" onclick="location.href='index.asp?page=console&consoleact=3&IDc=<% response.write(rs("IDClienti")) %>'"><% response.write(rs("Cognome") & " " & rs("nome") & rs("rivendi")) %></td>
		</tr>
		<%
		rs.movenext
	loop
	rs.close
	%>
	</table>
</div>





<div style="position:absolute; top:20px; left:210px; width: 460px; height: 135px;  border: 1px solid #666666;font-family: Arial; font-size: 1em;">
<%
actana=cint("0" & request.querystring("actana"))
if actana=1 then
	if request.form("vmodconf")="OK" then
		if not trim(request.form("vcognome"))="" then
			sql = "INSERT INTO Anagrafico ( Cognome, Nome, Indirizzo, Citta, Provincia, Telefono,  Riv, IDPoint, IDAz) VALUES( '" & replace(request.form("vcognome"), "'", "''") & "', '" & replace(request.form("vnome"), "'", "''") & "', '" & replace(request.form("vindirizzo"), "'", "''") & " ', '" & replace(request.form("vcitta"), "'", "''") & " ', '" & replace(request.form("vprov"), "'", "''") & " ', '" & replace(request.form("vtel"), "'", "''") & " ', 0, 0," & IDAz & ");"
			'response.write(sql )
			rs.open sql,conn
			sql = "SELECT Max(Anagrafico.IDClienti) AS MAXID FROM Anagrafico;"
			rs.open sql,conn
			IDc=rs("MAXID")
			rs.close
			'Session("IDCliente")=IDCliente
		end if
	end if
end if
xvIDClienti=""
xvCognome=""
xvNome=""
xvRivendi=""
xvIndirizzo=""
xvCitta=""
xvProvincia=""
xvTelefono=""
xvRiv=0
xvIDPoint=0
if IDc>0 or actana=4 then
	if actana=2 then
		if request.form("vmodconf")="OK" then
			sql = "UPDATE Anagrafico SET Anagrafico.Cognome = '" & replace(request.form("vcognome"), "'", "''") & " ', Anagrafico.Nome = '" & replace(request.form("vnome"), "'", "''") & " ', Anagrafico.Indirizzo = '" & replace(request.form("vindirizzo"), "'", "''") & " ', Anagrafico.Citta = '" & replace(request.form("vcitta"), "'", "''") & " ', Anagrafico.Provincia = '" & replace(request.form("vprov"), "'", "''") & " ', Anagrafico.Telefono = '" & replace(request.form("vtel"), "'", "''") & " ' WHERE (((Anagrafico.IDClienti)=" & IDc & "));"
			rs.open sql,conn
		end if
	end if
	if actana<4 then
		rs.open "SELECT Anagrafico.IDClienti, Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.Rivendi, Anagrafico.Indirizzo, Anagrafico.Citta, Anagrafico.Provincia, Anagrafico.Telefono,  Anagrafico.Riv, Anagrafico.IDPoint FROM Anagrafico WHERE (((Anagrafico.IDClienti)=" & IDc & "));",conn
		if not rs.EOF then
			xvIDClienti=clng("0"& rs("IDClienti"))
			xvCognome=trim(rs("Cognome"))
			xvNome=trim(rs("Nome"))
				xvRivendi=trim(rs("Rivendi"))
			xvIndirizzo=trim(rs("Indirizzo"))
			xvCitta=trim(rs("Citta"))
			xvProvincia=trim(rs("Provincia"))
			xvTelefono=trim(rs("Telefono"))
			xvRiv=rs("Riv")
			xvIDPoint=rs("IDPoint")
			rs.close
		end if
	end if
	if actana<3 then
		%>

		<div style="position:absolute; top:-24px; left:11px;"><font color="#000000" size="4"><% response.write(xvCognome & " " & xvNome & xvRivendi ) %></font></div>
		<div style="position:absolute; top:-25px; left:10px;"><font color="#8ea52b" size="4"><% response.write(xvCognome & " " & xvNome & xvRivendi ) %></font></div>
		
		<div style="position:absolute; top:10px; left:10px; width: 40px;"><font color="#666666" size="1">Indirizzo</font></div><div style="position:absolute; top:10px; left:60px; "><font color="#000000" size="1"><% response.write(xvIndirizzo) %></font></div>
		<div style="position:absolute; top:25px; left:60px; "><font color="#000000" size="1"><% response.write(xvCitta & " (" & xvProvincia & ")") %></font></div>
		<div style="position:absolute; top:10px; right:30px; width: 40px;"><font face="MoolBoran" style="font-size: a" color="#800000" size="1">Idcliente : <% response.write(xvIDClienti) %></font></div>
		<div style="position:absolute; top:50px; left:10px; width: 40px;"><font color="#666666" size="1">Telefono</font></div><div style="position:absolute; top:50px; left:60px; "><font color="#000000" size="1"><% response.write(xvTelefono) %></font></div>
		
		
		<div class="tasto_base" style="top:55px; left:350px; width: 80px;"><a href="index.asp?page=console&consoleact=3&IDc=<% response.write(xvIDClienti) %>&actana=3">Modifica</a></div>
		<div class="tasto_base" style="top:100px; left:350px; width: 80px;"><a href="index.asp?page=console&consoleact=3&IDc=<% response.write(xvIDClienti) %>&actana=4">Nuovo cliente</a></div>
		<%
	
	else
		if actana=3 then 
			restactana=2
		%>
		<div style="position:absolute; top:-24px; left:11px;"><font face="Arial Black" color="#000000" size="3">Modifica anagrafica</font></div>
		<div style="position:absolute; top:-25px; left:10px;"><font face="Arial Black" color="#008000" size="3">Modifica anagrafica</font></div>
		<%
		else 
			restactana=1
		%>
		<div style="position:absolute; top:-24px; left:11px;"><font face="Arial Black" color="#000000" size="3">Nuovo inserimento anagrafica</font></div>
		<div style="position:absolute; top:-25px; left:10px;"><font face="Arial Black" color="#800000" size="3">Nuovo inserimento anagrafica</font></div>
		<%end if %>
		<form method="POST" id="formvendi" action="index.asp?page=console&consoleact=3&IDc=<% response.write(xvIDClienti) %>&actana=<% response.write(restactana) %>">
			<div style="position:absolute; top:10px; left:10px; width: 40px;"><font color="#666666" size="1">Nominativo</font></div><div style="position:absolute; top:10px; left:70px;">
			<input type="text" id="vcognome" name="vcognome" size="40" maxlength="50" style="padding:0; font-size: 10px; font-family: Arial; height:14; background-color:#CCFF66" value="<% response.write(xvCognome) %>"></div>
			<div style="position:absolute; top:26px; left:70px;">
			<input type="text" id="vnome" name="vnome" size="40" maxlength="50" style="padding:0; font-size: 10px; font-family: Arial; height:14; background-color:#CCFF66" value="<% response.write(xvNome) %>"></div>
			<div style="position:absolute; top:42px; left:10px; width: 40px;"><font color="#666666" size="1">Indirizzo</font></div><div style="position:absolute; top:42px; left:70px;">
			<input type="text" id="vindirizzo" name="vindirizzo" size="40" maxlength="50" style="padding:0; font-size: 10px; font-family: Arial; height:14; background-color:#CCFF66" value="<% response.write(xvIndirizzo) %>"></div>
			<div style="position:absolute; top:58px; left:10px; width: 40px;"><font color="#666666" size="1">Città</font></div><div style="position:absolute; top:58px; left:70px;">
			<input type="text" id="vcitta" name="vcitta" size="30" maxlength="30" style="padding:0; font-size: 10px; font-family: Arial; height:14; background-color:#CCFF66" value="<% response.write(xvCitta) %>"></div>
			<div style="position:absolute; top:58px; left:260px; width: 20px;"><font color="#666666" size="1">Prov.</font></div><div style="position:absolute; top:58px; left:290px;">
			<input type="text" id="vprov" name="vprov" size="2" maxlength="2" style="padding:0; font-size: 10px; font-family: Arial; height:14; background-color:#CCFF66;" value="<% response.write(xvProvincia) %>"></div>
			<div style="position:absolute; top:10px; left:260px; width: 20px;"><font color="#666666" size="1">Tel.</font></div><div style="position:absolute; top:10px; left:290px;">
			<input type="text" id="vtel" name="vtel" size="15" maxlength="15" style="padding:0; font-size: 10px; font-family: Arial; height:14; background-color:#CCFF66" value="<% response.write(xvTelefono) %>"></div>
			<input type="hidden" name="vmodconf" size="15" value="OK">
			<div class="tasto_base" style="top:70px; left:350px; width: 80px;"><a href="#" onclick="$('#formvendi').submit();">Salva</a></div>
			<div class="tasto_base" style="top:100px; left:350px; width: 80px;"><a href="#" onclick="top.location='index.asp?page=console&consoleact=3&IDc=<%response.write(IDc)%>'">Annulla</a></div>

			<script language=javascript> $('#vcognome').focus();$('#vcognome').addClass("highLightInput");</script>

		</form>
		<%
	end if
else
	%>
	<div class="tasto_base" style="top:100px; left:350px; width: 80px;"><a href="index.asp?page=console&consoleact=3&IDc=<% response.write(xvIDClienti) %>&actana=4">Nuovo cliente</a></div>
	<%
end if
%>
</div>


</div>
<div style="position:absolute; top:220px;left:0px; width:965px">


<div id="grid_daav" style="position:absolute; top:0px; left:0px; width: 460px; height: 200px;border: 1px solid #666666;font-family: Arial; font-size: 1em;" onclick=" expa(1);">
<%
	sdare=0
	savere=0
	if IDc>0 then
	  	sql="SELECT Dare, Avere, Operazione, OpeFina, Descrizione FROM (SELECT IDDaAv, IDCliente, Data, Operazione, Descrizione, Dare, Avere, [Data Scadenza], 0 AS OpeFina, IDAz FROM  dbo.DaAv UNION SELECT IDMovCli, IDCliente, Data, Operazione, Descrizione, 0 AS Expr1, 0 AS Expr2, '01/01/1980' AS Expr3, 0 AS OpeFina, IDAz FROM dbo.MovCli UNION SELECT 0 AS RR, IDCliente, 0 AS Expr1, 1 AS Expr2, 'Totale Ordini' AS Expr4, SUM(Dare) AS SumOfDare, 0 AS Expr3, '01/01/1980' AS Expr5, 0 AS OpeFina, IDAz FROM dbo.Scheda GROUP BY IDCliente, IDAz UNION SELECT DaAv_1.IDDaAv, DaAv_1.IDCliente, dbo.Protesti.Data, DaAv_1.Operazione + 10 AS Expr1, dbo.Protesti.Descrizione, DaAv_1.Avere, 0 AS Expr2, '01/01/1980' AS Expr3, 0 AS OpeFina, DaAv_1.IDAz FROM dbo.DaAv AS DaAv_1 INNER JOIN dbo.Protesti ON DaAv_1.IDProt = dbo.Protesti.IDProt WHERE (NOT (DaAv_1.IDProt IS NULL)) AND (DaAv_1.IDProt <> 0) UNION SELECT dbo.Finanziamenti.IDFinanziamento, dbo.Finanziamenti.IDCliente, dbo.Finanziamenti.Data, 11 AS Expr1, dbo.Finanziarie.Finanziaria AS Expr2, 0 AS Expr3, dbo.Finanziamenti.Importo AS Expr4, NULL AS Expr5, dbo.Finanziamenti.Operazione, dbo.Finanziarie.IDAz FROM dbo.Finanziamenti INNER JOIN dbo.Finanziarie ON dbo.Finanziamenti.IDFinanziaria = dbo.Finanziarie.IDFinanziaria GROUP BY dbo.Finanziamenti.IDFinanziamento, dbo.Finanziamenti.IDCliente, dbo.Finanziamenti.Data, dbo.Finanziarie.Finanziaria, dbo.Finanziamenti.Importo, dbo.Finanziamenti.Operazione, dbo.Finanziarie.IDAz) AS derivedtbl_1 WHERE (IDCliente = " & IDc & ")"
	  	'response.write(sql )
	  	rs.open sql,conn
	
	  	do while not rs.EOF
			sdare=sdare + csng(rs("dare"))
			if rs("operazione")<>11 then
				savere=savere + csng(rs("avere"))
			else
				'if left(rs("Descrizione"),1)="1" then
				if cint("0" & rs("Opefina"))=1 then
					savere=savere + csng(rs("avere"))
				end if
			end if
			rs.movenext
	  	loop
	  	rs.close
	 end if
%>
<div style="position:absolute; top:0px; left:0px; width: 460px; height: 20px; background-color: #cccccc;">
<div style="position:absolute; top:0px; left:10px; width: 300px; height: 20px;color:#000000;"><b>Lista operazioni su nominativo</b></div>
<div style="position:absolute; top:0px; left:330px; width: 60px; height: 12px; border-left: 1px solid white;text-align:center;color:#000000;}">Dare</div>
<div style="position:absolute; top:0px; left:390px; width: 60px; height: 12px; border-left: 1px solid white;text-align:center;color:#000000;}">Avere</div>
</div>
<div id="grid_tabdaav" style="position:absolute; overflow: auto; top:20px; left:0px; width: 460px; height: 200px;">
	<% if IDc>0 then %>   
	<table border="1" width="100%" id="tabdaav" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#FFFFFF; border-left-style:solid; border-bottom-style:solid; padding-left:0px; padding-right:0px">
	<%
		sql="SELECT IDDaAv, IDCliente, Data AS DataPag, Operazione, Descrizione, Dare, Avere, [Data Scadenza], OpeFina FROM (SELECT IDDaAv, IDCliente, Data, Operazione, Descrizione, Dare, Avere, [Data Scadenza], 0 AS OpeFina, IDAz FROM dbo.DaAv UNION SELECT IDMovCli, IDCliente, Data, Operazione, Descrizione, 0 AS Expr1, 0 AS Expr2, '01/01/1980' AS Expr3, 0 AS OpeFina, IDAz FROM dbo.MovCli UNION SELECT 0 AS RR, IDCliente, 0 AS Expr1, 1 AS Expr2, 'Totale Ordini' AS Expr4, SUM(Dare) AS SumOfDare, 0 AS Expr3, '01/01/1980' AS Expr5, 0 AS OpeFina, IDAz FROM dbo.Scheda GROUP BY IDCliente, IDAz UNION SELECT DaAv_1.IDDaAv, DaAv_1.IDCliente, dbo.Protesti.Data, DaAv_1.Operazione + 10 AS Expr1, dbo.Protesti.Descrizione, DaAv_1.Avere, 0 AS Expr2, '01/01/1980' AS Expr3, 0 AS OpeFina, DaAv_1.IDAz FROM dbo.DaAv AS DaAv_1 INNER JOIN dbo.Protesti ON DaAv_1.IDProt = dbo.Protesti.IDProt WHERE  (NOT (DaAv_1.IDProt IS NULL)) AND (DaAv_1.IDProt <> 0) UNION SELECT dbo.Finanziamenti.IDFinanziamento, dbo.Finanziamenti.IDCliente, dbo.Finanziamenti.Data, 11 AS Expr1, dbo.Finanziarie.Finanziaria AS Expr2, 0 AS Expr3, dbo.Finanziamenti.Importo AS Expr4, NULL AS Expr5, dbo.Finanziamenti.Operazione, dbo.Finanziarie.IDAz FROM dbo.Finanziamenti INNER JOIN dbo.Finanziarie ON dbo.Finanziamenti.IDFinanziaria = dbo.Finanziarie.IDFinanziaria GROUP BY dbo.Finanziamenti.IDFinanziamento, dbo.Finanziamenti.IDCliente, dbo.Finanziamenti.Data, dbo.Finanziarie.Finanziaria, dbo.Finanziamenti.Importo, dbo.Finanziamenti.Operazione, dbo.Finanziarie.IDAz) AS derivedtbl_1 WHERE (IDCliente = " & IDc & ") ORDER BY DataPag"
		rs.open sql,conn
  		rigg=0
  		if rs.EOF then
  			%>
   			<tr class="rig_mini2">
  			<td width="40" style="text-align:left; height:15px;">&nbsp;</td>
    		<td width="280" nowrap  style="text-align:left; height:15px;">Totale Ordini : nessuno</td>
    		<td width="70" style="text-align:right; height:15px;">0,00</td>
    		<td width="70" style="text-align:right; height:15px;">0,00</td>
  			</tr>  	
  			<%
  		end if
		do while not rs.EOF
  	  		coefimpo=1
  	  		if rigg=0 then
    			%>
		   		<tr class="rig_mini2">
		  		<td width="40" style="text-align:left; height:15px; padding:0px 1px 0px;"></td>
		    	<td width="280" nowrap style="text-align:left; height:15px; padding:0px 1px 0px;"><% response.write(rs("Descrizione")) %></td>
		    	<td width="70" style="text-align:right; height:15px;padding:0px 1px 0px;"><% response.write(FormatNumber(csng(rs("Dare")),2)) %></td>
		    	<td width="70" style="text-align:right; height:15px;padding:0px 1px 0px;"><% response.write(FormatNumber(csng(rs("Avere"))*coefimpo,2)) %></td>
		  		</tr>
		  		<%
		  	else 		
  				%>
  				<tr class="rig_mini" <%
				if retdaavIDsel=clng("0" & rs("IDDaAv")) and retdaavopesel=clng("0" & rs("Operazione")) then
					response.write("id=""gridpass"" ")
				else
					response.write("id=""d" & rigg & """ ")
				end if
  				%> onclick=" FRopera.location.href='InconsolevendiFRopera.asp?IDc=<% response.write(IDc) %>&opesel=<% response.write(rs("Operazione")) %>&IDsel=<% response.write(rs("IDDaAv")) %>&FRtipo=1';" >

  				<a  href="#">
    			<td <% response.write(xbgcolor) %>width="40" style="text-align:left; height:15px;padding:0px 1px 0px;"><% response.write(rs("DataPag")) %></td>
    			<td <% response.write(xbgcolor) %>width="280" nowrap style="text-align:left; height:15px;padding:0px 1px 0px;">
    			<% 
				Select Case rs("Operazione")
				Case 1
    				deflinea = rs("Descrizione")
				Case 2
    				deflinea = "Pag.Contanti :" & rs("Descrizione")
				Case 3
    				deflinea = "Pag.Assegno :" & rs("Descrizione")
				Case 4
				    deflinea = "Pag.Eff.(" & rs("Data Scadenza") & ") :" & rs("Descrizione")
				Case 5
				    deflinea = "Pag.Camb.(" & rs("Data Scadenza") & ") :" & rs("Descrizione")
				Case 6
				    deflinea = "Pag.Trat.(" & rs("Data Scadenza") & ") :" & rs("Descrizione")
				Case 7
				    deflinea = "Pos :" & rs("Descrizione")
				Case 8
				    deflinea = "" & rs("Descrizione")
				Case 9
				    deflinea = "Bolla :" & rs("Descrizione")
				Case 10
				    deflinea = "Consegna :" & rs("Descrizione")
				Case 11
				    'deflinea = "Finanziamento :" & mid(rs("Descrizione"),3)
				    'if left(rs("Descrizione"),1)="1" then
				    '	deflinea = deflinea & " (Pagato)"
				    '	coefimpo=1
				    'else
				    '	deflinea = deflinea & " (" & FormatNumber(csng(rs("Dare")),2) & ")"
				    '	coefimpo=0	    
				    'end if
				    
				    deflinea = "Finanziamento :" & left(rs("Descrizione"),20)
				    if clng("0" & rs("OpeFina"))=1 then
				    	deflinea = deflinea & " (Pagato)"
				    	coefimpo=1
				    else
				    	deflinea = deflinea & " (" & FormatNumber(csng(rs("Avere")),2) & ")"
				    	coefimpo=0	    
				    end if		    
				Case 12
				    deflinea = "Ri.Ba. :" & rs("Descrizione")
				Case 13
				    deflinea = "Prot.Assegno :" & rs("Descrizione")
				Case 14
				    deflinea = "Prot.Eff.(" & rs("Data Scadenza") & ") :" & rs("Descrizione")
				Case 15
				    deflinea = "Prot.Camb.(" & rs("Data Scadenza") & ") :" & rs("Descrizione")
				Case 16
				    deflinea = "Prot.Trat.(" & rs("Data Scadenza") & ") :" & rs("Descrizione")
				Case 18
				    deflinea = "Bonifico :" & rs("Descrizione")
		
				End Select
    			response.write(deflinea)
    	
    			%>
    			</td>
    			<td <% response.write(xbgcolor) %>width="70" height="15" style="text-align:right;"><% response.write(FormatNumber(csng(rs("Dare")),2)) %></td>
    			<td <% response.write(xbgcolor) %>width="70" height="15" style="text-align:right;"><% response.write(FormatNumber(csng(rs("Avere"))*coefimpo,2)) %></td>
  				</a>
  				</tr>
  				
  	    		<%
  	  		end if
      		rigg=rigg+1
      		rs.movenext	
	    loop
		rs.close
	
		%>
	</table>
		<%
	end if
	%>
</div>
<div id="grid_daavtotdes" style="position:absolute; top:168px; left:220px; width: 111px; height: 29px; border: 1px solid #000000; background-color: #cccccc; text-align:center; color:#000000;}"><b>Totali e saldo</b></div>
<div id="grid_daavdare" style="position:absolute; top:168px; left:330px; width: 60px; height: 15px; border: 1px solid #000000; background-color: #cccccc;;text-align:right; color:#000000;}"><% response.write(Formatnumber(SDare,2)) %></div>
<div id="grid_daavavere" style="position:absolute; top:168px; left:390px; width: 60px; height: 15px; border: 1px solid #000000; background-color: #cccccc;;text-align:right; color:#000000;}"><% response.write(Formatnumber(SAvere,2)) %></div>
<div id="grid_daavsaldo" style="position:absolute; top:182px; left:330px; width: 120px; height: 15px; border: 1px solid #000000; background-color: #cccccc;;text-align:right; color:#000000;}"><% response.write(Formatnumber(SDare-SAvere,2)) %></div>
</div>




<div id="grid_ordi" style="position:absolute; top:210px; left:0px; width: 460px; height: 260px;border: 1px solid #666666;font-family: Arial; font-size: 1em;">
<div style="position:absolute; top:0px; left:0px; width: 460px; height: 20px; background-color: #cccccc;">
<div style="position:absolute; top:0px; left:10px; width: 300px; height: 20px;color:#000000;"><b>Odini su nominativo</b></div>
<div style="position:absolute; top:0px; left:330px; width: 60px; height: 12px; border-left: 1px solid white;text-align:center;color:#000000;}">imponib.</div>
<div style="position:absolute; top:0px; left:390px; width: 60px; height: 12px; border-left: 1px solid white;text-align:center;color:#000000;}">totale</div>
</div>
<div id="grid_tabodri" style="position:absolute; overflow: auto; top:20px; left:0px; width: 460px; height: 200px;">
	<% if IDc>0 then %>   
	<table border="1" width="460" id="table1" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#FFFFFF; border-left-style:solid; border-bottom-style:solid; padding-left:1px; padding-right:1px">
 	<%
 	sql ="SELECT Scheda.IDCliente, Scheda.Numero, Scheda.Data, Scheda.Operazione, Scheda.Dare, Scheda.impnoiv, Dipendenti.Dipendente, Scheda.IdRiga, noteriga AS RifFat, noteriga AS BoolRif FROM Scheda LEFT JOIN Dipendenti ON Scheda.IDDipendente = Dipendenti.IDDipendente WHERE (((Scheda.IDCliente)=" & IDc & ")) Order by Data"
  	rs.open sql,conn
  	rigg=0
  	do while not rs.EOF
  		%>
  		<tr class="rig_mini" <%
				if retordiidordi=clng("0" & rs("IDRiga")) then
					response.write("id=""gridpass2"" ")
				else
					response.write("id=""o" & rigg & """ ")
				end if
  				%>	onclick=" expa(2); FRarti.location.href='INconsoleVendiFRarti.asp?IDc=<% response.write(IDc) %>&IDOrd=<% response.write(rs("IDRiga")) %>';  FRopera.location.href='InconsolevendiFRopera.asp?IDc=<% response.write(IDc) %>&IDord=<% response.write(rs("IDRiga")) %>&FRtipo=2';" >
  		<a href="#">
    	<td <% response.write(xbgcolor) %>width="50" style="text-align:left;height:15px;padding:0px 1px 0px;"><% response.write(rs("Data")) %></td>
    	<td <% response.write(xbgcolor) %>width="290" nowrap style="text-align:left;height:15px;padding:0px 1px 0px;"><% 
    	If rs("Operazione") = 1 Then
        	deflinea = "Ord.n°" & Right("" & rs("Numero"), 4) & " (" & Left("" & rs("Numero"), 4) & "): " & left(rs("RifFat"),20)
        	'if  Then
            '	deflinea = deflinea & " " & rs("RifFat")
        	'end If
    	end if
    	If rs("Operazione") = 2 Then
        	deflinea = "Ordin.Assist.n°" & rs("Numero")
    	end if
    	If rs("Operazione") = 3 Then
        	deflinea = "Ordin.Annull.n°" & rs("Numero")
    	End If
    	response.write(trim(deflinea))
    	%></font></td>
    	<td <% response.write(xbgcolor) %>width="60" style="text-align:right;height:15px;padding:0px 1px 0px;"><% response.write(FormatNumber(csng(1* rs("impnoiv")),2)) %></td>
    	<td <% response.write(xbgcolor) %>width="60" style="text-align:right;height:15px;padding:0px 1px 0px;"><% response.write(FormatNumber(csng(1* rs("Dare")),2)) %></td>
  		</a></tr>
  	    <%
  	    rigg=rigg+1
    	rs.movenext
    loop
    rs.close
    %>	
	</table>
	<%
	end if
    %>	
</div>
</div>





<div id="grid_arti" style="display: none; position:absolute; top:335px; left:0px; width: 460px; height: 140px;border: 1px solid #666666;">
<iframe name="FRarti" src="INconsoleVendiFRarti.asp?IDc=<% response.write(IDc) %>" marginwidth="1" marginheight="1"  border="0" frameborder="0" width="100%" height="100%"></iframe>
</div>


<div id="grid_daav" style="position:absolute; top:0px; left:464px; width: 490px; height: 470px;border: 1px solid #666666;font-family: Arial; font-size: 1em;">
<% 
retdaavIDsel=clng("0" & request.querystring("retdaavIDsel"))
if retdaavIDsel>0 then
	retdaavopesel=clng("0" & request.querystring("retdaavopesel"))
	%>
	<iframe name="FRopera" src="INconsolevendiFRopera.asp?IDc=<% response.write(IDc) %>&opesel=<% response.write(retdaavopesel) %>&IDsel=<% response.write(retdaavIDsel) %>&FRtipo=1" marginwidth="1" marginheight="1"  border="0" frameborder="0" width="100%" height="100%"></iframe>
	<%
else
	%>
	<iframe name="FRopera" src="INconsolevendiFRopera.asp?IDc=<% response.write(IDc) %>&FRtipo=0" marginwidth="1" marginheight="1"  border="0" frameborder="0" width="100%" height="100%"></iframe>
	<%
end if
%>
</div>






</div>
</div>

