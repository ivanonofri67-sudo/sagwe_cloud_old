<script language=javascript>
function calciva2(ivabase,ope) {
	//alert(ope);
	if (ope==1) {
		
		if ($('#vimporto').val()==0) {
			var impo=''+ Math.round($('#vimpnoiv').val().replace(',','.')*((ivabase/100)+1)*100)/100
			$('#vimporto').val(impo.replace('.',','));
		}else{
			if (Math.round($('#vimporto').val().replace(',','.')*100)/100 != Math.round($('#vimpnoiv').val().replace(',','.')*((ivabase/100)+1)*100)/100){
				$('#vimporto').css('background','#FF3300');
			}
		};
	} else {
		if ($('#vimpnoiv').val()==0) {
			var impo=''+ Math.round($('#vimporto').val().replace(',','.')/((ivabase/100)+1)*100)/100
			$('#vimpnoiv').val(impo.replace('.',','));
		}else{
			if (Math.round($('#vimpnoiv').val().replace(',','.')*100)/100 != Math.round($('#vimporto').val().replace(',','.')/((ivabase/100)+1)*100)/100){
				$('#vimpnoiv').css('background','#FF3300');
			}
		};
	}
};
function calciva3(ivabase,ope) {
	//alert(ope);
	if (ope==1) {
		var impo=''+ Math.round($('#vimporto').val().replace(',','.')/((ivabase/100)+1)*100)/100
		$('#vimpnoiv').val(impo.replace('.',','));
		$('#vimpnoiv').css('background','#ffffff');	
	} else {
		var impo=''+ Math.round($('#vimpnoiv').val().replace(',','.')*((ivabase/100)+1)*100)/100
		$('#vimporto').val(impo.replace('.',','));
		$('#vimporto').css('background','#ffffff');	
	}
};




</script>

<%
if opesel=0 then
	actfor=cint("0" & request.querystring("actfor"))
	if actfor=1 then
		sql="SELECT IDFat FROM Merce WHERE (IDFat = " & IDSel & ")"
		rs.open sql,conn
		if not rs.eof then
			rs.close
			sql ="DELETE FROM Merce WHERE (((Merce.IDFat)=" & IDSel & "));"
			'response.write(sql )
			rs.open sql,conn
		else
			rs.close
		end if
		sql ="DELETE FROM Fatture WHERE (((Fatture.IDMastro)=" & IDSel & "));"
		rs.open sql,conn
		%>
		<script language=javascript>top.location='index.asp?page=console&consoleact=4&IDD=<% response.write(IDD) %>';</script>
		<%

	end if
	if request.form("confform")="mod" then
		vdata=cdate(request.form("VData"))
		if IDsel=0 then
			'txData="'" & right("0"& day(cdate(request.form("VData"))),2) & "/" & right("0"& month(cdate(request.form("VData"))),2) & "/" & year(cdate(request.form("VData"))) & "'"
			sql = "INSERT INTO Fatture ( IDDitta, Data, NumeroFat, impnoiv, Importo, Descrizione, Genere, IDAz ) VALUES(" & IDD & ", '" & DateForSQL(vdata) & "', '" & trim(replace(request.form("VNumero"), "'", "''")) & "', " & replace(int(csng(" " & request.form("vimpnoiv"))*100)/100,",",".") & ", " & replace(int(csng(" " & request.form("VImporto"))*100)/100,",",".") & ", '" & trim(replace(request.form("VDescrizione"), "'", "''")) & " ', " & request.form("vGenere") & "," & IDAz & ");"
			rs.open sql,conn
			sql = "SELECT Max(Fatture.IDMastro) AS IDMM FROM Fatture;"
			rs.open sql,conn
			IDSel=clng("0" & rs("IDMM"))
			rs.close
		else
			'txData="'" & right("0"& day(cdate(request.form("VData"))),2) & "/" & right("0"& month(cdate(request.form("VData"))),2) & "/" & year(cdate(request.form("VData"))) & "'"
			sql = "UPDATE Fatture SET Fatture.NumeroFat = '" & trim(replace(request.form("VNumero"), "'", "''")) & "', Fatture.impnoiv = " &  replace(int(csng(" " & request.form("vimpnoiv"))*100)/100,",",".") & ", Fatture.Importo = " &  replace(int(csng(" " & request.form("VImporto"))*100)/100,",",".") & ", Fatture.Data = '" & DateForSQL(vdata) & "', Fatture.Descrizione = '" & trim(replace(request.form("VDescrizione"), "'", "''")) & " ', Fatture.Genere = " & request.form("vGenere") & " WHERE (((Fatture.IDMastro)=" & IDSel & "));"
			rs.open sql,conn
		
		end if
		%>
		<script language=javascript>top.location='index.asp?page=console&consoleact=4&IDD=<% response.write(IDD) %>&retforniIDsel=<% response.write(IDSel) %>&retforniopesel=0&FRtipo=1';</script>
		<%
	end if
	if IDsel=0 then
		sql="SELECT Tipo FROM Ditte WHERE (IDDitta = " & IDD & ")"
		rs.open sql,conn
		if not rs.EOF then
			xvGenere =cint("0" & rs("Tipo"))
		end if
		rs.close
		xvdata = date()
		xvnumero = ""
		xvimporto = 0
		xvimpnoiv = 0
		xvdescrizione = ""
		%>
		<div style="position:absolute; top:4px; left:5px; width: 475px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#800000;background-color: #cccccc;">Nuova Fattura</div>
		<%
	else
		sql="SELECT Fatture.IDMastro, Fatture.NumeroFat, Fatture.Impnoiv, Fatture.Importo, Fatture.Data, Fatture.Descrizione, Fatture.Genere FROM Fatture WHERE (((Fatture.IDDitta)=" & IDD & ") and ((Fatture.IDMastro)=" & IDSel & "));"
		'response.write(sql)
		rs.open sql,conn
		if not rs.EOF then
			xvdata = rs("Data")
			xvnumero = trim(rs("NumeroFat"))
			xvimporto = rs("Importo")
			xvimpnoiv = rs("impnoiv")
			xvdescrizione = trim(rs("Descrizione"))
			xvGenere = cint("0" & rs("Genere"))
		end if
		rs.close
		%>
		<div style="position:absolute; top:4px; left:5px; width: 475px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">Modifica Fattura</div>
		<%		
	end if
	sql="SELECT ivabase FROM Proggressivi WHERE (IDAz=" & IDAz & ")"
	rs.open sql,conn
	if not rs.EOF then
		ivabase=cint("0" & rs("ivabase"))
	end if
	rs.close
	%>




