<script language=javascript>
memdivope=""
function desnum(occ){
//alert(occ);
	$("#divvnum").css("display","none");
	$("#divvdata").css("display","none");
	$("#divvdare").css("display","none");
	$("#divvavere").css("display","none");
	$("#divvimporto").css("display","block");
	$("#divvbanca").css("display","block");
	$("#divvOperazione"+memdivope).css("background-color","") 
	$("#divvOperazione"+occ).css("background-color","#CCFF66") 
	memdivope=occ;
	if (occ==1)  {
		$("#divvnum").css("display","block");
		$("#divvdata").css("display","block");
	};
	if (occ==2) {
		$("#divvdata").css("display","block");
	};
	if (occ==7) {
		$("#divvbanca").css("display","none");
	}
	if (occ==8) {
		$("#divvdare").css("display","block");
		$("#divvavere").css("display","block");
		$("#divvimporto").css("display","none");
		$("#divvbanca").css("display","none");
	}
};
function chadata(vdd) {
	if ($("#vdata").val() == '') {
		$("#vdata").val(vdd);
	};
};
</script>
<%
	if request.form("confform")="mod" then
		vOperazione=request.form("vOperazione")
		if IDsel=0 then
			if vOperazione<4 then
				vdata=cdate(request.form("VData"))
				vDataEmis=cdate(request.form("vDataFat"))
				sql="INSERT INTO Banca2 ( IDBanca, Data, DataEmissione, Importo, Numero, Descrizione, Operazione, IDDitta, IDAz ) VALUES (" & request.form("vBanca") & ",'" & DateForSQL(vdata) & "','" & DateForSQL(vDataEmis) & "'," & replace(int(csng("0" & request.form("VImporto"))*100)/100,",",".") & ",'" & trim(left(request.form("vNum") & "     ",5)) & "','" & trim(replace(request.form("vDescrizione"), "'", "''")) & "'," & vOperazione & "," & IDD & "," & IDAz & ");"
				rs.open sql,conn
				sql = "SELECT Max(Banca2.IDBanca2) AS IDMM FROM Banca2;"
				rs.open sql,conn
				IDSel=clng("0" & rs("IDMM"))
				rs.close
			else
				vdata=cdate(request.form("vDataFat"))
				if vOperazione=7 then
					xximpo=replace(int(csng("0" & request.form("VImporto"))*100)/100,",",".")
				else
					xximpo=replace(int(csng("0" & request.form("VAvere"))*100)/100,",",".")
				end if
				sql="INSERT INTO Mastro ( Data, Dare, Avere, Descrizione, Operazione, IDDitta, IDAz ) VALUES ('" & DateForSQL(vdata) & "'," & replace(int(csng("0" & request.form("VDare"))*100)/100,",",".") & "," & xximpo & ",'" & trim(replace(request.form("vDescrizione"), "'", "''")) & " '," & vOperazione & "," & IDD & "," & IDAz & ");"
				rs.open sql,conn
				sql = "SELECT Max(Mastro.IDMastro) AS IDMM FROM Mastro;"
				rs.open sql,conn
				IDSel=clng("0" & rs("IDMM"))
				rs.close

			end if
		else
			if vOperazione<4 then
				vdata=cdate(request.form("VData"))
				vDataEmis=cdate(request.form("vDataFat"))
				if opesel>3 then
					sql ="DELETE FROM Mastro WHERE (((Mastro.IDMastro)=" & IDSel & "));"
					rs.open sql,conn
					sql="INSERT INTO Banca2 ( IDBanca, Data, DataEmissione, Importo, Numero, Descrizione, Operazione, IDDitta, IDAz ) VALUES (" & request.form("vBanca") & ",'" & DateForSQL(vdata) & "','" & DateForSQL(vDataEmis) & "'," & replace(int(csng("0" & request.form("VImporto"))*100)/100,",",".") & ",'" & trim(left(request.form("vNum") & "     ",5)) & "','" & trim(replace(request.form("vDescrizione"), "'", "''")) & "'," & vOperazione & "," & IDD & "," & IDAz & ");"
					rs.open sql,conn
					sql = "SELECT Max(Banca2.IDBanca2) AS IDMM FROM Banca2;"
					rs.open sql,conn
					IDSel=clng("0" & rs("IDMM"))
					rs.close
				else
					sql="UPDATE Banca2 SET Banca2.IDBanca = " & request.form("vBanca") & ", Banca2.Data = '" & DateForSQL(vdata) & "', Banca2.DataEmissione = '" & DateForSQL(vDataEmis) & "', Banca2.Descrizione = '" & trim(replace(request.form("vDescrizione"), "'", "''")) & "', Banca2.Importo = " & replace(int(csng("0" & request.form("VImporto"))*100)/100,",",".") & ", Banca2.Operazione = " & vOperazione & ", Banca2.Numero = '" & trim(left(request.form("vNum") & "     ",5)) & "', Banca2.IDDitta = " & IDD & " WHERE (((Banca2.IDBanca2)=" & IDSel & "));"
					rs.open sql,conn
				end if
			else
				if vOperazione=7 then
					xximpo=replace(int(csng("0" & request.form("VImporto"))*100)/100,",",".")
				else
					xximpo=replace(int(csng("0" & request.form("VAvere"))*100)/100,",",".")
				end if
				vdata=cdate(request.form("vDataFat"))
				if opesel<4 then
					sql ="DELETE FROM Banca2 WHERE (((Banca2.IDBanca2)=" & IDSel & "));"
					rs.open sql,conn
					sql="INSERT INTO Mastro ( Data, Dare, Avere, Descrizione, Operazione, IDDitta, IDAz ) VALUES ('" & DateForSQL(vdata) & "'," & replace(int(csng("0" & request.form("VDare"))*100)/100,",",".") & "," & xximpo & ",'" & trim(replace(request.form("vDescrizione"), "'", "''")) & " '," & vOperazione & "," & IDD & "," & IDAz & ");"
					rs.open sql,conn
					sql = "SELECT Max(Mastro.IDMastro) AS IDMM FROM Mastro;"
					response.write(sql)	
					rs.open sql,conn
					IDSel=clng("0" & rs("IDMM"))
					rs.close
				else
					sql="UPDATE Mastro SET Mastro.Data = '" & DateForSQL(vdata) & "', Mastro.Descrizione = '" & trim(replace(request.form("vDescrizione"), "'", "''")) & "', Mastro.Dare = " & replace(int(csng("0" & request.form("VDare"))*100)/100,",",".") & ", Mastro.Avere = " & xximpo & ", Mastro.Operazione = " & vOperazione & ", Mastro.IDDitta = " & IDD & " WHERE (((Mastro.IDMastro)=" & IDSel & "));"
					rs.open sql,conn
				end if
			end if
		
		end if
		%>
		<script language=javascript>top.location='index.asp?page=console&consoleact=4&IDD=<% response.write(IDD) %>&retforniIDsel=<% response.write(IDSel) %>&retforniopesel=<% response.write(vOperazione) %>&FRtipo=1';</script>
		<%
	end if

