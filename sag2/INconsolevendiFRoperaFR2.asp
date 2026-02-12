<script language=javascript>
function calciva2(ivabase,ope) {
	//alert(ope);
	if (ope==1) {
		
		if ($('#vimpordine').val()==0) {
			var impo=''+ Math.round($('#vimpnoiv').val().replace(',','.')*((ivabase/100)+1)*100)/100
			$('#vimpordine').val(impo.replace('.',','));
		}else{
			if (Math.round($('#vimpordine').val().replace(',','.')*100)/100 != Math.round($('#vimpnoiv').val().replace(',','.')*((ivabase/100)+1)*100)/100){
				$('#vimpordine').css('background','#FF3300');
			}
		};
	} else {
		if ($('#vimpnoiv').val()==0) {
			var impo=''+ Math.round($('#vimpordine').val().replace(',','.')/((ivabase/100)+1)*100)/100
			$('#vimpnoiv').val(impo.replace('.',','));
		}else{
			if (Math.round($('#vimpnoiv').val().replace(',','.')*100)/100 != Math.round($('#vimpordine').val().replace(',','.')/((ivabase/100)+1)*100)/100){
				$('#vimpnoiv').css('background','#FF3300');
			}
		};
	}
};
function calciva3(ivabase,ope) {
	//alert(ope);
	if (ope==1) {
		var impo=''+ Math.round($('#vimpordine').val().replace(',','.')/((ivabase/100)+1)*100)/100
		$('#vimpnoiv').val(impo.replace('.',','));
		$('#vimpnoiv').css('background','#ffffff');	
	} else {
		var impo=''+ Math.round($('#vimpnoiv').val().replace(',','.')*((ivabase/100)+1)*100)/100
		$('#vimpordine').val(impo.replace('.',','));
		$('#vimpordine').css('background','#ffffff');	
	}
};

function sostintfat(intestazione,intriga2,intriga3,intriga4,piva,pagamento){
	$("#vintestazione").val(intestazione);
	$("#vintriga2").val(intriga2);
	$("#vintriga3").val(intriga3);
	$("#vintriga4").val(intriga4);
	$("#vpiva").val(piva);
	$("#vpagamento").val(pagamento);
	if ($.trim($('#vintestazione').val())!='') {
		$('#opatastoverde').css('display','none')
	}else{
		$('#opatastoverde').css('display','block')
	};
};
function insintesta(){
	var opeok=0;
	if ($("#vintestazione").val().length>0) {opeok+=1;};
	if ($("#vpiva").val().length>0) {opeok+=1;};
	if (opeok==2) {
		$('#opatastoverde').css('display','none')
	}else{
		$('#opatastoverde').css('display','block')
	};
};


</script>

<%
if actordi=110 then
	sql="UPDATE Scheda SET Scheda.[Note Ordine]= '" & trim(replace(request.form("vnoteordine"),"'","''")) & "' WHERE (((Scheda.IdRiga)=" & IDord & "));"
	'response.write(sql)
	rs.open sql,conn
	actordi=0
