<script language=javascript>
memdivope=""
function desnum2(occ){
//alert($('input:radio[name=vOperazione]:checked').val());
	if ($('input:radio[name=vOperazione]:checked').val()==5) {
		$("#tastodisadare").css("display","block");
		$("#vdare").css("display","none");
	}else{
		$("#tastodisadare").css("display","none");
		$("#vdare").css("display","block");

	};
	$("#divvOperazione"+memdivope).css("background-color","") 
	$("#divvOperazione"+occ).css("background-color","#8ea52b") 
	memdivope=occ;
};



</script>
<%

actfor=cint("0" & request.querystring("actfor"))

xvOperazione=opesel
if xvOperazione=5 or xvOperazione=11 then
	tipoversa=0
else
	tipoversa=1
end if




if actfor=1 then
	if tipoversa=1 then
		sql = "UPDATE DaAv SET DaAv.IDCesBan = 0 WHERE (((DaAv.IDCesBan )=" & IDSel & "));"
		rs.open sql,conn
	end if
	sql ="DELETE FROM Banca1 WHERE (((Banca1.IDBanca1)=" & IDSel & "));"
	rs.open sql,conn
	%>
	<script language=javascript>top.location='index.asp?page=console&consoleact=5&IDB=<% response.write(IDB) %>';</script>
	<%
end if


if request.form("confform")="mod" then
		if IDSel=0 then
			sql = "SELECT Proggressivi.OrdBanc FROM Proggressivi WHERE (IDAz=" & IDAz & ")"
			rs.open sql,conn
			vOrdBan=rs("OrdBanc") + 1
			rs.close	
			vData=request.form("vData")		
			'xCDE="'" & right("0"& day(yCDE),2) & "/" & right("0"& month(yCDE),2) & "/" & year(yCDE) & "'"
			opesel= request.form("voperazione")
			if tipoversa=0 then
				sql = "INSERT INTO Banca1 ( IDBanca, Data, Descrizione, Operazione, Dare, Avere, OrdBan, IDAz ) VALUES(" & IDB & ",'" & DateForSQL(vData) & "','" & trim(replace(request.form("vDescrizione"), "'", "''")) & " ', " & opesel & "," & replace(int(csng("0" & request.form("vdare"))*100)/100,",",".") & "," & replace(int(csng("0" & request.form("vavere"))*100)/100,",",".") & "," & vOrdBan & "," & IDAz  & ")"
			else
				sql = "INSERT INTO Banca1 ( IDBanca, Data, Descrizione, Operazione, Dare, Avere, OrdBan, IDAz ) VALUES(" & IDB & ",'" & DateForSQL(vData) & "','" & trim(replace(request.form("vDescrizione"), "'", "''")) & " ', " & opesel & "," & replace(int(csng("0" & request.form("vImporto"))*100)/100,",",".") & ",0," & vOrdBan & "," & IDAz  & ")"
			end if
			rs.open sql,conn
			sql = "SELECT Max(Banca1.IDBanca1) AS MMax FROM Banca1 WHERE (IDAz=" & IDAz & ")"
			rs.open sql,conn
			xMMax=rs("MMax")
			rs.close	
			'IDsel="1" & right("0" & request.form("voperazione"),2) & right("0000000000" & xMMAx,10)
			xoperazione=request.form("voperazione")
			IDsel=xMMax
			sql = "UPDATE Proggressivi SET Proggressivi.OrdBanc = " & vOrdBan & " WHERE (IDAz=" & IDAz & ")"
			rs.open sql,conn		
		else
			sql = "SELECT Proggressivi.OrdBanc FROM Proggressivi WHERE (IDAz=" & IDAz & ")"
			rs.open sql,conn
			vOrdBan=rs("OrdBanc") + 1
			rs.close
			vData=request.form("vData")
			'xCDE="'" & right("0"& day(yCDE),2) & "/" & right("0"& month(yCDE),2) & "/" & year(yCDE) & "'"
			opesel= request.form("voperazione")
			if tipoversa=0 then
				sql = "UPDATE Banca1 SET Banca1.Data = '" & DateForSQL(vData) & "', Banca1.Dare = " & replace(int(csng("0" & request.form("vdare"))*100)/100,",",".") & ", Banca1.Avere = " & replace(int(csng("0" & request.form("vavere"))*100)/100,",",".") & ", Banca1.Descrizione = '" & trim(replace(request.form("vDescrizione"), "'", "''")) & " ', Banca1.Operazione = " & opesel & ", Banca1.OrdBan = " & vOrdBan & " WHERE (((Banca1.IDBanca1)=" & IDSel & ") and (IDAz=" & IDAz & "));"
			else
				sql = "UPDATE Banca1 SET Banca1.Data = '" & DateForSQL(vData) & "', Banca1.Dare = " & replace(int(csng("0" & request.form("vImporto"))*100)/100,",",".") & ", Banca1.Descrizione = '" & trim(replace(request.form("vDescrizione"), "'", "''")) & " ', Banca1.Operazione = " & opesel & ", Banca1.OrdBan = " & vOrdBan & " WHERE (((Banca1.IDBanca1)=" & IDSel & ") and (IDAz=" & IDAz & "));"
			end if
			'response.write(sql)
			rs.open sql,conn
			sql = "UPDATE Proggressivi SET Proggressivi.OrdBanc = " & vOrdBan & " WHERE (IDAz=" & IDAz & ")"
			rs.open sql,conn
		end if
		%>
		<script language=javascript>top.location='index.asp?page=console&consoleact=5&IDB=<% response.write(IDB) %>&retforniIDsel=<% response.write(IDsel) %>&retforniopesel=<% response.write(opesel) %>#gridpass';</script>
		<%
