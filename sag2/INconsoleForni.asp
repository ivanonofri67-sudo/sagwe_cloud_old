<script language=javascript>
memrig="";
</script>

<%
IDD=clng("0" & request.querystring("IDD"))
SRCDit=request.querystring("SRCDit")
retforniIDsel=clng("0" & request.querystring("retforniIDsel"))
retforniopesel=clng("0" & request.querystring("retforniopesel"))


%>	
<div style="position:absolute; left:160px; width:805px">
<img src="images/tit-base.gif" alt="carrello" width="792" height="60" border="0">
<div style="position:absolute; left:20px; width:150px; top:20px;text-align:center;color:#ffffff;font-family: Arial;font-size: 15px;">FORNITORI</div>
</div>

<div style="position:absolute; top:60px; left:160px; width:805px;">

<div style="position:absolute; top:0px;left:0px; width: 200px; height: 25px; border: 1px solid #666666;font-family: Arial; font-size: 1em; background-color: #cccccc"><b>Ricerca For.</b>
<input type="text" id="SRCDit" name="SRCDit" value="<% response.write(SRCDit) %>" size="15" <%if trim(SRCDit)<>"" then response.write("style=""background-color: #FFCC66""") end if %> style="font-size: 10px; font-family: Arial;">
<input type="button" style="font-size: 10px; font-family: Arial; width:15; height:15" value="ok" onclick="location.href='index.asp?page=console&consoleact=4&SRCDit='+ $('#SRCDit').val()">
</div>

<div style="position:absolute;  overflow: auto; top:25px;left:0px; width: 200px; height: 130px; border: 1px solid #666666;font-family: Arial; font-size: 1em;">
	<table border="0" width="180" id="table1" >
	<%
	if len(SRCDit)>0 then
		sql = "SELECT Ditte.IDDitta, Ditte.Ditta FROM Ditte WHERE (((Ditte.Ditta) Like '%" & SRCDit & "%') and (IDAz=" & IDAz & ")) ORDER BY Ditte.Ditta;"
	else
   		sql ="SELECT Ditte.IDDitta, Ditte.Ditta FROM Ditte WHERE (IDAz=" & IDAz & ") ORDER BY Ditte.Ditta"
	end if

	rs.open sql,conn
    do while not rs.EOF
		%>
		<tr>
			<td class="rig_mini<%if clng("0" & rs("IDDitta"))=IDD then response.write("sel") end if%>" style="pointer:cursor;" onclick="location.href='index.asp?page=console&consoleact=4&IDD=<% response.write(rs("IDDitta")) %>'"><% response.write(trim(rs("Ditta"))) %></td>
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
		if not trim(request.form("vditta"))="" then
			sql="INSERT INTO Ditte ( Ditta, Tipo, Telef1, Telef2, Fax, CodFisc, PIVA, Indirizzo, Citta, IDAz) VALUES ('" & trim(replace(request.form("vditta"), "'", "''")) & "'," & request.form("vtipo") & ",'" & trim(replace(request.form("vtelef1"), "'", "''")) & "','" & trim(replace(request.form("vtelef2"), "'", "''")) & "','" & trim(replace(request.form("vfax"), "'", "''")) & "','" & trim(replace(request.form("vcodfisc"), "'", "''")) & "','" & trim(replace(request.form("vpiva"), "'", "''")) & "','" & trim(replace(request.form("vindirizzo"), "'", "''")) & "','" & trim(replace(request.form("vcitta"), "'", "''")) & "'," & IDAz & ");"
'response.write(sql)
			rs.open sql,conn
			sql = "SELECT Max(Ditte.IDDitta) AS IDDx FROM Ditte;"
			rs.open sql,conn
			IDD=rs("IDDx")
			rs.close
		else
		  	IDD=0
		end if
	end if
end if

xvIDDitta=0
xvDitta=""
xvIndirizzo=""
xvCitta=""
xvTelef1=""
xvTelef2=""
xvCodFisc=""
xvPIVA=""
xvFatGenere=0