if opesel>0 then
	actfor=cint("0" & request.querystring("actfor"))
	if actfor=1 then
		if opesel<4 then
			sql ="DELETE FROM Banca2 WHERE (((Banca2.IDBanca2)=" & IDSel & "));"
		else
			sql ="DELETE FROM Mastro WHERE (((Mastro.IDMastro)=" & IDSel & "));"
		end if
		rs.open sql,conn
		%>
		<script language=javascript>top.location='index.asp?page=console&consoleact=4&IDD=<% response.write(IDD) %>';</script>
		<%

	end if
	xvDataFat=Date()
	xvData=Date()
	xvImporto=0
	xvNum=""
	xvDescrizione=""
	xvBanca=1
	xvDare=0
	xvAvere=0
	xvOperazione=1
	if IDsel>0 then
		if opesel<4 then
			sql = "SELECT Banca2.IDBanca, Banca2.Data, Banca2.Descrizione, Banca2.Operazione, Banca2.DataEmissione, Banca2.Importo, Banca2.Numero, Banca2.Estratto, Banca2.Mark, Banca2.OrdBan FROM Banca2 WHERE (((Banca2.IDBanca2)=" & IDsel & "));"
			rs.open sql,conn
			xvDataFat=rs("DataEmissione")
			xvData=rs("Data")
			xvImporto=csng("0" & rs("Importo"))
			xvNum=rs("Numero")
			xvDescrizione=rs("Descrizione")
			xvBanca=clng("0" & rs("IDBanca"))
			xvOperazione=rs("Operazione")
			rs.close
		else
			sql = "SELECT Mastro.Operazione, Mastro.Data, Mastro.Descrizione, Mastro.Dare, Mastro.Avere, Mastro.IDDitta FROM Mastro WHERE (((Mastro.IDMastro)=" & IDsel & "));"
			rs.open sql,conn
			xvDataFat=rs("Data")
			xvData=rs("Data")
			xvDare=rs("Dare")
			xvAvere=rs("Avere")
			xvDescrizione=rs("Descrizione")
			xvOperazione=rs("Operazione")
			xvImporto=xvAvere
			rs.close
		end if
		%>
		<div style="position:absolute; top:4px; left:5px; width: 475px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">Modifica Pagamento</div>
		<%
	else
		%>
		<div style="position:absolute; top:4px; left:5px; width: 475px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#800000;background-color: #cccccc;">Nuovo Pagamento</div>
		<%		
	end if

	%>