end if
if tipoversa=1 then
	if IDsel=0 then
		xvdata=Date()
		xvimporto=0
		xvdescrizione=""
		xvOperazione=4
		%>
		<div style="position:absolute; top:4px; left:5px; width: 330px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#800000;background-color: #cccccc;">Nuovo versamento</div>
		<%
	else
		sql ="SELECT Banca1.Data, Banca1.Descrizione, Banca1.Operazione, Banca1.Dare FROM Banca1 WHERE (((Banca1.IDBanca1)=" & IDsel & "));"
		'response.write(sql)
		rs.open sql,conn
		xvdata=rs("Data")
		xvimporto=int(rs("Dare")*100)/100
		xvdescrizione=rs("Descrizione")
		rs.close
		%>
		<div style="position:absolute; top:4px; left:5px; width: 330px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">Modifica versamento</div>
		<%
	end if
	%>
	<form method="POST" id="formFRfat" action="InconsolebancaFRopera.asp?IDB=<% response.write(IDB) %>&opesel=<% response.write(opesel) %>&IDsel=<% response.write(IDsel) %>&FRtipo=1" style="font-family: Arial; font-size: 10px">
		<div style="position:absolute; top:25px; left:5px; width: 330px; height: 90px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;"></div>
		<div id="divvdata" style="position:absolute; top:25px; left:10px; width: 70px; height: 12px;">Data Fat.<div style="position:absolute; top:0px; left:50px;">
			<input type="text" class="data" id="vdata" name="vdata" size="8" style="padding:0; font-size: 10px; font-family: Arial; height:12px;background-color:#CCFF66;" value="<% response.write(xvdata) %>"></div></div>
		<div id="divvimporto" style="position:absolute; top:25px; left:147px; width: 70px; height: 12px;">Importo<div style="position:absolute; top:0px; left:51px;">
			<input type="text" id="vimporto"  name="vimporto" size="8" class="numeric" onblur="$(this).val($(this).val().replace('.',','));" style="padding:0; font-size: 10px; font-family: Arial; height:12px;background-color:#CCFF66;" value="<% response.write(xvimporto) %>"></div></div>
		<div id="divvdescrizione" style="position:absolute; top:42px; left:10px; width: 70px; height: 12px;">descriz.<div style="position:absolute; top:0px; left:50px;">
			<input type="text" id="vdescrizione" name="vdescrizione" size="43" maxlength="50" style="padding:0; font-size: 10px; font-family: Arial; height:12px;background-color:#CCFF66;" value="<% response.write(xvdescrizione) %>"></div></div>
		
		<div id="divvOperazione" style="position:absolute; top:60px; left:10px; width: 250px; height: 53px;">Tipo Versamento
		<div id="divvOperazione4" style="position:absolute; top:12px; left:0px; width: 110px; height: 12px; border : solid 1px #ffffff"><input type="radio" value="4" <% if xvOperazione=4 then response.write("checked ") end if %>name="vOperazione" ID="vOperazione" onclick="desnum2(4);" style="float: left; width:12px; height:12px">Versam.Contanti</div>
		<div id="divvOperazione9" style="position:absolute; top:12px; left:110px; width: 110px; height: 12px; border : solid 1px #ffffff"><input type="radio" value="9" <% if xvOperazione=9 then response.write("checked ") end if %>name="vOperazione" ID="vOperazione" onclick="desnum2(9);" style="float: left; width:12px; height:12px">Versam.Cessioni</div>
		<div id="divvOperazione7" style="position:absolute; top:26px; left:0px; width: 110px; height: 12px; border : solid 1px #ffffff"><input type="radio" value="7" <% if xvOperazione=7 then response.write("checked ") end if %>name="vOperazione" ID="vOperazione" onclick="desnum2(7);" style="float: left; width:12px; height:12px">Incasso POS</div>
		<div id="divvOperazione10" style="position:absolute; top:26px; left:110px; width: 110px; height: 12px; border : solid 1px #ffffff"><input type="radio" value="10" <% if xvOperazione=10 then response.write("checked ") end if %>name="vOperazione" ID="vOperazione" onclick="desnum2(10);" style="float: left; width:12px; height:12px">Effetti scontati</div>
		<div id="divvOperazione12" style="position:absolute; top:40px; left:0px; width: 110px; height: 12px; border : solid 1px #ffffff"><input type="radio" value="12" <% if xvOperazione=12 then response.write("checked ") end if %>name="vOperazione" ID="vOperazione" onclick="desnum2(12);" style="float: left; width:12px; height:12px">Incass.scadenze</div>
		<div id="divvOperazione18" style="position:absolute; top:40px; left:110px; width: 110px; height: 12px; border : solid 1px #ffffff"><input type="radio" value="18" <% if xvOperazione=18 then response.write("checked ") end if %>name="vOperazione" ID="vOperazione" onclick="desnum2(18);" style="float: left; width:12px; height:12px">Incass.bonifici</div>
		</div>
	
			
		<input type="hidden" id="confform" name="confform" value="mod">
		<input type="hidden" id="opevec" name="opevec" value="mod">
		<div class="tasto_base" style="top:45px; left:270px; width:60px;"><a href="#" onclick="$('#formFRfat').submit();">Salva</a></div>
	</form>
	<script language=javascript>desnum2(<% response.write(xvOperazione) %>);</script>
	<div class="tasto_base" style="top:65px; left:270px; width:60px;"><a href="#" onclick="location.href='InconsolebancaFRopera.asp?FRtipo=1&IDB=<% response.write(IDB) %>&IDsel=0&opesel=4'">New opera</a></div>