end if
if actordi=12 or actordi=22 or actordi=32 then
	vIntestazione=trim(request.form("vIntestazione"))
	vIntriga2=trim(request.form("vIntriga2"))
	vIntriga3=trim(request.form("vIntriga3"))
	vIntriga4=trim(request.form("vIntriga4"))
	vPiva=trim(request.form("vPiva"))
	vPagamento=trim(request.form("vPagamento"))
	if request.form("vInsCod")="ON" then
		vInsCod=true
	end if
	if request.form("vInsLis")="ON" then
		vInsLis=true
	end if
	if request.form("vInsRic")="ON" then
		vInsRic=true
	end if		
	vricarico=csng("0" & request.form("vricarico"))
	if actordi=12 then
		sql = "SELECT Max(DDTClie1.Numero) AS MAxNum FROM DDTClie1 INNER JOIN Anagrafico ON DDTClie1.IDCliente = Anagrafico.IDClienti WHERE (((Anagrafico.Riv)=0) and (DDTClie1.IDAz = " & IDAz & "));"
		'response.write(sql)
		rs.open sql,conn
		maxNum=clng("0" & rs("Maxnum"))
		rs.close
		sql="SELECT ivabase FROM Proggressivi WHERE (IDAz =" & IDAz & ")"
		rs.open sql,conn
		if not rs.EOF then
			ivabase=cint("0" & rs("ivabase"))
		end if
		rs.close
		if right(left(maxNum,3),2)<>right(Year(Date()),2) then
			maxNum=clng("2" & right(Year(Date()),2) & "0000")
		end if
		'vdata=date()
		'txData="'" & right("0"& day(date()),2) & "/" & right("0"& month(date()),2) & "/" & year(date()) & "'"
		sql ="INSERT INTO DDTClie1 ( IDCliente, Numero, Data, Documento, intestazione, Intriga2, Intriga3, Intriga4, PIva, Pagamento,IDOrd, IDAz ) VALUES( " & IDc & ", " & MaxNum + 1 & ", '" & DateForSQL(date()) & "', 'D.D.T.', '" & replace(vIntestazione, "'", "''") & " ', '" & replace(vIntriga2, "'", "''") & " ', '" & replace(vIntriga3, "'", "''") & " ', '" & replace(vIntriga4, "'", "''") & " ', '" & replace(vPiva, "'", "''") & " ', '" & replace(vPagamento, "'", "''") & " '," & IDord & "," & IDAz & ");"
		
		rs.open sql,conn
		sql = "SELECT Max(DDTClie1.IDDDT) AS UltCod FROM DDTClie1 WHERE (((DDTClie1.IDCliente)=" & IDc & "));"
		rs.open sql,conn
		idFat=rs("UltCod")
		rs.close
		sql="SELECT Count(Merce.IDmagazzino) AS qta, Merce.Codice, Merce.TIPO, Merce.ELEMENTO, Max(Merce.Importo) AS MaxDiImporto, Listini.PREZZO FROM Merce LEFT JOIN Listini ON Merce.IDElemento = Listini.IDELEMENTO GROUP BY Merce.Codice, Merce.TIPO, Merce.ELEMENTO, Listini.PREZZO, Merce.IDOrdine HAVING (((Merce.IDOrdine)=" & IDord & "));"
		'response.write(sql)
		rs.open sql,conn
		do while not rs.EOF
			vQta=clng("0" & rs("qta"))
			vdescrizione=""
			if vInsCod=true then
				vdescrizione="(" & rs("Codice") & ") "
			end if
			vdescrizione=left(vdescrizione & rs("TIPO") & ": " & rs("ELEMENTO") ,50)
			sql = "INSERT INTO DDTClie2 ( IDDDT, Descrizione, Qta, Prezzo,importo , Iva, IDAz ) VALUES(" & idFat & ",'" & replace(vdescrizione, "'", "''") & "', " & vQta & "," & replace(Int((csng("0" & rs("PREZZO"))*(100+vricarico)/100)*100)/100,",",".") & ", " & replace(Int((csng("0" & rs("MaxDiImporto"))*(100+vricarico)/100)),",",".") & ", " & ivabase & " ," & IDAz & ");"
			'response.write(sql)
			rs2.open sql,conn
			rs.movenext
		loop
		rs.close
	
		%>
		<script language=JavaScript>location='InconsolevendiFRopera.asp?FRtipo=4&IDc=<% response.write(IDc)%>';</script>
		<%
	end if
	if actordi=22 then
		sql = "SELECT IDClienti, IDPoint, Riv FROM Anagrafico WHERE (IDClienti = " & IDc & ")"
		rs.open sql,conn
		if rs("Riv")=true then
			xRiv=1
		else
			xRiv=0
		end if
		xpoi=rs("IDPoint")
		rs.close
		sql = "SELECT Max(FatClie1.Numero) AS MAxNum FROM FatClie1 INNER JOIN Anagrafico ON FatClie1.IDCliente = Anagrafico.IDClienti WHERE (((Anagrafico.Riv)=" & xRiv & ") and (FatClie1.IDAz = " & IDAz & "));"
		rs.open sql,conn
		maxNum=rs("Maxnum")
		rs.close
		if right(left(maxNum,3),2)<>right(Year(Date()),2) then
			maxNum=clng("2" & right(Year(Date()),2) & "0000")
		end if
		sql="SELECT ivabase FROM Proggressivi WHERE (IDAz=" & IDAz & ")"
		rs.open sql,conn
		if not rs.EOF then
			ivabase=cint("0" & rs("ivabase"))
		end if
		rs.close
		
		'txData="'" & right("0"& day(date()),2) & "/" & right("0"& month(date()),2) & "/" & year(date()) & "'"
		sql ="INSERT INTO FatClie1 ( IDCliente, Numero, Data, Documento, intestazione, Intriga2, Intriga3, Intriga4, PIva, Pagamento,IDOrd , IDAz) VALUES( " & IDc & ", " & MaxNum + 1 & ", '" & DateForSQL(date()) & "', 'Fattura', '" & replace(vIntestazione, "'", "''") & " ', '" & replace(vIntriga2, "'", "''") & " ', '" & replace(vIntriga3, "'", "''") & " ', '" & replace(vIntriga4, "'", "''") & " ', '" & replace(vPiva, "'", "''") & " ', '" & replace(vPagamento, "'", "''") & " '," & IDord & "," & IDAz & ");"
		'response.write(sql)
		rs.open sql,conn
		sql = "SELECT Max(FatClie1.IDFat) AS UltCod FROM FatClie1 WHERE (((FatClie1.IDCliente)=" & IDc & "));"
		rs.open sql,conn
		idFat=rs("UltCod")
		rs.close
		sql="SELECT Count(Merce.IDmagazzino) AS qta, Merce.Codice, Merce.TIPO, Merce.ELEMENTO, Max(Merce.Importo) AS MaxDiImporto, Listini.PREZZO FROM Merce LEFT JOIN Listini ON Merce.IDElemento = Listini.IDELEMENTO GROUP BY Merce.Codice, Merce.TIPO, Merce.ELEMENTO, Listini.PREZZO, Merce.IDOrdine HAVING (((Merce.IDOrdine)=" & IDord & "));"
		rs.open sql,conn
		do while not rs.EOF
			vQta=clng("0" & rs("qta"))
			vPrezzo=0
			if vInsLis=true then
				vPrezzo=Int((csng("0" & rs("PREZZO"))*(100+vricarico)/100)*100)/100
			end if	
			if vInsRic=true then
				vPrezzo=Int((csng("0" & rs("MaxDiImporto"))*(100+vricarico)/100)*100)/100
			end if						
			vdescrizione=""
			if vInsCod=true then
				vdescrizione="(" & rs("Codice") & ") "
			end if
			vdescrizione=left(vdescrizione & rs("TIPO") & ": " & rs("ELEMENTO"),50) 
			sql = "INSERT INTO FatClie2 ( IDFat, Descrizione, Qta, Prezzo,Sconto , Iva, IDAz ) VALUES(" & idFat & ",'" & replace(vdescrizione, "'", "''") & " '," & vQta & "," & replace(vPrezzo,",",".") & ", 0, " & ivabase & " ," & IDAz & ");"
			rs2.open sql,conn
			rs.movenext
		loop
		rs.close
		%>
		<script language=JavaScript>location='InconsolevendiFRopera.asp?FRtipo=3&IDc=<% response.write(IDc)%>';</script>
		<%
	end if
	if actordi=32 then
		sql = "SELECT IDClienti, IDPoint, Riv FROM Anagrafico WHERE (IDClienti = " & IDc & ")"
		rs.open sql,conn
		if rs("Riv")=true then
			xRiv=1
		else
			xRiv=0
		end if
		xpoi=rs("IDPoint")
		rs.close

		sql = "SELECT Max(FatClie1.Numero) AS MAxNum FROM FatClie1 INNER JOIN Anagrafico ON FatClie1.IDCliente = Anagrafico.IDClienti WHERE (((Anagrafico.Riv)=" & xRiv & ") and (FatClie1.IDAz = " & IDAz & "));"
		rs.open sql,conn
		maxNum=rs("Maxnum")
		rs.close
		if right(left(maxNum,3),2)<>right(Year(Date()),2) or isnull(maxNum) then
			maxNum=clng("2" & right(Year(Date()),2) & "0000")
		end if
		'txData="'" & right("0"& day(date()),2) & "/" & right("0"& month(date()),2) & "/" & year(date()) & "'"
		sql ="INSERT INTO FatClie1 ( IDCliente, Numero, Data, Documento, intestazione, Intriga2, Intriga3, Intriga4, PIva, Pagamento,IDOrd, IDAz ) VALUES( " & IDc & ", " & MaxNum + 1 & ", '" & DateForSQL(date()) & "', 'Fattura', '" & replace(vIntestazione, "'", "''") & " ', '" & replace(vIntriga2, "'", "''") & " ', '" & replace(vIntriga3, "'", "''") & " ', '" & replace(vIntriga4, "'", "''") & " ', '" & replace(vPiva, "'", "''") & " ', '" & replace(vPagamento, "'", "''") & " '," & IDord & "," & IDAz & ");"
		'response.write(sql)
		rs.open sql,conn
		sql = "SELECT Max(FatClie1.IDFat) AS UltCod FROM FatClie1 WHERE (((FatClie1.IDCliente)=" & IDc & "));"
		rs.open sql,conn
		idFat=rs("UltCod")
		rs.close
				
		vDDTSelTOT=request.form("vDDTSelTOT")
		for tt=1 to vDDTSelTOT
			vDDTSel=request.form("vDDTSel" & tt)
			if vDDTSel>0 then
				sql="SELECT DDTClie1.Numero, DDTClie1.Data FROM DDTClie1 WHERE (((DDTClie1.IDDDT)=" & vDDTSel & "));"
				rs.open sql,conn
				vNumDDT=rs("Numero")
				vDatDDT=rs("Data")
				rs.close
				sql = "INSERT INTO FatClie2 ( IDFat, Descrizione, IDAz ) VALUES(" & idFat & ",'****Riferimento DDT n." & vNumDDT & " del " & vDatDDT & " '," & IDAz & " );"
				rs2.open sql,conn
				sql="SELECT DDTClie2.Descrizione, DDTClie2.Qta, DDTClie2.Prezzo, DDTClie2.importo, DDTClie2.Iva FROM DDTClie2 WHERE (((DDTClie2.IDDDT)=" & vDDTSel & "));"
				rs.open sql,conn
				do while not rs.EOF
					vQta=clng("0" & rs("Qta"))
					vPrezzo=0
					if vInsLis=true then
						vPrezzo=Int(csng("0" & rs("PREZZO"))*100)/100
					end if	
					if vInsRic=true then
						vPrezzo=Int(csng("0" & rs("Importo"))*100)/100
					end if						
					vdescrizione=rs("Descrizione") 	
					viva=csng("0" & rs("Iva"))
					sql = "INSERT INTO FatClie2 ( IDFat, Descrizione, Qta, Prezzo,Sconto , Iva, IDAz ) VALUES(" & idFat & ",'" & replace(vdescrizione, "'", "''") & " '," & vQta & "," & replace(vPrezzo,",",".") & ", 0, " & viva & "," & IDAz & " );"
					rs2.open sql,conn
					rs.movenext
				loop
				rs.close
				sql="UPDATE DDTClie1 SET DDTClie1.IDFat = " & idFat & " WHERE (((DDTClie1.IDDDT)=" & vDDTSel & "));"
				rs.open sql,conn
			end if			
		next
	
		%>
		<script language=JavaScript>location='InconsolevendiFRopera.asp?FRtipo=3&IDc=<% response.write(IDc)%>';</script>
		<%
	end if