if IDD>0 or actana=4 then
	if actana=2 then
		if request.form("vmodconf")="OK" then
			sql = "UPDATE Ditte SET Ditte.Ditta = '" & trim(replace(request.form("vDitta"), "'", "''")) & "', Ditte.Indirizzo = '" & trim(replace(request.form("vIndirizzo"), "'", "''")) & "', Ditte.Citta = '" & trim(replace(request.form("vCitta"), "'", "''")) & "', Ditte.Telef1= '" & trim(replace(request.form("vTelef1"), "'", "''")) & "', Ditte.Telef2= '" & trim(replace(request.form("vTelef2"), "'", "''")) & "', Ditte.fax= '" & trim(replace(request.form("vfax"), "'", "''")) & "', Ditte.CodFisc= '" & trim(replace(request.form("vCodFisc"), "'", "''")) & "', Ditte.PIVA= '" & trim(replace(request.form("vPIVA"), "'", "''")) & "', Ditte.Tipo = " & request.form("vtipo") & " WHERE (((Ditte.IDDitta)=" & IDD & "));"
			rs.open sql,conn
		end if
	end if
	if actana<4 then
		sql = "SELECT Ditte.IDDitta, Ditte.Ditta, Ditte.Tipo, Ditte.Telef1, Ditte.Telef2, Ditte.Fax, Ditte.CodFisc, Ditte.PIVA, Ditte.Indirizzo, Ditte.Citta FROM Ditte WHERE (((Ditte.IDDitta)=" & IDD & "));"
		rs.open sql,conn
		if not rs.EOF then
			xvIDDitta=clng("0" & rs("IDDitta"))
			xvDitta=trim(rs("Ditta"))
			xvIndirizzo=trim(rs("Indirizzo"))
			xvCitta=trim(rs("Citta"))
			xvTelef1=trim(rs("Telef1"))
			xvTelef2=trim(rs("Telef2"))
			xvCodFisc=trim(rs("CodFisc"))
			xvPIVA=trim(rs("PIVA"))
			xvFatGenere=cint("0" & rs("Tipo"))
			rs.close
		end if
		sql = "SELECT IdFatGenere, Genere FROM FatGenere WHERE (((IdFatGenere)=" & xvFatGenere & ") and (IDAz=" & IDAz & "));"
		rs.open sql,conn
		if not rs.EOF then
			xvFatGeneretxt=rs("Genere")
		end if
		rs.close
	end if
	if actana<3 then
		%>

		<div style="position:absolute; top:-24px; left:11px;"><font color="#000000" size="4"><% response.write(xvDitta  ) %></font></div>
		<div style="position:absolute; top:-25px; left:10px;"><font color="#8ea52b" size="4"><% response.write(xvDitta  ) %></font></div>
		
		<div style="position:absolute; top:10px; left:10px; width: 40px;"><font color="#666666" size="1">Indirizzo</font></div><div style="position:absolute; top:10px; left:60px;font-size: 10px; font-family: Arial;color:#000000; "><% response.write(xvIndirizzo) %></div>
		<div style="position:absolute; top:25px; left:10px; width: 40px;"><font color="#666666" size="1">Città</div></font><div style="position:absolute; top:25px; left:60px;font-size: 10px; font-family: Arial;color:#000000; "><% response.write(xvCitta ) %></div>
		<div style="position:absolute; top:10px; right:30px; width: 40px;"><font face="MoolBoran" style="font-size: a" color="#800000" size="1">Idditta: <% response.write(xvIDDitta) %></font></div>
		<div style="position:absolute; top:40px; left:10px; width: 40px;"><font color="#666666" size="1">Telef.1</font></div><div style="position:absolute; top:40px; left:60px;font-size: 10px; font-family: Arial;color:#000000; "><% response.write(xvTelef1) %></div>
		<div style="position:absolute; top:55px; left:10px; width: 40px;"><font color="#666666" size="1">Telef.2</font></div><div style="position:absolute; top:55px; left:60px;font-size: 10px; font-family: Arial;color:#000000; "><% response.write(xvTelef2) %></div>
		<div style="position:absolute; top:70px; left:10px; width: 40px;"><font color="#666666" size="1">Fax</font></div><div style="position:absolute; top:70px; left:60px;font-size: 10px; font-family: Arial;color:#000000; "><% response.write(xvfax) %></div>
		<div style="position:absolute; top:85px; left:10px; width: 20px;"><font color="#666666" size="1">Tipo Fornitore</font></div><div style="position:absolute; top:85px; left:60px;font-size: 10px; font-family: Arial;color:#000000; "><% response.write(xvFatGeneretxt) %></div>
		
		
		<div class="tasto_base" style="top:55px; left:350px; width: 80px;"><a href="index.asp?page=console&consoleact=4&IDD=<% response.write(xvIDDitta) %>&actana=3">Modifica</a></div>
		<div class="tasto_base" style="top:100px; left:350px; width: 80px;"><a href="index.asp?page=console&consoleact=4&IDD=<% response.write(xvIDDitta) %>&actana=4">Nuovo cliente</a></div>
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
		<form method="POST" id="formanaforni" action="index.asp?page=console&consoleact=4&IDD=<% response.write(xvIDDitta) %>&actana=<% response.write(restactana) %>">
			<div style="position:absolute; top:10px; left:10px; width: 40px;"><font color="#666666" size="1">Nominativo</font></div><div style="position:absolute; top:10px; left:70px;">
			<input type="text" id="vditta" name="vditta" size="40" maxlength="50" style="padding:0; font-size: 10px; font-family: Arial; height:14; background-color:#CCFF66" value="<% response.write(xvDitta ) %>"></div>
			<div style="position:absolute; top:26px; left:10px; width: 40px;"><font color="#666666" size="1">Indirizzo</font></div><div style="position:absolute; top:26px; left:70px;">
			<input type="text" id="vindirizzo" name="vindirizzo" size="40" maxlength="50" style="padding:0; font-size: 10px; font-family: Arial; height:14; background-color:#CCFF66" value="<% response.write(xvIndirizzo) %>"></div>
			<div style="position:absolute; top:42px; left:10px; width: 40px;"><font color="#666666" size="1">Città</font></div><div style="position:absolute; top:42px; left:70px;">
			<input type="text" id="vcitta" name="vcitta" size="40" maxlength="50" style="padding:0; font-size: 10px; font-family: Arial; height:14; background-color:#CCFF66" value="<% response.write(xvCitta) %>"></div>
			<div style="position:absolute; top:58px; left:10px; width: 40px;"><font color="#666666" size="1">Cod.Fisc.</font></div><div style="position:absolute; top:58px; left:70px;">
			<input type="text" id="vCodFisc" name="vCodFisc" size="30" maxlength="30" style="padding:0; font-size: 10px; font-family: Arial; height:14; background-color:#CCFF66" value="<% response.write(xvCodFisc) %>"></div>
			<div style="position:absolute; top:74px; left:10px; width: 20px;"><font color="#666666" size="1">P.IVA</font></div><div style="position:absolute; top:74px; left:70px;">
			<input type="text" id="vpiva" name="vpiva" size="30" maxlength="30" style="padding:0; font-size: 10px; font-family: Arial; height:14; background-color:#CCFF66" value="<% response.write(xvpiva) %>"></div>
			<div style="position:absolute; top:10px; left:260px; width: 20px;"><font color="#666666" size="1">Tel.1</font></div><div style="position:absolute; top:10px; left:290px;">
			<input type="text" id="vTelef1" name="vTelef1" size="2" maxlength="2" style="padding:0; font-size: 10px; font-family: Arial; height:14; background-color:#CCFF66;" value="<% response.write(xvTelef1) %>"></div>
			<div style="position:absolute; top:26px; left:260px; width: 20px;"><font color="#666666" size="1">Tel.2</font></div><div style="position:absolute; top:26px; left:290px;">
			<input type="text" id="vTelef2" name="vTelef2" size="15" maxlength="15" style="padding:0; font-size: 10px; font-family: Arial; height:14; background-color:#CCFF66" value="<% response.write(xvTelef2) %>"></div>
			<div style="position:absolute; top:42px; left:260px; width: 20px;"><font color="#666666" size="1">Fax</font></div><div style="position:absolute; top:42px; left:290px;">
			<input type="text" id="vfax" name="vfax" size="15" maxlength="15" style="padding:0; font-size: 10px; font-family: Arial; height:14; background-color:#CCFF66" value="<% response.write(xvfax) %>"></div>
			<div style="position:absolute; top:90px; left:10px; width: 20px;"><font color="#666666" size="1">Tipo Fornitore</font></div><div style="position:absolute; top:90px; left:70px;">
			    <select size="1" id="vtipo" name="vtipo" style="padding:0; font-size: 10px; font-family: Arial; height:14; background-color:#CCFF66">
	       			<option <% if xvFatGenere=0 then response.write("selected") end if %> value="0">Seleziona ...</option>
        			<%
        			sql = "SELECT IdFatGenere, Genere FROM FatGenere WHERE (IDAz=" & IDAz & ")"
					rs.open sql,conn
					do while not rs.eof
        			%>
        			<option <% if xvFatGenere=clng("0" & rs("IdFatGenere")) then response.write("selected") end if %> value="<% response.write(clng("0" & rs("IdFatGenere"))) %>"><% response.write(rs("Genere")) %></option>
        			<%
        			rs.movenext
        			loop
        			rs.close
        			%>
        		</select>
			</div>

			
			<input type="hidden" name="vmodconf" size="15" value="OK">
			<div class="tasto_base" style="top:70px; left:350px; width: 80px;"><a href="#" onclick="$('#formanaforni').submit();">Salva</a></div>
			<div class="tasto_base" style="top:100px; left:350px; width: 80px;"><a href="#" onclick="top.location='index.asp?page=console&consoleact=4&IDD=<%response.write(IDD)%>'">Annulla</a></div>

			<script language=javascript> $('#vcognome').focus();$('#vcognome').addClass("highLightInput");</script>

		</form>
		<div class="tasto_base" style="top:72px; left:250px; width: 60px;"><a href="#" onclick="$('#FRsubforngest').css('display','block'); FRsubFormgestFR.location.href='Inconsolefornigenere.asp?newins=<% response.write(newins) %>&IDD=<% response.write(IDD) %>&velemento=' + $('#velemento').val() + '&vcodicemod=' + $('#vcodicemod').val() + '&vnocod=' + ($('#vnocod:checked').length == 1) + '&memvidtipo=' + $('#vIDtipo').val() +' &memvidmarca=<% response.write(vIDmarca) %>&FRtipo=genere'; ">gestisci</a></div>

		<div id="FRsubforngest" style="position:absolute; display:none; top:0px; left:0px;">
		<div style="position:absolute; top:0px; left:0px; width: 360px; height:130px; border: solid 1px #666666;background-color: #cccccc;"></div>
		<div style="position:absolute; top:0px; left:0px; width: 320px; height: 20px; border: 1px solid #666666;color:#008000;">Generi Fornitore</div>

		<div style="position:absolute; top:20px; left:0px; width: 340px; height: 110px; border: 1px solid #666666; ">
		<iframe  id="FRsubFormgestFR" width="100%" height="100%" src="Inconsolefornigenere.asp" marginwidth="1" marginheight="1" align="top" border="0" frameborder="0" scrolling="no"></iframe>
		</div>
		</div>
		
		
		<%
	end if