<div id="divFRopera1" style="position:absolute; top:125px; left:10px; width: 322px; height: 150px;">
	<iframe id="FRsub1" name="FRsub1" width="100%" height="100%" src="InconsolebancaFRoperaFRsub1.asp?IDsel=<% response.write(IDsel) %>&IDB=<% response.write(IDB) %>&frope=<% response.write(opesel) %>&FRTipo=0" marginwidth="1" marginheight="1" align="top" border="0" frameborder="0" scrolling="no"></iframe>
</div>

<div id="divFRopera2" style="position:absolute; top:295px; left:10px; width: 322px; height: 150px;">
	<iframe id="FRsub2" name="FRsub2" width="100%" height="100%" src="InconsolebancaFRoperaFRsub1.asp?IDsel=<% response.write(IDsel) %>&IDB=<% response.write(IDB) %>&frope=<% response.write(opesel) %>&FRTipo=1" marginwidth="1" marginheight="1" align="top" border="0" frameborder="0" scrolling="no"></iframe>
</div>

<%
else
	if IDsel=0 then
		xvdata=Date()
		xvdare=0
		xvavere=0
		xvdescrizione=""
		xvOperazione=11
		%>
		<div style="position:absolute; top:4px; left:5px; width: 330px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#800000;background-color: #cccccc;">Nuova operazione</div>
		<%
	else
		sql ="SELECT Banca1.Data, Banca1.Descrizione, Banca1.Operazione, Banca1.Dare, Banca1.Avere FROM Banca1 WHERE (((Banca1.IDBanca1)=" & IDsel & "));"
		rs.open sql,conn
		xvdata=rs("Data")
		xvdare=int(rs("Dare")*100)/100
		xvavere=int(rs("Avere")*100)/100
		xvdescrizione=rs("Descrizione")
		rs.close
		%>
		<div style="position:absolute; top:4px; left:5px; width: 330px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">Modifica operazione</div>
		<%
	end if