end if	
%>
<div style="position:absolute; top:4px; left:0px; width: 475px; height: 20px; background: #cccccc; border : 1px solid #000000; padding: 0px 5px 0px; color:#008000; font-size: 12px;">
<%
if actordi=0 then
	 response.write("Getione documenti fiscali ordine n° : " & IDord)
end if
if actordi=10 or actordi=11 then
	response.write("Creazione nuovo D.D.T. da articoli ordine n° : " & IDord)	
end if
if actordi=20 or actordi=21 then
	response.write("Creazione nuova Fattura da articoli ordine n° : " & IDord)
end if
if actordi=30 or actordi=31 then
	response.write("Creazione nuova Fattura da D.D.T. preesistente")
end if
if actordi=60 and IDord>0 then
	response.write("Modifica dati essenziali ordine n° : " & IDord)
end if
if actordi=60 and IDord=0 then
	response.write("Inserimento Nuovo ordine")
end if
%>
</div>
<%
if actordi=0 then
	sql = "SELECT FatClie1.IDFat FROM FatClie1 WHERE (((FatClie1.IDOrd)=" & IDord& "));"
	rs.open sql,conn
	if not rs.EOF then
		coddf=clng("0" & rs("IDFat"))
	else
		coddf=0
	end if
	rs.close
	sql = "SELECT DDTClie1.IDDDT FROM DDTClie1 WHERE (((DDTClie1.IDOrd)=" & IDord & "));"
	rs.open sql,conn
	if not rs.EOF then
		coddd=clng("0" & rs("IDDDT"))
	else
		coddd=0
	end if
	rs.close
	sql="SELECT [Note Ordine] as noteordi, Dare, impnoiv FROM Scheda WHERE (((Scheda.IdRiga)=" & IDord & "));"	
	rs.open sql,conn
	if not rs.EOF then		
		vnoteordine=rs("noteordi")
		vimporto=csng(rs("Dare") & "")
		vimpnoiv=csng(rs("impnoiv") & "")
	else
		vnoteordine=""
		vimporto=0
		vimpnoiv=0
	end if
	rs.close
	sql="SELECT ricarico, ivabase FROM Proggressivi WHERE (IDAz ="  & IDAz & ")"
	rs.open sql,conn
	if rs.EOF then
		vricarico=0
		vivabase=0
	else
		vricarico=csng(rs("ricarico"))
		vivabase=csng(rs("ivabase"))
	end if
	rs.close	
	sql="SELECT SUM(Importo) AS totarti FROM Merce WHERE (IDOrdine = " & IDord & ")"
	rs.open sql,conn
	
	if isnull(rs("totarti")) then
		vtotarti=0
		
	else
		vtotarti=csng(rs("totarti"))
	end if
	rs.close
			
	vtotartiiva=vtotarti*((vivabase/100)+1)
	if vtotarti=0 then
		vricimp=100
	else
		vricimp=((vimpnoiv/vtotarti)-1)*100
	end if
	xvricimp=vricimp-vricarico+60
	if xvricimp>100 then
		xvricimp=100
	end if
	if xvricimp<-95 then
		xvricimp=-95
	end if
	vbarricimp=int(xvricimp*0.8)
	if vbarricimp>80 then
		vbarricimp=80
	end if

	if vtotartiiva=0 then
		vriciva=100
	else
		vriciva=((vimporto/vtotartiiva)-1)*100
	end if
	xvriciva=vriciva-vricarico+60
	if xvriciva>100 then
		xvriciva=100
	end if
	if xvriciva<-95 then
		xvriciva=-95
	end if
	vbarriciva=int(xvriciva*0.8)
	if vbarriciva>80 then
		vbarriciva=80
	end if
	%>
	<div style="position:absolute; background: #cccccc; border : 1px solid #000000; top:25px; left:90px; width: 235px; height: 35px;"><div style="position:absolute; top:2px; left:10px; color:#000000;">Modifica ordine dati essenziali</div></div>
	<div class="tasto_base" style="top:25px; left:0px; width: 90px; height: 26px; padding:9px 0px 0px;"><a href="InconsolevendiFRopera.asp?FRtipo=2&actordi=60&IDc=<% response.write(IDc) %>&IDord=<% response.write(IDord) %>">Mod.Ordine</a></div>
	<div style="position:absolute; background: #cccccc; border : 1px solid #000000; top:60px; left:90px; width: 235px; height: 35px;"><div style="position:absolute; top:2px; left:10px; color:#000000;">Inserimento nuovo ordine</div></div>
	<div class="tasto_base" style="top:60px; left:0px; width: 90px; height: 26px; padding:9px 0px 0px;"><a href="InconsolevendiFRopera.asp?FRtipo=2&actordi=60&IDc=<% response.write(IDc) %>&IDord=0">New Ordine</a></div>
	<div style="position:absolute; background: #cccccc; border : 1px solid #000000; top:95px; left:90px; width: 235px; height: 35px;"><div style="position:absolute; top:2px; left:10px; color:#000000;">Creazione nuovo Documento di trasporto da articoli</div></div>
	<div class="tasto_base" style="top:95px; left:0px; width: 90px; height: 26px; padding:9px 0px 0px;"><a href="InconsolevendiFRopera.asp?FRtipo=2&actordi=10&IDc=<% response.write(IDc) %>&IDord=<% response.write(IDord) %>">New D.D.T.</a></div>
	<div style="position:absolute; background: #cccccc; border : 1px solid #000000; top:130px; left:90px; width: 235px; height: 35px;"><div style="position:absolute; top:2px; left:10px; color:#000000;">Creazione nuovo fattura da articoli</div></div>
	<div class="tasto_base" style="top:130px; left:0px; width: 90px; height: 26px; padding:9px 0px 0px;"><a href="InconsolevendiFRopera.asp?FRtipo=2&actordi=20&IDc=<% response.write(IDc) %>&IDord=<% response.write(IDord) %>">New Fattura</a></div>
	<div style="position:absolute; background: #cccccc; border : 1px solid #000000; top:165px; left:90px; width: 235px; height: 35px;"><div style="position:absolute; top:2px; left:10px; color:#000000;">Creazione nuovo fattura da D.D.T. preesistente</div></div>
	<div class="tasto_base" style="top:165px; left:0px; width: 90px; height: 26px; padding:9px 0px 0px;"><a href="InconsolevendiFRopera.asp?FRtipo=2&actordi=30&IDc=<% response.write(IDc) %>&IDord=<% response.write(IDord) %>">New Fat da D.D.T.</a></div>
	<div style="position:absolute; background: #cccccc; border : 1px solid #000000; top:200px; left:90px; width: 235px; height: 35px;"><div style="position:absolute; top:2px; left:10px; color:#000000;">Visualizza D.D.T. creati da ordine</div></div>
	<div class="tasto_base" style="top:200px; left:0px; width: 90px; height: 26px; padding:9px 0px 0px;"><a href="InconsolevendiFRopera.asp?FRtipo=4&IDc=<% response.write(IDc) %>&IDord=<% response.write(IDord) %>">D.D.T da ordine</a></div>
	<div style="position:absolute; background: #cccccc; border : 1px solid #000000; top:235px; left:90px; width: 235px; height: 35px;"><div style="position:absolute; top:2px; left:10px; color:#000000;">Visualizza Fatture create da ordine</div></div>
	<div class="tasto_base" style="top:235px; left:0px; width: 90px; height: 26px; padding:9px 0px 0px;"><a href="InconsolevendiFRopera.asp?FRtipo=3&IDc=<% response.write(IDc) %>&IDord=<% response.write(IDord) %>">Fatt. da ordine</a></div>


	<%
	if coddd=0 then
		%>
		<div id="opatastddt" style="position:absolute; top:200px; left:0px; width: 92px; height: 36px; filter: alpha(opacity=50); -moz-opacity: 0.5; opacity: 0.5; background-color: #EEEEEE;"></div>
		<%
	end if
	if coddf=0 then
		%>
		<div id="opatastfat" style="position:absolute; top:235px; left:0px; width: 92px; height: 36px; filter: alpha(opacity=50); -moz-opacity: 0.5; opacity: 0.5; background-color: #EEEEEE;"></div>
		<%
	end if
	%><font color="#FFFFFF" size="1">
	<form method="POST" id="formFRordi" action="InconsolevendiFRopera.asp?FRtipo=2&actordi=110&IDc=<% response.write(IDc) %>&IDord=<% response.write(IDord) %>">
	<div id="divvnoteordine" style="position:absolute; top:280px; left:0px; width: 70px; height: 12px;">
		<textarea rows="3" id="vnoteordine" name="vnoteordine" cols="50" style="font-family: Arial; font-size: 1em; background-color:#99FFCC"><% response.write(vnoteordine) %></textarea></div>
	<div class="tasto_base" style="top:280px; left:260px; width: 65px; height: 12px;"><a href="#" onclick="$('#formFRordi').submit();">Salva</a></div>
	<div class="tasto_base" style="top:295px; left:260px; width: 65px; height: 12px;"><a href="#"  onclick="top.location='index.asp?page=console&consoleact=3&IDc=<%response.write(IDc)%>'">Torna menu</a></div>
	</form>
	<div id="divFRopera3" style="position:absolute; display:block; top:325px; left:0px; width: 315px;">
	
		<div style="position:absolute;top:0px; left:0px; width: 120px; height: 30px;border : 1px solid #666666;color:#000000;background-color: #cccccc;">Imponib.<br>ordine
			<div style="position:absolute;top:0px; left:65px; width: 30px; height: 15px;color:#000000;text-align:right;"><% response.write(formatnumber(vimpnoiv,2)) %></div></div>
		<div style="position:absolute;top:0px; left:205px; width: 120px; height: 30px;border : 1px solid #666666;color:#000000;background-color: #cccccc;">Ivato
			<div style="position:absolute;top:0px; left:65px; width: 50px; height: 15px;color:#000000;text-align:right;"><% response.write(formatnumber(vimporto,2)) %></div></div>
		<div style="position:absolute;top:30px; left:0px; width: 120px; height: 30px;border : 1px solid #666666;color:#000000;background-color: #cccccc;">Imponib.<br>articoli
			<div style="position:absolute;top:0px; left:65px; width: 50px; height: 15px;color:#000000;text-align:right;"><% response.write(formatnumber(vtotarti,2)) %></div></div>
		<div style="position:absolute;top:30px; left:120px; width: 85px; height: 30px;border : 1px solid #666666;color:#000000;background-color: #cccccc;">Iva<br>(base)
			<div style="position:absolute;top:0px; left:50px; width: 20px; height: 15px;color:#000000;text-align:right;"><% response.write(vivabase & "%") %></div></div>
		<div style="position:absolute;top:30px; left:205px; width: 120px; height: 30px;border : 1px solid #666666;color:#000000;background-color: #cccccc;">Ivato
			<div style="position:absolute;top:0px; left:65px; width: 50px; height: 15px;color:#000000;text-align:right;"><% response.write(formatnumber(vtotartiiva ,2)) %></div></div>
		<div style="position:absolute;top:60px; left:0px; width: 120px; height: 30px;border : 1px solid #666666;color:#000000;background-color: #cccccc;">Ricavo<br>imponib.
			<div style="position:absolute;top:0px; left:65px; width: 50px; height: 15px;color:#000000;text-align:right;"><% response.write(formatnumber(vimpnoiv-vtotarti ,2)) %></div></div>
		<div style="position:absolute;top:60px; left:205px; width: 120px; height: 30px;border : 1px solid #666666;color:#000000;background-color: #cccccc;">Ricavo
			<div style="position:absolute;top:0px; left:65px; width: 50px; height: 15px;color:#000000;text-align:right;"><% response.write(formatnumber(vimporto-vtotartiiva ,2)) %></div></div>
		<div style="position:absolute;top:60px; left:120px; width: 85px; height: 30px;border : 1px solid #666666;color:#000000;background-color: #cccccc;">ricarico<br>base
			<div style="position:absolute;top:0px; left:50px; width: 20px; height: 15px;color:#000000;text-align:right;"><% response.write(vricarico & "%") %></div></div>
		
		
		<div style="position:absolute;top:91px; left:0px; width: 140px; height: 15px;border : 1px solid #666666;color:#000000;background-color: #cccccc;">
			<div style="position:absolute;top:1px; left:0px; width: <% response.write(vbarricimp) %>px; height: 11px; background: url(images/graf1.jpg) no-repeat;"></div>
			<div style="position:absolute;top:0px; left:85px; width: 40px; height: 15px; color:<% if vricimp>0 then response.write("#008000") else response.write("#FF0000") end if%>;text-align:right;"><% response.write(formatnumber(vricimp,2)& "%")  %></div></div>
		<div style="position:absolute;top:91px; left:185px; width: 140px; height: 15px;border : 1px solid #666666;color:#000000;background-color: #cccccc;">
			<div style="position:absolute;top:1px; left:0px; width: <% response.write(vbarriciva) %>px; height: 11px; background: url(images/graf1.jpg) no-repeat;"></div>
			<div style="position:absolute;top:0px; left:85px; width: 40px; height: 15px; color:<% if vriciva>0 then response.write("#008000") else response.write("#FF0000") end if%>;text-align:right;"><% response.write(formatnumber(vriciva,2)& "%")  %></div></div>
		<div style="position:absolute;top:107px; left:0px; width: 220px; height: 15px;border : 1px solid #666666;color:#000000;background-color: #cccccc; font-size: 10px">Imponibile su ricarico base
			<div style="position:absolute;top:0px; left:125px; width: 90px; height: 15px;text-align:right;"><% response.write(formatnumber(vtotarti*((vricarico/100)+1) ,2)) %></div></div>
		
		<div style="position:absolute;top:107px; left:220px; width: 105px; height: 15px;border : 1px solid #666666;color:#000000;background-color: #cccccc; font-size: 10px">Ivato
			<div style="position:absolute;top:0px; left:30px; width: 70px; height: 15px;text-align:right;"><% response.write(formatnumber(vtotarti*((vricarico/100)+1)*((vivabase/100)+1) ,2)) %></div></div>
		
		
		</div>

	</div>
	</font>
	<%