<form method="POST" id="formFRpaga" action="InconsoleforniFRopera.asp?IDD=<% response.write(IDD) %>&opesel=<% response.write(opesel) %>&IDsel=<% response.write(IDsel) %>&FRtipo=1" style="border-style:solid; border-width:0; font-family: Arial; font-size: 10px;color:#000000;">
	<div style="position:absolute; top:26px; left:5px; width: 390px; height: 80px;background-color:#cccccc; border: 1px solid #666666;"></div>

	<div id="divvDataFat" style="position:absolute; top:30px; left:10px; width: 90px; height: 12px;">Data Emissione<div style="position:absolute; top:0px; left:80px;">
		<input type="text" class="data" id="vDataFat" name="vDataFat" size="8" style="padding:0; font-size: 10px; font-family: Arial; height:12;background-color:#CCFF66;" value="<% response.write(xvDataFat) %>" onchange="$('#vdata')val($(this).val())"></div></div>
	<div id="divvdata" style="position:absolute; top:30px; left:150px; width: 90px; height: 12px;">Data Effetto<div style="position:absolute; top:0px; left:70px;">
		<input type="text" class="data" id="vdata" name="vdata" size="8" style="padding:0; font-size: 10px; font-family: Arial; height:12;background-color:#CCFF66;" value="<% response.write(xvdata) %>"></div></div>
	<div id="divvimporto" style="position:absolute; top:47px; left:10px; width: 70px; height: 12px;">Importo<div style="position:absolute; top:0px; left:80px;">
		<input type="text" id="vimporto" name="vimporto" class="numeric" onblur="$(this).val($(this).val().replace('.',','));" size="8" style="padding:0; font-size: 10px; font-family: Arial; height:12;background-color:#CCFF66;" value="<% response.write(xvimporto) %>"></div></div>
	<div id="divvnum" style="position:absolute; top:47px; left:150px; width: 90px; height: 12px;">Num.Assegno<div style="position:absolute; top:0px; left:70px;">
		<input type="text" id="vNum" name="vNum" size="10" maxlength="10" style="padding:0; font-size: 10px; font-family: Arial; height:12;background-color:#CCFF66;" value="<% response.write(xvNum) %>"></div></div>
	<div id="divvdare" style="position:absolute; top:47px; left:10px; width: 70px; height: 12px;">Dare<div style="position:absolute; top:0px; left:80px;">
		<input type="text" id="vdare" name="vdare" class="numeric" onblur="$(this).val($(this).val().replace('.',','));" size="8" style="padding:0; font-size: 10px; font-family: Arial; height:12;background-color:#CCFF66;" value="<% response.write(xvdare) %>"></div></div>
	<div id="divvavere" style="position:absolute; top:47px; left:150px; width: 90px; height: 12px;">Avere<div style="position:absolute; top:0px; left:70px;">
		<input type="text" id="vavere" name="vavere" class="numeric" onblur="$(this).val($(this).val().replace('.',','));" size="8" style="padding:0; font-size: 10px; font-family: Arial; height:12;background-color:#CCFF66;" value="<% response.write(xvavere) %>"></div></div>
	<div id="divvdescrizione" style="position:absolute; top:64px; left:10px; width: 70px; height: 12px;">descriz.<div style="position:absolute; top:0px; left:80px;">
		<input type="text" id="vdescrizione" name="vdescrizione" size="50" maxlength="50" style="padding:0; font-size: 10px; font-family: Arial; height:12;background-color:#CCFF66;" value="<% response.write(xvdescrizione) %>"></div></div>
	<div id="divvbanca" style="position:absolute; top:81px; left:10px; width: 70px; height: 12px;">Banca<div style="position:absolute; top:0px; left:80px;">
        <select name="vbanca" ID="vbanca" style="font-family: Arial; font-size: 10px; border-style: solid; border-width: 0;background-color:#CCFF66;" tabindex="2">
        <option value="0">Seleziona...</option>
        <%
        sql="SELECT Banca.IDBanca, Banca.Banca FROM Banca WHERE (IDAz=" & IDAz & ")"
        rs.open sql,conn
        do while not rs.EOF
        %>
        <option value="<% response.write(rs("IDBanca")) %>" <% if xvBanca=clng("0" & rs("IDBanca")) then response.write("selected") end if %>><% response.write(left(rs("Banca"),24)) %></option>
        <%
        rs.movenext
        loop
        rs.close
        %>
        </select>
	</div></div>
	<div style="position:absolute; top:110px; left:5px; width: 390px; height: 30px;background-color:#cccccc; border: 1px solid #666666;"></div>

	<div id="divvOperazione" style="position:absolute; top:110px; left:10px; width: 350px; height: 30px;">Tipo Pagamento
	<div id="divvOperazione1" style="position:absolute; top:12px; left:0px; width: 75px; height: 15px; border : solid 1px #ffffff"><input type="radio" value="1" <% if xvOperazione=1 then response.write("checked ") end if %>name="vOperazione" ID="vOperazione" onclick="desnum(1);" style="float: left; width:12px; height:12px;">Assegno</div>
	<div id="divvOperazione2" style="position:absolute; top:12px; left:75px; width: 75px; height: 15px; border : solid 1px #ffffff"><input type="radio" value="2" <% if xvOperazione=2 then response.write("checked ") end if %>name="vOperazione" ID="vOperazione" onclick="desnum(2);" style="float: left; width:12px; height:12px">Ri.Ba.</div>
	<div id="divvOperazione3" style="position:absolute; top:12px; left:150px; width: 75px; height: 15px; border : solid 1px #ffffff"><input type="radio" value="3" <% if xvOperazione=3 then response.write("checked ") end if %>name="vOperazione" ID="vOperazione" onclick="desnum(3);" style="float: left; width:12px; height:12px">Bonifico</div>
	<div id="divvOperazione7" style="position:absolute; top:12px; left:225px; width: 75px; height: 15px; border : solid 1px #ffffff"><input type="radio" value="7" <% if xvOperazione=7 then response.write("checked ") end if %>name="vOperazione" ID="vOperazione" onclick="desnum(7);" style="float: left; width:12px; height:12px">Contanti</div>
	<div id="divvOperazione8" style="position:absolute; top:12px; left:300px; width: 75px; height: 15px; border : solid 1px #ffffff"><input type="radio" value="8" <% if xvOperazione=8 then response.write("checked ") end if %>name="vOperazione" ID="vOperazione" onclick="desnum(8);" style="float: left; width:12px; height:12px">Dare/Avere</div>
	</div>
	
	
	
	<input type="hidden" id="confform" name="confform" value="mod">
	<div class="tasto_base" style="top:30px; left:400px; width: 80px;"><a href="#" onclick="$('#formFRpaga').submit();">Salva</a></div>
	
	