<form method="POST" id="formFRfat" action="InconsoleforniFRopera.asp?IDD=<% response.write(IDD) %>&opesel=<% response.write(opesel) %>&IDsel=<% response.write(IDsel) %>&FRtipo=1" style="font-family: Arial; font-size: 10px">
	<div style="position:absolute; top:26px; left:5px; width: 370px; height: 65px;background-color:#cccccc;"></div>
	<div id="divvdata" style="position:absolute; top:30px; left:10px; width: 70px; height: 12px;">Data Fat.<div style="position:absolute; top:0px; left:55px;">
		<input type="text" class="data" id="vdata" name="vdata" size="8" style="padding:0; font-size: 10px; font-family: Arial; height:12px;background-color:#CCFF66;" value="<% response.write(xvdata) %>"></div></div>
	<div id="divvnumero" style="position:absolute; top:30px; left:130px; width: 70px; height: 12px;">Num.Fatt.<div style="position:absolute; top:0px; left:50px;">
		<input type="text" id="vnumero" name="vnumero" size="8" style="padding:0; font-size: 10px; font-family: Arial; height:12px;background-color:#CCFF66;" value="<% response.write(xvnumero) %>"></div></div>
	<div id="divvGenere" style="position:absolute; top:30px; left:245px; width: 70px; height: 12px;">Genere<div style="position:absolute; top:15px; left:0px;">
		<select size="1" name="vGenere" style="padding:0; font-size: 10px; font-family: Arial; height:14;background-color:#CCFF66;">
	    	<option <% if xvGenere=0 then response.write("selected") end if %> value="0">Seleziona ...</option>
        	<%
        	sql = "SELECT IdFatGenere, Genere FROM FatGenere WHERE (IDAz=" & IDAz & ")"
			rs.open sql,conn
			do while not rs.eof
        		%>
        		<option <% if xvGenere =clng("0" & rs("IdFatGenere")) then response.write("selected") end if %> value="<% response.write(clng("0" & rs("IdFatGenere"))) %>"><% response.write(rs("Genere")) %></option>
        		<%
        	rs.movenext
        	loop
        	rs.close
        	%>
        </select>
		</div></div>	
	<div id="divvimpnoiv" style="position:absolute; top:47px; left:10px; width: 70px; height: 12px;">Imponibile<div style="position:absolute; top:0px; left:55px;">
		<input type="text" id="vimpnoiv" name="vimpnoiv" size="8" class="numeric" onblur="$(this).val($(this).val().replace('.',',')); calciva2(<% response.write(ivabase) %>,1);" onDblClick="calciva3(<% response.write(ivabase) %>,1);" style="padding:0; font-size: 10px; font-family: Arial; height:12;background-color:#CCFF66;" value="<% response.write(xvimpnoiv) %>"></div></div>
	
	<div id="divvimporto" style="position:absolute; top:47px; left:130px; width: 70px; height: 12px;">totale<div style="position:absolute; top:0px; left:50px;">
		<input type="text" id="vimporto" name="vimporto" size="8" class="numeric" onblur="$(this).val($(this).val().replace('.',',')); calciva2(<% response.write(ivabase) %>,2);" onDblClick="calciva3(<% response.write(ivabase) %>,2);" style="padding:0; font-size: 10px; font-family: Arial; height:12;background-color:#CCFF66;" value="<% response.write(xvimporto) %>"></div></div>

	<div id="divvdescrizione" style="position:absolute; top:64px; left:10px; width: 70px; height: 12px;">descriz.<div style="position:absolute; top:0px; left:55px;">
		<input type="text" id="vdescrizione" name="vdescrizione" size="50"  maxlength="50" style="padding:0; font-size: 10px; font-family: Arial; height:12;background-color:#CCFF66;" value="<% response.write(xvdescrizione) %>"></div></div>
	
		
	<input type="hidden" id="confform" name="confform" value="mod">
	<input type="hidden" id="opevec" name="opevec" value="mod">
	</font>
	<div class="tasto_base" style="top:30px; left:400px; width: 80px;"><a href="#" onclick="$('#formFRfat').submit();">Salva</a></div>

	
	