end if
if (actordi=10 or actordi=20 or actordi=30) then
	if request.querystring("tasprev")="1" then
		vintestazione=trim(request.querystring("vintestazione"))
		vintriga2=trim(request.querystring("vintriga2"))
		vintriga3=trim(request.querystring("vintriga3"))
		vintriga4=trim(request.querystring("vintriga4"))
		vpiva=trim(request.querystring("vpiva"))
		vpagamento=trim(request.querystring("vpagamento"))
	else
		vintestazione=""
		vintriga2=""
		vintriga3=""
		vintriga4=""
		vpiva=""
		vpagamento=""
	end if
	%>
	<form method="POST" id="formFRordi" action="InconsolevendiFRopera.asp?FRtipo=2&actordi=<% response.write(actordi+1) %>&IDc=<% response.write(IDc) %>&IDord=<% response.write(IDord) %>">
	<div style="position:absolute; top:25px; left:0px; width: 315px; height: 110px; background: #cccccc; border : 1px solid #000000; padding: 0px 5px 0px; color:#008000; font-size: 12px;">
	<font color="#000000" size="1">
	<div id="divvintestazione" style="position:absolute; top:0px; left:5px; width: 70px; height: 12px;">Intestazione Fattura
		<div style="position:absolute; top:0px; left:85px;"><input type="text" id="vintestazione" name="vintestazione" size="50" style="padding:0; font-size: 10px; font-family: Arial; height:12;" value="<% response.write(vintestazione) %>" onchange="insintesta()"></div>
		<div style="position:absolute; top:15px; left:85px;"><input type="text" id="vintriga2" name="vintriga2" size="48" maxlength="50" style="padding:0; font-size: 10px; font-family: Arial; height:12;" value="<% response.write(vintriga2) %>" onchange="insintesta()"></div>
		<div style="position:absolute; top:30px; left:85px;"><input type="text" id="vintriga3" name="vintriga3" size="48" maxlength="50" style="padding:0; font-size: 10px; font-family: Arial; height:12;" value="<% response.write(vintriga3) %>" onchange="insintesta()"></div>
		<div style="position:absolute; top:45px; left:85px;"><input type="text" id="vintriga4" name="vintriga4" size="48" maxlength="50" style="padding:0; font-size: 10px; font-family: Arial; height:12;" value="<% response.write(vintriga4) %>" onchange="insintesta()"></div>
		<div style="position:absolute; top:0px; left:75px; width: 5px; height: 60px; border-bottom: 1px solid white; border-top: 1px solid white; border-left: 1px solid white;"></div>
	</div>
	<div id="divvpiva" style="position:absolute; top:65px; left:5px; width: 70px; height: 12px;">Partita Iva
		<div style="position:absolute; top:0px; left:85px;"><input type="text" id="vpiva" name="vpiva" size="16" maxlength="16" style="padding:0; font-size: 10px; font-family: Arial; height:12;" value="<% response.write(vpiva) %>" onchange="insintesta()"></div>
	</div>
	<div id="divvpagamento" style="position:absolute; top:85px; left:5px; width: 70px; height: 12px;">Tipo pagamento
		<div style="position:absolute; top:0px; left:85px;"><input type="text" id="vpagamento" name="vpagamento" size="50" maxlength="50" style="padding:0; font-size: 10px; font-family: Arial; height:12;" value="<% response.write(vpagamento) %>" onchange="insintesta()"></div>
	</div>
	<input type="hidden" id="vok" name="vok" value="ok">
	</font>
	<div class="tastoverde" style="position:absolute; background: #cccccc; top:170px; left:250px; width: 75px; height: 17px; border: 1px solid #000000;; color:#000000;"><div style="position:absolute; top:2px; left:22px;">Indietro</div></div>
	<div class="tastoverde" style="position:absolute; top:170px; left:250px;text-align:left;"><a href="#" onclick="location.href='InconsolevendiFRopera.asp?FRtipo=2&IDc=<% response.write(IDc) %>&IDord=<% response.write(IDord) %>'"><img border="0" src="images/tastoverdeprev.jpg"></a></div>
	<div class="tastoverde" style="position:absolute; background: #cccccc; top:190px; left:250px; width: 75px; height: 17px; border: 1px solid #000000;; color:#000000;"><div style="position:absolute; top:2px; left:22px;">Avanti</div></div>
	<div class="tastoverde" style="position:absolute; top:190px; left:250px;text-align:left; "><a href="#" onclick="$('#formFRordi').submit();"><img border="0" src="images/tastoverdenext.jpg"></a></div>
	<div id="opatastoverde" style="position:absolute; top:190px; left:250px; width: 75px; height: 17px; filter: alpha(opacity=50); -moz-opacity: 0.5; opacity: 0.5; background-color: #EEEEEE;"></div>
	</div>
	</form>
	<div style="position:absolute; top:140px; left:0px; width: 315px; height: 20px;  background: #cccccc; border : 1px solid #000000; padding: 0px 5px 0px; color:#008000; font-size: 12px;">Seleziona intestazioni preesistenti</div>
	<div id="tastobase" style="top:85px; right:0px;text-align:center;"><a href="#"  onclick="location='InconsolevendiFRopera.asp?IDc=<% response.write(IDc) %>&IDord=<% response.write(IDord) %>&FRtipo=2'"><font face="Arial" color="#000000" size="1" >Torna menu</font></a></div>
	<div id="grid_selintfat" style="position:absolute; overflow: auto; top:160px; left:0px; width: 250px; height: 150px;">

	<table border="1" width="200px" id="tabselintfat" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#000000; border-collapse:collapse; border-left-style:solid; border-left-width:1px; border-right-width:1px; border-top-width:1px; border-bottom-style:solid; border-bottom-width:1px; padding-left:1px; padding-right:1px" bordercolor="#666666">
	<%
	rigg=0
	sql="SELECT FatClie1.Intestazione, FatClie1.Intriga2, FatClie1.Intriga3, FatClie1.Intriga4, FatClie1.PIva, FatClie1.Pagamento FROM FatClie1 WHERE (((FatClie1.IDCliente)=" & IDc & ") and (FatClie1.IDAz="& IDAz & ")) GROUP BY FatClie1.Intestazione, FatClie1.Intriga2, FatClie1.Intriga3, FatClie1.Intriga4, FatClie1.PIva, FatClie1.Pagamento "
	'response.write(sql)
	rs.open sql,conn
    do while not rs.EOF
      	%>
		<tr class="rig_mini" <%	response.write("id=""sf" & rigg & """ ")	%> onclick=" sostintfat('<% response.write(rs("Intestazione")) %>','<% response.write(rs("Intriga2")) %>','<% response.write(rs("Intriga3")) %>','<% response.write(rs("Intriga4")) %>','<% response.write(rs("PIva")) %>','<% response.write(rs("Pagamento")) %>')">
        	<a  href="#">
	       	<td width="100%"><font size="1"><% response.write(rs("Intestazione") & "<br>" & rs("Intriga2") & "<br>" & rs("Intriga3") & "<br>" & rs("Intriga4") & "<br>P.Iva : " & rs("PIva") & "<br>Pag. : " & left(rs("Pagamento"),50)) %></font></td>
			</a>
		</tr>

		<%
		rigg=rigg+1
		rs.movenext
	loop
	rs.close
	%>
	</table>
	</div>
	<%
end if
if (actordi=11 or actordi=21 or actordi=31) then
	sql="SELECT Count(Merce.IDOrdine) AS MMax1 FROM Merce WHERE (((Merce.IDOrdine)=" & IDOrd & "));"
	rs.open sql,conn
	MMax=rs("MMax1")
	rs.close
	sql="SELECT Proggressivi.ricarico FROM Proggressivi WHERE (IDAz=" & IDAz & ")"
	rs.open sql,conn
	ricarico=rs("ricarico")
	rs.close	
	vintestazione=trim(request.form("vintestazione"))
	vintriga2=trim(request.form("vintriga2"))
	vintriga3=trim(request.form("vintriga3"))
	vintriga4=trim(request.form("vintriga4"))
	vpiva=trim(request.form("vpiva"))
	vpagamento=trim(request.form("vpagamento"))
	
	%>
	<form method="POST" id="formFRordi" action="InconsolevendiFRopera.asp?FRtipo=2&actordi=<% response.write(actordi+1) %>&IDc=<% response.write(IDc) %>&IDord=<% response.write(IDord) %>">
	<div style="position:absolute; top:25px; left:0px; width: 315px; height: 90px; background: #cccccc; border : 1px solid #000000; padding: 0px 5px 0px; color:#008000; font-size: 12px;">

	<input type="hidden" name="vintestazione" value="<% response.write(vintestazione) %>">
	<input type="hidden" name="vintriga2" value="<% response.write(vintriga2) %>">
	<input type="hidden" name="vintriga3" value="<% response.write(vintriga3) %>">
	<input type="hidden" name="vintriga4" value="<% response.write(vintriga4) %>">
	<input type="hidden" name="vpiva" value="<% response.write(vpiva) %>">
	<input type="hidden" name="vpagamento" value="<% response.write(vpagamento) %>">
	<font color="#FFFFFF" size="1">
	<div id="divvintestazione" style="position:absolute; top:1px; left:10px; width: 70px; height: 12px; color:#000000">Intestazione Fattura
		<div style="position:absolute; top:01px; left:80px; width: 225px; color:#000000"><% response.write(vintestazione) %></div>
		<div style="position:absolute; top:14px; left:80px; width: 225px; color:#000000"><% response.write(vintriga2) %></div>
		<div style="position:absolute; top:27px; left:80px; width: 225px; color:#000000"><% response.write(vintriga3) %></div>
		<div style="position:absolute; top:40px; left:80px; width: 225px; color:#000000"><% response.write(vintriga4) %></div>
		<div style="position:absolute; top:53px; left:80px; width: 225px; color:#000000">P.iva : <% response.write(vpiva) %></div>
		<div style="position:absolute; top:66px; left:80px; width: 225px; color:#000000">Pag.: <% response.write(vpagamento) %></div>
		<div style="position:absolute; top:0px; left:75px; width: 230px; height: 83px; border: 1px solid #000000;"></div>
	</div>
	</div>
	<div style="position:absolute; top:120px; left:0px; width: 245px; height: 130px; border: 1px solid #000000;"><div style="position:absolute; left:5px; color:#000000">Regole selezione Elementi da inserire</div></div>
	<div style="position:absolute; background: #ffffff; top:135px; left:0px; width: 20px; height: 115px;  border-left: 1px solid #ffffff; border-bottom: 1px solid #ffffff; border-top: 1px solid #000000; border-right: 1px solid #000000;"></div>
	
	<%
    if actordi=11 or actordi=21 then
		%>
		<div style="position:absolute; top:135px; left:30px; width: 210px; height: 30px;"><input type="checkbox" name="vInsCod" value="ON" checked ><div style="position:absolute; top:2px; left:20px; color:#000000">visualizza codici articoli su descrizione</div></div>
		<%
	end if
	%>		
	<div style="position:absolute; top:165px; left:30px; width: 210px; height: 30px;"><input type="checkbox" name="vInslis" value="ON" ><div style="position:absolute; top:2px; left:20px; color:#000000">Inserisci dettagli prezzi da listini</div></div>
	<div style="position:absolute; top:195px; left:30px; width: 210px; height: 30px;"><input type="checkbox" name="vInsric" value="ON" checked ><div style="position:absolute; top:2px; left:20px; color:#000000">Inserisci dettaglio prezzi da ricarico</div></div>
	<%
	if actordi=11 or actordi=21 then
	%>
        <div style="position:absolute; top:225px; left:30px; width: 210px; height: 30px;">ricarico <input type="text" name="vricarico" ID="vricarico" size="5"  style="font-family: Verdana; font-size: 10px; border-style: solid; border-width: 1px; " value="<% response.write(ricarico) %>">%</div>
	<%
	end if
	if actordi=31 then
		%>
		<div id="selddtins" style="position:absolute; overflow: auto; top:260px; left:0px; width: 315px; height: 150px;">
			<div style="position:relative; top:5px; left:5px; width: 310px; color:#000000">Seleziona DDT inserire come righa in fattura</div>
			<%
			sql="SELECT DDTClie1.IDDDT, DDTClie1.Numero, DDTClie1.Data FROM DDTClie1 WHERE (((DDTClie1.IDOrd)=" & IDOrd & "));"
			rs.open sql,conn
			tt=0
			do while not rs.EOF
				tt=tt+1
				%>
				<div><input type="checkbox" name="vDDTSel<% response.write(tt) %>" value="<% response.write(rs("IDDDT")) %>" style="font-weight: 700">DDT.:<% response.write(rs("Numero")) %>del <% response.write(rs("Data")) %></div>
    			<%
    			rs.Movenext
    		loop
    		rs.close
			if tt=0 then
				response.write("<div style=""position:relative; top:5px; left:5px; width: 300px; color: red;"">Non ci sono DDT abbinati all'ordine</div>")
			end if
			%>
			</div>
			<input TYPE="hidden" NAME="vDDTSelTOT" VALUE="<% response.write(tt) %>">
		<%
	end if
	%>	
	
	<div class="tastoverde" style="position:absolute; background: #cccccc; top:170px; left:250px; width: 75px; height: 17px; border: 1px solid #000000; color:#000000;"><div style="position:absolute; top:2px; left:22px;">Indietro</div></div>
	<div class="tastoverde" style="position:absolute; top:170px; left:250px;text-align:left; "><a href="#" onclick="location.href='InconsolevendiFRopera.asp?tasprev=1&FRtipo=2&actordi=<% response.write(actordi-1) %>&IDc=<% response.write(IDc) %>&IDord=<% response.write(IDord) %>&vintestazione=<% response.write(vintestazione) %>&vintriga2=<% response.write(vintriga2) %>&vintriga3=<% response.write(vintriga3) %>&vintriga4=<% response.write(vintriga4) %>&vpiva=<% response.write(vpiva) %>&vpagamento=<% response.write(vpagamento) %>'"><img border="0" src="images/tastoverdeprev.jpg"></a></div>
	<div class="tastoverde" style="position:absolute; background: #cccccc; top:190px; left:250px; width: 75px; height: 17px; border: 1px solid #000000; color:#000000;"><div style="position:absolute; top:2px; left:22px;">Avanti</div></div>
	<div class="tastoverde" style="position:absolute; top:190px; left:250px;text-align:left; "><a href="#" onclick="$('#formFRordi').submit();"><img border="0" src="images/tastoverdenext.jpg"></a></div>
	<div id="opatastoverde" style="position:absolute; display:none; top:190px; left:250px; width: 75px; height: 17px; filter: alpha(opacity=50); -moz-opacity: 0.5; opacity: 0.5; background-color: #EEEEEE;"></div>

	</font>
	
	</form>
    <%
	if tt=0 and actordi= 31 then
		%>
		<script language=JavaScript>$('#opatastoverde').css('display','block')</script>
		<%
	end if
	%>

<%
end if
if actordi=60 or actordi=61 then
	if actordi=61 then
		vdata=cdate(request.form("vdataord"))
		if IDord>0 then
			'txData="'" & right("0"& day(cdate(request.form("vdataord"))),2) & "/" & right("0"& month(cdate(request.form("vdataord"))),2) & "/" & year(cdate(request.form("vdataord"))) & "'"
			if trim(request.form("vimpordine"))="" then
				txImpo="0"
			else
				txImpo=replace(int(csng(request.form("vimpordine"))*100)/100,",",".")
			end if
			if trim(request.form("vimpnoiv"))="" then
				txImpnoiv="0"
			else
				txImpnoiv=replace(int(csng(request.form("vimpnoiv"))*100)/100,",",".")
			end if
			sql="UPDATE Scheda SET Scheda.Data = '" & DateForSQL(vdata) & "',Scheda.[Note Ordine]= '" & trim(replace(request.form("vnoteordine"),"'","''")) & "',Scheda.noteriga= '" & trim(replace(request.form("vnoteriga"),"'","''")) & "', Scheda.Dare = " & txImpo & ", Scheda.impnoiv= " & txImpnoiv & " WHERE (((Scheda.IdRiga)=" & IDord & "));"
			'response.write(sql)
			rs.open sql,conn
			%>
			<script language=javascript>top.location='index.asp?page=console&consoleact=3&IDc=<% response.write(IDc) %>&retordiidordi=<% response.write(IDord ) %>';</script>
			<%
		else
			sql="SELECT Proggressivi.* FROM Proggressivi WHERE (IDAz=" & IDAz & ")"
			rs.open sql,conn
			If IsNull(rs("numordine")) Then
        		vAnno = Year(Date())
        		vNeeNum = 1
    		Else
        		vAnno = cint(Left(rs("numordine"), 5))
        		vNeeNum = rs("numordine") + 1 - cint(Left(rs("numordine"), 5)) * 10000
   		 	End If
			rs.close
			vNumOrd=(vAnno * 10000) + vNeeNum
			'response.write(replace(int(csng("0" & request.form("VImporto"))*100)/100,",","."))
			
			'txData="'" & right("0"& day(cdate(request.form("vdataord"))),2) & "/" & right("0"& month(cdate(request.form("vdataord"))),2) & "/" & year(cdate(request.form("vdataord"))) & "'"
			if trim(request.form("vimpordine"))="" then
				txImpo="0"
			else
				txImpo=replace(int(csng(request.form("vimpordine"))*100)/100,",",".")
			end if
			if trim(request.form("vimpnoiv"))="" then
				txImpnoiv="0"
			else
				txImpnoiv=replace(int(csng(request.form("vimpnoiv"))*100)/100,",",".")
			end if
			if session("TypeDB")=0 then
				sql="INSERT INTO Scheda ( Numero, Data, Dare, impnoiv, Operazione, Genere, IDCliente, [Note Ordine], noteriga ) VALUES ( " & vNumOrd & ",'" & DateForSQL(vdata) & "'," & txImpo & "," & txImpnoiv & ",1,0," & IDc & ",'" & trim(replace(request.form("vnoteordine"),"'","''")) & "','" & trim(replace(request.form("vnoteriga"),"'","''")) & "');"
			else
				sql="INSERT INTO Scheda ( Numero, Data, Dare, impnoiv, Operazione, Genere, IDCliente, [Note Ordine], noteriga , IDAz ) VALUES ( " & vNumOrd & ",'" & DateForSQL(vdata) & "'," & txImpo & "," & txImpnoiv & ",1,0," & IDc & ",'" & trim(replace(request.form("vnoteordine"),"'","''")) & "','" & trim(replace(request.form("vnoteriga"),"'","''")) & "'," & IDAz & ");"
			end if
			rs.open sql,conn
			
			sql="UPDATE Proggressivi SET Proggressivi.NumOrdine = " & (vAnno * 10000) + vNeeNum &" WHERE (IDAz=" & IDAz & ")"
			rs.open sql,conn
			
			sql="SELECT Max(Scheda.IdRiga) AS MMax FROM Scheda;"
			rs.open sql,conn
			ccod=rs("MMax")
			rs.close
			%>
			<script language=javascript>top.location='index.asp?page=console&consoleact=3&IDc=<% response.write(IDc) %>&retordiidordi=<% response.write(ccod) %>';</script>
			<%
		end if
	end if		

	if IDord>0 then
		sql="SELECT IdRiga, IDCliente, Numero, Data, Operazione, Dare, impnoiv, [Note Ordine] as noteordi, noteriga, IDDipendente, Genere FROM Scheda WHERE (((Scheda.IdRiga)=" & IDord & "));"	
		'response.write(sql)
		rs.open sql,conn		
		vdataord=rs("Data")
		if trim(rs("Dare"))="" then
			vimpordine=0
		else
			vimpordine=csng(rs("Dare"))
		end if
		if trim(rs("impnoiv"))="" then
			vimpnoiv=0
		else
			vimpnoiv=csng(rs("impnoiv"))
		end if
		vNumOrd=rs("Numero")
		vnoteordine=trim(rs("noteordi"))
		vnoteriga=trim(rs("noteriga"))
		rs.close
	else
		vdataord=date()
		vimpordine=0
		vimpnoiv=0
		vNumOrd=0
		vnoteordine=""
		vnoteriga=""
	end if
	sql="SELECT ivabase FROM Proggressivi WHERE (IDAz=" & IDAz & ")"
	rs.open sql,conn
	if not rs.EOF then
		ivabase=cint("0" & rs("ivabase"))
	end if
	rs.close

	%>
	<form method="POST" id="formFRordi" action="InconsolevendiFRopera.asp?FRtipo=2&actordi=<% response.write(actordi+1) %>&IDc=<% response.write(IDc) %>&IDord=<% response.write(IDord) %>">
	<font color="#000000" size="1">

	<div id="divvdataord" style="position:absolute; top:30px; left:10px; width: 70px; height: 15px; background: #cccccc; border : 1px solid #000000; padding: 0px 2px 0px;">Data ordine
		<div style="position:absolute; top:0px; left:80px;"><input class="data" type="text" id="vdataord" name="vdataord" size="10" style="padding:0; font-size: 10px; font-family: Arial; height:12; background-color:#99FFCC;" value="<% response.write(vdataord) %>"></div>
	</div>
	<div id="divvimpordine" style="position:absolute; top:50px; left:10px; width: 70px; height: 15px; background: #cccccc; border : 1px solid #000000; padding: 0px 2px 0px;">Imponibile
		<div style="position:absolute; top:0px; left:80px;"><input type="text" id="vimpnoiv" name="vimpnoiv" size="10" class="numeric" onblur="$(this).val($(this).val().replace('.',',')); calciva2(<% response.write(ivabase) %>,1);" onDblClick="calciva3(<% response.write(ivabase) %>,1);" style="padding:0; font-size: 10px; font-family: Arial; height:12; background-color:#99FFCC;" value="<% response.write(vimpnoiv) %>"></div>
	</div>
	<div id="divvimpordine" style="position:absolute; top:50px; left:170px; width: 70px; height: 15px; background: #cccccc; border : 1px solid #000000; padding: 0px 2px 0px;">Totale ivato
		<div style="position:absolute; top:0px; left:80px;"><input type="text" id="vimpordine" name="vimpordine" size="10" class="numeric" onblur="$(this).val($(this).val().replace('.',',')); calciva2(<% response.write(ivabase) %>,2);" onDblClick="calciva3(<% response.write(ivabase) %>,21);"  style="padding:0; font-size: 10px; font-family: Arial; height:12; background-color:#99FFCC;" value="<% response.write(vimpordine) %>"></div>
	</div>
	<div id="divvnoteordine" style="position:absolute; top:70px; left:10px; width: 70px; height: 15px; background: #cccccc; border : 1px solid #000000; padding: 0px 2px 0px;">Note riga
		<div style="position:absolute; top:0px; left:80px;"><input type="text" id="vnoteriga" name="vnoteriga" size="50" style="padding:0; font-size: 10px; font-family: Arial; height:12; background-color:#99FFCC;" value="<% response.write(vnoteriga) %>"></div>
	</div>
	<div id="divvnoteordine" style="position:absolute; top:90px; left:10px; width: 70px; height: 15px; background: #cccccc; border : 1px solid #000000; padding: 0px 2px 0px;">Note ordine
		<div style="position:absolute; top:0px; left:80px;"><textarea class="enter" rows="4" id="vnoteordine" name="vnoteordine" cols="50" style="font-family: Arial; font-size: 10px; background-color:#99FFCC;"><% response.write(vnoteordine) %></textarea></div>
	</div>
	<input type="hidden" id="vNumOrd" name="vNumOrd" value="<% response.write(vNumOrd) %>">
	<input type="hidden" id="vok" name="vok" value="ok">
	<div class="tasto_base" style="top:110px; left:10px; width: 60px; padding:0px 0px 0px;"><a href="#" onclick="$('#formFRordi').submit();">Salva</a></div>
	<div class="tasto_base" style="top:130px; left:10px; width: 60px; padding:0px 0px 0px;"><a href="#" onclick="location='InconsolevendiFRopera.asp?IDc=<% response.write(IDc) %>&IDord=<% response.write(IDord) %>&FRtipo=2'">Torna menu</a></div>

	</font>
	</form>
	<div id="divFRopera2x" style="position:absolute; display:block; top:160px; left:0px; width: 460px;">

	<%if IDord>0 then %>
	<div id="divFRopera1" style="position:absolute; top:15px; left:0px; width: 440px; height: 50px;">
	<iframe id="FRsub1" name="FRsub1" width="100%" height="100%" src="InconsolevendiFRoperaFRarti.asp?IDc=<% response.write(IDc) %>&IDord=<% response.write(IDord) %>&FRtipo=1" marginwidth="1" marginheight="1" align="top" border="0" frameborder="0" scrolling="no"></iframe>
	</div>
	<div id="divFRopera2" style="position:absolute; top:85px; left:0px; width: 440px; height: 180px;">
	<iframe id="FRsub2" name="FRsub2" width="100%" height="100%" src="InconsolevendiFRoperaFRarti.asp?IDc=<% response.write(IDc) %>&IDord=<% response.write(IDord) %>&FRtipo=2" marginwidth="1" marginheight="1" align="top" border="0" frameborder="0" scrolling="no"></iframe>
	</div>
	
	<%end if%>
	<script language=javascript>$('#vnoteordine').focus(); //$('#vdataord').select()</script>

	</div>
	<%
end if

if mid(accesstxt,2,1)="0" then 
	%>
	<div style="position:absolute; filter: alpha(opacity=0); -moz-opacity: 1.0; opacity: 1.0; background-color: #EEEEEE; top:0px; left:0px; width: 490px; height: 470px;"></div>
	<%
end if
%>