</form>
<script language=javascript>desnum(<% response.write(xvOperazione) %>);</script>
<div class="tasto_base" style="top:50px; left:400px; width: 80px;"><a href="#" onclick="location.href='InconsoleforniFRopera.asp?IDD=<% response.write(IDD) %>&opesel=1&IDsel=0&FRtipo=1'">New Paga.</a></div>
<div class="tasto_base" style="top:70px; left:400px; width: 80px;"><a href="#" onclick="$('#tastodisadel').css('display','block'); $('#tastoconfdel').css('display','block'); $('#tastoconfdel').animate({ width:'250'}, 1000);">Cancella</a></div>
<div class="tasto_base" style="top:90px; left:400px; width: 80px;"><a href="#" onclick="top.location.href='index.asp?page=console&consoleact=4&IDD=<% response.write(IDD) %>'">Torna menu</a></div>



<div id="divFRopera2" style="position:absolute; top:155px; left:10px; width: 440px; height: 240px;">
	<iframe id="FRsub2" name="FRsub2" width="440" height="220" src="InconsoleforniFRoperaFRlistpaga.asp?IDFat=<% response.write(IDsel) %>&IDD=<% response.write(IDD) %>&opesel=<% response.write(opesel) %>&retforniIDsel=<% response.write(retforniIDsel) %>&retforniopesel=<% response.write(retforniopesel) %>" marginwidth="1" marginheight="1" align="top" border="0" frameborder="0" scrolling="no"></iframe>