else
	%>
	<div class="tasto_base" style="top:100px; left:350px; width: 80px;"><a href="index.asp?page=console&consoleact=4&IDD=<% response.write(xvIDDitta) %>&actana=4">Nuovo cliente</a></div>
	<%
end if
%>
</div>


</div>
<div style="position:absolute; top:220px;left:0px; width:965px">

<div id="grid_daav" style="position:absolute; top:0px; left:0px; width: 460px; height: 470px;border: 1px solid #666666;font-family: Arial; font-size: 1em;" >
<div style="position:absolute; top:0px; left:0px; width: 460px; height: 20px; background-color: #cccccc;">
<div style="position:absolute; top:0px; left:10px; width: 300px; height: 20px;color:#000000;"><b>Lista operazioni su fornitore</b></div>
<div style="position:absolute; top:0px; left:330px; width: 60px; height: 12px; border-left: 1px solid white;text-align:center;color:#000000;}">Dare</div>
<div style="position:absolute; top:0px; left:390px; width: 60px; height: 12px; border-left: 1px solid white;text-align:center;color:#000000;}">Avere</div>
</div>
<div id="grid_tabdaav2" style="position:absolute; overflow: auto; top:20px; left:0px; width: 460px; height: 410px;">
<% if IDD>0 then %>   
	<table border="1" width="100%" id="tabdaav" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#ffffff; border-left-style:solid; border-bottom-style:solid; padding-left:1px; padding-right:1px">
	<%
	sql = "SELECT Fatture.Data, Fatture.NumeroFat, Fatture.Descrizione, Fatture.Importo AS Dare, 0 AS Avere, Fatture.IDMastro, Fatture.IDDitta, 0 AS Operazione, Fatture.Data AS DataEmissione, Null AS Numero,1 as Estratto,Fatture.Mark "
	sql = sql & "FROM Fatture WHERE (((Fatture.IDDitta)=" & IDD & ")) "
	sql = sql & "UNION SELECT Banca2.Data, Null AS Expr1, Banca2.Descrizione, 0 AS Expr2, Banca2.Importo, Banca2.IDBanca2, Banca2.IDDitta, Banca2.Operazione, Banca2.DataEmissione, Banca2.Numero,Banca2.Estratto,Banca2.Mark "
	sql = sql & "FROM Banca2 WHERE (((Banca2.IDDitta)=" & IDD & ")) "
	sql = sql & "UNION SELECT Mastro.Data, Null AS Expr1, Mastro.Descrizione, Mastro.Dare, Mastro.Avere, Mastro.IDMastro, Mastro.IDDitta, Mastro.Operazione, Null AS DataEmissione, Null AS Numero,1 as Estratto,Mastro.Mark "
	sql = sql & "FROM Mastro WHERE (((Mastro.IDDitta)=" & IDD & ")) "
	sql = sql & "UNION SELECT MIN(CesDitte.Data) AS FirstOfData, NULL AS Expr1, MIN(CesDitte.Descrizione) AS FirstOfDescrizione, 0 AS Expr2, SUM(DaAv.Avere) "
	sql = sql & "AS SumOfAvere, CesDitte.IDCesDit, CesDitte.IDDitta AS FirstOfIDDitta, 6 AS Operazione, NULL AS DataEmissione, NULL AS Numero, "
	sql = sql & "1 AS Estratto, CesDitte.Mark AS Mark FROM DaAv INNER JOIN CesDitte ON DaAv.IDCesDit = CesDitte.IDCesDit GROUP BY CesDitte.IDCesDit, CesDitte.IDDitta, CesDitte.Mark "
	sql = sql & "UNION SELECT Protesti.Data, Null AS Expr1, Protesti.Descrizione, Sum(DaAv.Avere) AS Imp, 0 AS Avere, Protesti.IDProt, Protesti.IDDitta, 12 AS Operazione, Null AS DataEmissione, Null AS Numero, 1 AS Estratto, Protesti.Mark "
	sql = sql & "FROM Protesti INNER JOIN DaAv ON Protesti.IDProt = DaAv.IDProt WHERE (((Protesti.IDDitta)=" & IDD & ")) "
	sql = sql & "GROUP BY Protesti.Data, Protesti.Descrizione, Protesti.IDProt, Protesti.IDDitta, Protesti.Mark"
  	
  	rs.open sql,conn
  	rigg=0
	TotDare=0
    TotAvere=0
    TotAvere2=0

	do while not rs.EOF
  		coefimpo=1
      	Fope = rs("Operazione")
   		Select case Fope
		Case 0
		    defdesc = "Fatt.n°" & rs("NumeroFat") & " : " & rs("Descrizione")
		Case 1
		    defdesc = "Ass.n°" & rs("Numero") & " (" & rs("DataEmissione") & "): " & rs("Descrizione")
		Case 2
		    defdesc = "RiBa" & " (" & rs("DataEmissione") & "): " & rs("Descrizione")
		Case 3
		    defdesc = "Bonifico : " & rs("Descrizione")
		Case 6
		    defdesc = "Cessioni : " & rs("Descrizione")
		Case 7
		    defdesc = "Contanti : " & rs("Descrizione")
		Case 8
		    defdesc = rs("Descrizione")
		Case 12
		    defdesc = "Cess.Prot. : " & rs("Descrizione")
		end select


   		%>
		<tr class="rig_mini <%
		if retforniIDsel=clng("0" & rs("IDMastro")) and retforniopesel=clng("0" & rs("Operazione")) then
			response.write("rig_minisel")
		end if
		%>" id="d<%response.write(rigg )%>" onclick=" $(this).addClass('rig_minisel'); $(memrig).removeClass('rig_minisel');memrig=$(this); FRopera.location.href='InconsoleforniFRopera.asp?IDD=<% response.write(IDD) %>&opesel=<% response.write(rs("Operazione")) %>&IDsel=<% response.write(rs("IDMastro")) %>&FRtipo=1'; " >
			<a  href="#">
    		<td width="9%" nowrap style="text-align:left;"><% response.write(rs("Data")) %></td>
    		<td nowrap style="text-align:left;"><% response.write(defdesc) %></td>
    		<td width="14%" style="text-align:right;"><% response.write(Formatnumber(rs("Dare"),2)) %></td>
    		<td width="14%" style="text-align:right;"><% response.write(Formatnumber(rs("Avere"),2)) %></td>
    		<td width="15"  style="text-align:center;">
			<%if Fope=0 then%>
       		<img border="0" src="images/ICdocscan.gif" width="11" height="11" align="left" alt="Documento Archifiato PDF" onClick="window.open('InconsoleforniFRoperaFRfotovis.asp?IDFat=<% response.write(rs("IDMastro")) %>','stampaEtichette','height=842,width=595,left=10,top=110,toolbar=no,scrollbars=yes')" hspace="0" style="text-align: center; margin-top: 0; margin-bottom: 0">
			<%end if%>
			</td>
			</a>
  		</tr>
  		<%
		if retforniIDsel=clng("0" & rs("IDMastro")) and retforniopesel=clng("0" & rs("Operazione")) then
			%><script language=javascript>memrig=$('#d<%response.write(rigg )%>');</script><%
		end if
		
      	rigg=rigg+1
      	if not ISNULL(rs("Dare")) then
      		totdare=totdare + rs("Dare")
      	end if
      	if not ISNULL(rs("Avere")) then
      		totavere=totavere + rs("Avere")
      	end if
      	If rs("Estratto") <>0 and not ISNULL(rs("Avere")) Then
    		totavere2=totavere2 + rs("Avere")
	  	End If
      	rs.movenext
	loop
	rs.close
	%>
	</table>
	<%