%>
	<form method="POST" id="formFRfat" action="InconsolebancaFRopera.asp?IDB=<% response.write(IDB) %>&opesel=<% response.write(opesel) %>&IDsel=<% response.write(IDsel) %>&FRtipo=1" style="font-family: Arial; font-size: 10px">
		<div style="position:absolute; top:25px; left:5px; width: 330px; height: 90px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;"></div>
		<div id="divvdata" style="position:absolute; top:25px; left:10px; width: 70px; height: 12px;">Data oper.<div style="position:absolute; top:0px; left:50px;">
			<input type="text" class="data" id="vdata" name="vdata" size="8" style="padding:0; font-size: 10px; font-family: Arial; height:12px;background-color:#CCFF66;" value="<% response.write(xvdata) %>"></div></div>
		<div id="divvdare" style="position:absolute; top:42px; left:10px; width: 70px; height: 12px;">Dare<div style="position:absolute; top:0px; left:50px;">
			<input type="text" id="vdare" name="vdare" size="8" style="padding:0; font-size: 10px; font-family: Arial; height:12px;background-color:#CCFF66;" value="<% response.write(xvdare) %>"></div></div>
		<div id="divvavere" style="position:absolute; top:42px; left:135px; width: 70px; height: 12px;">Avere<div style="position:absolute; top:0px; left:43px;">
			<input type="text" id="vavere" name="vavere" size="8" style="padding:0; font-size: 10px; font-family: Arial; height:12px;background-color:#CCFF66;" value="<% response.write(xvavere) %>"></div></div>
		<div id="divvdescrizione" style="position:absolute; top:59px; left:10px; width: 70px; height: 12px;">descriz.<div style="position:absolute; top:0px; left:50px;">
			<input type="text" id="vdescrizione" name="vdescrizione" size="43" maxlength="50" style="padding:0; font-size: 10px; font-family: Arial; height:12px;background-color:#CCFF66;" value="<% response.write(xvdescrizione) %>"></div></div>

		<div id="divvOperazione" style="position:absolute; top:76px; left:10px; width: 180px; height: 53px;">Tipo operazione
		<div id="divvOperazione5" style="position:absolute; top:12px; left:0px; width: 97px; height: 12px; border : solid 1px #ffffff"><input type="radio" value="5" <% if xvOperazione=5 then response.write("checked ") end if %>name="vOperazione" ID="vOperazione" onclick="desnum2(5);" style="float: left; width:12px; height:12px">Prelievi</div>
		<div id="divvOperazione11" style="position:absolute; top:12px; left:97px; width: 97px; height: 12px; border : solid 1px #ffffff"><input type="radio" value="11" <% if xvOperazione=11 then response.write("checked ") end if %>name="vOperazione" ID="vOperazione" onclick="desnum2(11);" style="float: left; width:12px; height:12px">Dare/Aver</div>
		</div>
	
			
		<input type="hidden" id="confform" name="confform" value="mod">
		<input type="hidden" id="opevec" name="opevec" value="mod">
		</font>
		<div class="tasto_base" style="top:45px; left:270px; width:60px;"><a href="#" onclick="$('#formFRfat').submit();">Salva</a></div>
		</div>
	</form>
	<div id="tastodisadare" style="display:none; position:absolute;background-color: #ffffff;  top:42px; left:55px; width: 47px; height: 13px;"></div>
	<script language=javascript>desnum2(<% response.write(xvOperazione) %>);</script>
	<div class="tasto_base" style="top:65px; left:270px; width:60px;"><a href="#" onclick="location.href='InconsolebancaFRopera.asp?FRtipo=1&IDB=<% response.write(IDB) %>&&IDsel=0&opesel=11'">New opera</a></div>