</div>


<div id="tastodisadel" style="display:none; position:absolute; filter: alpha(opacity=0); -moz-opacity: 1.0; opacity: 1.0; background-color: #EEEEEE; top:5px; left:5px; width: 448px; height: 395px"></div>
<div id="tastoconfdel" style="display:none; position:absolute;background-color:#ffffff; top:110px; right:0px; width: 0px; height: 50px; ">
<div style="position:absolute; top:10px; left:10px;">Confermi cancellazione pagamento ?</div><font size="2"><div style="position:absolute; top:25px; left:50px; width: 20px; height: 15px; background: #336600; color=#FFFFFF;text-align:center;">
<a href="#" style="text-decoration : none; color=#FFFFFF;" onclick="location.href='InconsoleforniFRopera.asp?actfor=1&IDD=<% response.write(IDD) %>&opesel=<% response.write(opesel) %>&IDsel=<% response.write(IDsel) %>&FRtipo=1'">SI</a></div>
<div style="position:absolute; top:25px; left:100px; width: 20px; height: 15px ;background: #800000;text-align:center;">
<a href="#" style="text-decoration : none; color=#FFFFFF;" onclick="$('#tastoconfdel').animate({ width:'0'}, 1000, function() {$('#tastodisadel').css('display','none'); $('#tastoconfdel').css('display','none');});">NO</a></div></font>
</div>


<%
end if
if mid(accesstxt,32,1)="0" then 
	%>
	<div style="position:absolute; filter: alpha(opacity=0); -moz-opacity: 1.0; opacity: 1.0; background-color: #EEEEEE; top:0px; left:0px; width: 460px; height: 400px;"></div>
	<%
end if
%>