</form>
<% if IDsel>0 then %>
<div class="tasto_base" style="top:55px; left:400px; width: 80px;"><a href="#" onclick="location.href='InconsoleforniFRopera.asp?IDD=<% response.write(IDD) %>&opesel=0&IDsel=0&FRtipo=1'">New Fatt.</a></div>
<div class="tasto_base" style="top:80px; left:400px; width: 80px;"><a href="#" onclick="FRsub1.location.href='InconsoleforniFRoperaFRfotofat.asp?IDFat=<% response.write(IDSel) %>'">Arch.Foto</a></div>
<div class="tasto_base" style="top:105px; left:400px; width: 80px;"><a href="#" onclick="FRsub1.location.href='InconsoleforniFRoperaFRcodebar.asp?IDFat=<% response.write(IDSel) %>'">Code.BAR</a></div>
<div class="tasto_base" style="top:130px; left:400px; width: 80px;"><a href="#" onclick="$('#tastodisadel').css('display','block'); $('#tastoconfdel').css('display','block'); $('#tastoconfdel').animate({ width:'250'}, 1000);">Cancella</a></div>

<div class="tasto_base" ID="insartins" style="top:105px; left:5px; width: 80px;"><a href="#" onclick="$('#tornamenufo1').css('display','none');$('#insartins').css('display','none');$('#insartesc').css('display','block'); $('#divFRopera1').css('display','block'); $('#divFRopera2x').css('top','325px'); $('#divFRopera2').css('height','120px'); $('#FRsub2').css('height','120px'); FRsub2.location.href='InconsoleforniFRoperaFRlistarti.asp?IDFat=<% response.write(IDsel) %>&IDD=<% response.write(IDD) %>&height=70'">Inserisci articoli</a></div>
<div class="tasto_base" ID="tornamenufo1" style="top:130px; left:5px; width: 80px;"><a href="#" onclick="top.location.href='index.asp?page=console&consoleact=4&IDD=<% response.write(IDD) %>'">Torna menu</a></div>


<div id="divFRopera1" style="position:absolute; display:none; top:100px; left:5px; width: 370px; height: 220px; border: solid 1px #FFFFFF;">
	<iframe id="FRsub1" name="FRsub1" width="100%" height="100%" src="InconsoleforniFRoperaFRinsarti.asp?IDFat=<% response.write(IDsel) %>&IDD=<% response.write(IDD) %>" marginwidth="1" marginheight="1" align="top" border="0" frameborder="0" scrolling="no"></iframe>
</div>

<% end if %>
<div id="divFRopera2x" style="position:absolute; display:block; top:225px; left:0px; width: 460px;">
<div id="divFRopera2" style="position:absolute; top:15px; left:10px; width: 440px; height: 220px;">
	<iframe id="FRsub2" name="FRsub2" width="100%" height="100%" src="InconsoleforniFRoperaFRlistarti.asp?IDFat=<% response.write(IDsel) %>&IDD=<% response.write(IDD) %>" marginwidth="1" marginheight="1" align="top" border="0" frameborder="0" scrolling="no"></iframe>
</div>
</div>
<div ID="insartesc" style="display:none;">
<div class="tasto_base" style="top:190px; left:400px; width: 80px;"><a href="#" onclick="top.location.href='index.asp?IDD=<% response.write(IDD) %>&page=INfornitori'">Torna menu</a></div>
<div class="tasto_base" style="top:220px; left:400px; width: 80px;"><a href="#" onclick="$('#tornamenufo1').css('display','block');$('#insartins').css('display','block');$('#insartesc').css('display','none');$('#divFRopera1').css('display','none'); $('#divFRopera2x').css('top','225px'); $('#divFRopera2').css('height','220px'); $('#FRsub2').css('height','220px'); FRsub2.location.href='InconsoleforniFRoperaFRlistarti.asp?IDFat=<% response.write(IDsel) %>&IDD=<% response.write(IDD) %>&height=0'">ESC articoli</a></div>
</div>

<div id="tastodisadel" style="display:none; position:absolute; filter: alpha(opacity=0); -moz-opacity: 1.0; opacity: 1.0; background-color: #EEEEEE; top:5px; left:5px; width: 448px; height: 465px"></div>
<div id="tastoconfdel" style="display:none; position:absolute;background-color: #ffffff; top:110px; right:0px; width: 0px; height: 50px;border: 1px solid #000000; ">
<div style="position:absolute; top:10px; left:10px;">Confermi cancellazione fattura ?</div><font size="2"><div style="position:absolute; top:25px; left:50px; width: 20px; height: 15px; background: #336600; color=#FFFFFF;text-align:center;">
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