<%
end if
vMark=false
if (opesel>0 and opesel<4) then
	sql="SELECT Data, Mark, Estratto FROM Banca2 WHERE (IDBanca2 = " & IDSel & ")"
	rs.open sql,conn
	if not rs.EOF then
		if rs("Estratto")<>0 then 
			vMark=true 
		end if
	end if
	rs.close
end if
if (opesel>3 and opesel<19) then
	vMark=true
end if
%>
<div id="divcdataest" style="position:absolute; top:455px; left:5px; width: 330px; height: 25px;border : 1px solid #000000; background-color: #cccccc; ">Data Default
	<div style="position:absolute; top:5px;left: 70px"><input type="text" name="cdataest" ID="cdataest" size="10" style="font-family: Arial; font-size: 10px" value="<% response.write(cdataest) %>"></div>
	<div style="position:absolute; top:5px;left: 170px; cursor: pointer;"><img border="0" src="images/tastoverdeprev.jpg" width="20" height="17" onclick="datacamb(2)"></div>
	<div style="position:absolute; top:5px;left: 210px; cursor: pointer;"><img border="0" src="images/tastoverdenext.jpg" width="20" height="17" onclick="datacamb(1)"></div>
	<div class="tasto_base" style="top:5px; left:245px; width:65px; <% if vMark then response.write("background:#ff6600;") end if %>"><a href="#" onclick="location.href='InconsolebancaFRopera.asp?IDsel=<% response.write(IDsel) %>&Mark=<% response.write(vnoMark) %>&IDB=<% response.write(IDB) %>&CDE=' + $('#cdataest').val() +'&opesel=<% response.write(opesel) %>&FRtipo=1'"><% if vMark then response.write("OUT") else response.write("IN") end if %> Estratto</a></div>

</div>

<div class="tasto_base" style="top:85px; left:270px; width:60px;"><a href="#" onclick="$('#tastodisadel').css('display','block'); $('#tastoconfdel').css('display','block'); $('#tastoconfdel').animate({ width:'250'}, 1000);">Cancella</a></div>

<div id="tastodisadel" style="display:none; position:absolute; filter: alpha(opacity=0); -moz-opacity: 1.0; opacity: 1.0; background-color: #EEEEEE; top:0px; left:0px; width: 340px; height: 485px"></div>
<div id="tastoconfdel" style="display:none; position:absolute;background-color: #ffffff; top:110px; right:0px; width: 0px; height: 50px; ">
<div style="position:absolute; top:10px; left:10px;">Confermi cancellazione opeazione ?</div><font size="2"><div style="position:absolute; top:25px; left:50px; width: 20px; height: 15px; background: #336600; color=#FFFFFF;text-align:center;">
<a href="#" style="text-decoration : none; color=#FFFFFF;" onclick="location.href='InconsolebancaFRopera.asp?actfor=1&IDD=<% response.write(IDD) %>&opesel=<% response.write(opesel) %>&IDsel=<% response.write(IDsel) %>&FRtipo=1'">SI</a></div>
<div style="position:absolute; top:25px; left:100px; width: 20px; height: 15px ;background: #800000;text-align:center;">
<a href="#" style="text-decoration : none; color=#FFFFFF;" onclick="$('#tastoconfdel').animate({ width:'0'}, 1000, function() {$('#tastodisadel').css('display','none'); $('#tastoconfdel').css('display','none');});">NO</a></div></font>
</div>
<%
if mid(accesstxt,42,1)="0" then 
	%>
	<div style="position:absolute; filter: alpha(opacity=0); -moz-opacity: 1.0; opacity: 1.0; background-color: #EEEEEE; top:0px; left:0px; width: 280px; height: 540px;"></div>
	<%
end if
%>