end if
%>
</div>

<div id="grid_daavtotdes" style="position:absolute; top:440px; left:0px; width: 110px; height: 29px; border: 1px solid #000000;text-align:center;color:#000000; background-color: #cccccc; }">Saldo effetivo da estratto conto</div>
<div id="grid_daavtotdes" style="position:absolute; top:440px; left:110px; width: 100px; height: 29px; border: 1px solid #000000;text-align:center;color:#000000; background-color: #cccccc;}"><% response.write(Formatnumber(totdare-totavere2,2)) %></div>
<div id="grid_daavtotdes" style="position:absolute; top:440px; left:220px; width: 110px; height: 29px; border: 1px solid #000000;text-align:center;color:#000000; background-color: #cccccc;}">Totali e saldo</div>
<div id="grid_daavdare" style="position:absolute; top:440px; left:330px; width: 58px; height: 15px; border: 1px solid #000000;}text-align:right;color:#000000;padding: 0px 1px 0px; background-color: #cccccc;"><% response.write(Formatnumber(totdare,2)) %></div>
<div id="grid_daavavere" style="position:absolute; top:440px; left:391px; width: 58px; height: 15px; border: 1px solid #000000;text-align:right;color:#000000;padding: 0px 1px 0px; background-color: #cccccc;}"><% response.write(Formatnumber(totavere,2)) %></div>
<div id="grid_daavsaldo" style="position:absolute; top:455px; left:330px; width: 119px; height: 14px; border: 1px solid #000000;text-align:right;color:#000000;padding: 0px 1px 0px; background-color: #cccccc;}"><% response.write(Formatnumber(totdare-totavere,2)) %></div>

</div>



<div id="grid_daav" style="position:absolute; top:0px; left:464px; width: 490px; height: 470px;border: 1px solid #666666;font-family: Arial; font-size: 1em;">
<iframe name="FRopera" src="InconsoleforniFRopera.asp?IDD=<% response.write(IDD) %>&FRtipo=0" marginwidth="1" marginheight="1"  border="0" frameborder="0" width="100%" height="100%"></iframe>
</div>
<%
if retforniIDsel>0 then
%>
<script language=javascript>FRopera.location.href='InconsoleforniFRopera.asp?IDD=<% response.write(IDD) %>&IDSel=<% response.write(retforniIDsel) %>&opesel=<% response.write(retforniopesel) %>&FRtipo=1&retforniIDsel=<% response.write(retforniIDsel) %>&retforniopesel=<% response.write(retforniopesel) %>';</script>
<%
end if
%>

</div>
