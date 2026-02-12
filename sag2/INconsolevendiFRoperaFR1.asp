<script language=javascript>
function FUNtipopaga(opetipo) {
	divtop=25;
	$("#divvimporto").css("display","none");
	$("#divvdare").css("display","none");
	$("#divvavere").css("display","none");
	$("#divvdatasca").css("display","none");
	$("#divvbancaapp").css("display","none");
	$("#divvfirmatario").css("display","none");
	$("#divvcontocor").css("display","none");
	$("#divvnumero").css("display","none");
	$("#divvdescrizione").css("display","none");
	$("#divCBFinanziaria").css("display","none");
	divtop+=20;
	if (opetipo==8) {
		$("#divvdare").css("display","block");
		$("#divvavere").css("display","block");
		$("#divvdare").css("top",divtop);
		$("#divvavere").css("top",divtop);
		
	} else {
		$("#divvimporto").css("display","block");
		$("#divvimporto").css("top",divtop);
	};
	if ((opetipo>2) && (opetipo<7)) {
		divtop+=20;
		$("#divvbancaapp").css("display","block");
		$("#divvfirmatario").css("display","block");
		$("#divvbancaapp").css("top",divtop);
		$("#divvfirmatario").css("top",divtop);
		if ((opetipo==3) || (opetipo==4)) {
			divtop+=20;
			$("#divvdatasca").css("display","block");
			$("#divvcontocor").css("display","block");
			$("#divvnumero").css("display","block");
			$("#divvcontocor").css("top",divtop)
			$("#divvnumero").css("top",divtop)
		};
	};
	divtop+=20;
	if (opetipo!=11) {
		$("#divvdescrizione").css("display","block");
		$("#divvdescrizione").css("top",divtop)
	} else {
		$("#divCBFinanziaria").css("display","block");
		$("#divCBFinanziaria").css("top",divtop)
	};
	divtop+=20;
	$("#divvtipopaga").css("top",divtop);
	if ((opetipo==12) || (opetipo==5)) {
		$("#divvdatasca").css("display","block");
	};
};


</script>

<%
if request.form("confform")="mod" then
	if IDsel>0 then
		vope=cint("0" & request.form("vope"))
		vdata=cdate(request.form("VData"))
		vDataSca=cdate(request.form("vDataSca"))
		'txData="'" & right("0"& day(cdate(request.form("VData"))),2) & "/" & right("0"& month(cdate(request.form("VData"))),2) & "/" & year(cdate(request.form("VData"))) & "'"
		'txDataSca="'" & right("0"& day(cdate(request.form("vDataSca"))),2) & "/" & right("0"& month(cdate(request.form("vDataSca"))),2) & "/" & year(cdate(request.form("vDataSca"))) & "'"
		if vope=11 then	
			if opesel=11 then
				sql="UPDATE Finanziamenti SET Finanziamenti.Data = '" & DateForSQL(vdata) & "', Finanziamenti.Importo = " & replace(int(csng("0" & request.form("VImporto"))*100)/100,",",".") & ", Finanziamenti.IDFinanziaria = " & request.form("CBFinanziaria") & " WHERE (((Finanziamenti.IDFinanziamento)=" & IDsel & "));"
				rs.open sql,conn
			else
				if session("TypeDB")=0 then
					sql="INSERT INTO Finanziamenti ( IDCliente, Data, Importo, Operazione, IDFinanziaria) VALUES(" & IDc & ", '" & DateForSQL(vdata) & "', " & replace(int(csng("0" & request.form("VImporto"))*100)/100,",",".") & ", 0, " & request.form("CBFinanziaria") & " );"
				else
					sql="INSERT INTO Finanziamenti ( IDCliente, Data, Importo, Operazione, IDFinanziaria,IDAz ) VALUES(" & IDc & ", '" & DateForSQL(vdata) & "', " & replace(int(csng("0" & request.form("VImporto"))*100)/100,",",".") & ", 0, " & request.form("CBFinanziaria") & "," & IDAz & " );"
				end if
				rs.open sql,conn
				sql="SELECT MAX(IDFinanziamento) AS mmax FROM Finanziamenti"
				rs.open sql,conn
				if not rs.EOF then
					IDsel=clng("0" & rs("mmax"))
				end if
				rs.close	
				sql="DELETE DaAv.IDDaAv FROM DaAv WHERE (((DaAv.IDDaAv)=" & IDsel & "));"
				rs.open sql,conn
			end if
		else
			if opesel=11 then
				sql="DELETE Finanziamenti.IDFinanziamento FROM Finanziamenti WHERE (((Finanziamenti.IDFinanziamento)=" & IDsel & "));"
				rs.open sql,conn
				Select Case vope
	   			Case 2, 7, 12, 18
	   				if session("TypeDB")=0 then
						sql ="INSERT INTO DaAv ( IDCliente, Data, Operazione, Descrizione, Dare, Avere ) VALUES(" & IDc & ", '" & DateForSQL(vdata) & "', " & vope & ", '" &  trim(replace(request.form("vdescrizione"), "'", "''")) & " ', 0, " & replace(int(csng("0" & request.form("VImporto"))*100)/100,",",".") & ")"
					else
						sql ="INSERT INTO DaAv ( IDCliente, Data, Operazione, Descrizione, Dare, Avere, IDAz ) VALUES(" & IDc & ", '" & DateForSQL(vdata) & "', " & vope & ", '" &  trim(replace(request.form("vdescrizione"), "'", "''")) & " ', 0, " & replace(int(csng("0" & request.form("VImporto"))*100)/100,",",".") & "," & IDAz & ")"
					end if
				Case 3, 4
					if session("TypeDB")=0 then
						sql ="INSERT INTO DaAv ( IDCliente, Data, Operazione, Descrizione, Dare, Avere, [Data Scadenza], [Banca Appoggio], Firmatario, CC, Numero ) VALUES(" & IDc & ", '" & DateForSQL(vdata) & "', " & vope & ", '" &  trim(replace(request.form("vdescrizione"), "'", "''")) & " ', 0, " & replace(int(csng("0" & request.form("VImporto"))*100)/100,",",".") & ", '" & DateForSQL(vDataSca) & "', '" & trim(replace(request.form("vBancaApp"), "'", "''")) & " ', '" & trim(replace(request.form("vFirmatario"), "'", "''")) & " ', '" & trim(replace(request.form("vContocor"), "'", "''")) & " ', '" & trim(replace(request.form("vNumero"), "'", "''")) & " ')"
					else
						sql ="INSERT INTO DaAv ( IDCliente, Data, Operazione, Descrizione, Dare, Avere, [Data Scadenza], [Banca Appoggio], Firmatario, CC, Numero, IDAz ) VALUES(" & IDc & ", '" & DateForSQL(vdata) & "', " & vope & ", '" &  trim(replace(request.form("vdescrizione"), "'", "''")) & " ', 0, " & replace(int(csng("0" & request.form("VImporto"))*100)/100,",",".") & ", '" & DateForSQL(vDataSca) & "', '" & trim(replace(request.form("vBancaApp"), "'", "''")) & " ', '" & trim(replace(request.form("vFirmatario"), "'", "''")) & " ', '" & trim(replace(request.form("vContocor"), "'", "''")) & " ', '" & trim(replace(request.form("vNumero"), "'", "''")) & " '," & IDAz & ")"
					end if
				Case 5, 6
					if session("TypeDB")=0 then
						sql ="INSERT INTO DaAv ( IDCliente, Data, Operazione, Descrizione, Dare, Avere, [Data Scadenza], [Banca Appoggio], Firmatario ) VALUES(" & IDc & ", '" & DateForSQL(vdata) & "', " & vope & ", '" &  trim(replace(request.form("vdescrizione"), "'", "''")) & "', 0, " & replace(int(csng("0" & request.form("VImporto"))*100)/100,",",".") & ", '" & DateForSQL(vDataSca) & "', '" & trim(replace(request.form("vBancaApp"), "'", "''")) & " ', '" & trim(replace(request.form("vFirmatario"), "'", "''")) & " ')"
					else
						sql ="INSERT INTO DaAv ( IDCliente, Data, Operazione, Descrizione, Dare, Avere, [Data Scadenza], [Banca Appoggio], Firmatario, IDAz ) VALUES(" & IDc & ", '" & DateForSQL(vdata) & "', " & vope & ", '" &  trim(replace(request.form("vdescrizione"), "'", "''")) & "', 0, " & replace(int(csng("0" & request.form("VImporto"))*100)/100,",",".") & ", '" & DateForSQL(vDataSca) & "', '" & trim(replace(request.form("vBancaApp"), "'", "''")) & " ', '" & trim(replace(request.form("vFirmatario"), "'", "''")) & " '," & IDAz & ")"
					end if
				Case 8
					if session("TypeDB")=0 then
						sql ="INSERT INTO DaAv ( IDCliente, Data, Operazione, Descrizione, Dare, Avere ) VALUES(" & IDc & ", '" & DateForSQL(vdata) & "', " & vope & ", '" &  trim(replace(request.form("vdescrizione"), "'", "''")) & " ', " & replace(int(csng("0" & request.form("vdare"))*100)/100,",",".") & ", " & replace(int(csng("0" & request.form("vavere"))*100)/100,",",".") & " )"
					else
						sql ="INSERT INTO DaAv ( IDCliente, Data, Operazione, Descrizione, Dare, Avere, IDAz ) VALUES(" & IDc & ", '" & DateForSQL(vdata) & "', " & vope & ", '" &  trim(replace(request.form("vdescrizione"), "'", "''")) & " ', " & replace(int(csng("0" & request.form("vdare"))*100)/100,",",".") & ", " & replace(int(csng("0" & request.form("vavere"))*100)/100,",",".") & "," & IDAz & " )"
					end if
				End Select
				rs.open sql,conn
				sql="SELECT MAX(IDDaAv) AS mmax FROM DaAv"
				rs.open sql,conn
				if not rs.EOF then
					IDsel=clng("0" & rs("mmax"))
				end if
				rs.close
			else

				Select Case vope
	   			Case 2, 7, 12, 18
	   				sql = "UPDATE DaAv SET DaAv.Data = '" & DateForSQL(vdata) & "', DaAv.Operazione = " & vope & ", DaAv.Descrizione = '" &  trim(replace(request.form("vdescrizione"), "'", "''")) & " ', DaAv.Dare = 0, DaAv.Avere = " & replace(int(csng("0" & request.form("VImporto"))*100)/100,",",".") & " WHERE (((DaAv.IDDaAv)=" & IDsel & "));"
				Case 3, 4

					sql = "UPDATE DaAv SET DaAv.Data = '" & DateForSQL(vdata) & "', DaAv.Operazione = " & vope & ", DaAv.Descrizione = '" &  trim(replace(request.form("vdescrizione"), "'", "''")) & " ', DaAv.Dare = 0, DaAv.Avere = " & replace(int(csng("0" & request.form("VImporto"))*100)/100,",",".") & ", DaAv.[Data Scadenza] = '" & DateForSQL(vDataSca) & "', DaAv.[Banca Appoggio] = '" & trim(replace(request.form("vBancaApp"), "'", "''")) & " ', DaAv.Firmatario = '" & trim(replace(request.form("vFirmatario"), "'", "''")) & " ', DaAv.CC = '" & trim(replace(request.form("vContocor"), "'", "''")) & " ', DaAv.Numero = '" & trim(replace(request.form("vNumero"), "'", "''")) & " '   WHERE (((DaAv.IDDaAv)=" & IDsel & "));"
				Case 5, 6
					sql = "UPDATE DaAv SET DaAv.Data = '" & DateForSQL(vdata) & "', DaAv.Operazione = " & vope & ", DaAv.Descrizione = '" &  trim(replace(request.form("vdescrizione"), "'", "''")) & " ', DaAv.Dare = 0, DaAv.Avere = " & replace(int(csng("0" & request.form("VImporto"))*100)/100,",",".") & ", DaAv.[Data Scadenza] = '" & DateForSQL(vDataSca) & "', DaAv.[Banca Appoggio] = '" & trim(replace(request.form("vBancaApp"), "'", "''")) & " ', DaAv.Firmatario = '" & trim(replace(request.form("vFirmatario"), "'", "''")) & " ' WHERE (((DaAv.IDDaAv)=" & IDsel & "));"
				Case 8
					sql = "UPDATE DaAv SET DaAv.Data = '" & DateForSQL(vdata) & "', DaAv.Operazione = " & vope & ", DaAv.Descrizione = '" &  trim(replace(request.form("vdescrizione"), "'", "''")) & " ', DaAv.Dare = " & replace(int(csng("0" & request.form("vdare"))*100)/100,",",".") & ", DaAv.Avere = " & replace(int(csng("0" & request.form("vavere"))*100)/100,",",".") & " WHERE (((DaAv.IDDaAv)=" & IDsel & "));"
				End Select
				'response.write(sql)
			
				
				rs.open sql,conn			
			end if
		end if
		opesel=vope
		%>
		<script language=javascript>top.location='index.asp?page=console&consoleact=3&IDc=<% response.write(IDc) %>&retdaavIDsel=<% response.write(IDsel) %>&retdaavopesel=<% response.write(vope) %>';</script>
		<%
	else
		vope=cint("0" & request.form("vope"))
		vdata=cdate(request.form("VData"))
		vDataSca=cdate(request.form("vDataSca"))
		'txData="'" & right("0"& day(cdate(request.form("VData"))),2) & "/" & right("0"& month(cdate(request.form("VData"))),2) & "/" & year(cdate(request.form("VData"))) & "'"
		'txDataSca="'" & right("0"& day(cdate(request.form("vDataSca"))),2) & "/" & right("0"& month(cdate(request.form("vDataSca"))),2) & "/" & year(cdate(request.form("vDataSca"))) & "'"
		if vope=11 then	
			sql="INSERT INTO Finanziamenti ( IDCliente, Data, Importo, Operazione, IDFinanziaria, IDAz ) VALUES( " & IDc & ", '" & DateForSQL(vdata) & "' , " & replace(int(csng("0" & request.form("VImporto"))*100)/100,",",".") & " , 0 , " & request.form("CBFinanziaria") & "," & IDAz & ");"
			rs.open sql,conn
			sql="SELECT MAX(IDFinanziamento) AS mmax FROM Finanziamenti"
			rs.open sql,conn
			if not rs.EOF then
				IDsel=clng("0" & rs("mmax"))
			end if
			rs.close	
		else
			Select Case vope
	    	Case 2, 7, 12, 18
				sql ="INSERT INTO DaAv ( IDCliente, Data, Operazione, Descrizione, Dare, Avere, IDAz ) VALUES(" & IDc & ", '" & DateForSQL(vdata) & "', " & vope & ", '" & trim(replace(request.form("vdescrizione"), "'", "''")) & " ', 0, " & replace(int(csng("0" & request.form("VImporto"))*100)/100,",",".") & "," & IDAz & ")"
			Case 3, 4
				sql ="INSERT INTO DaAv ( IDCliente, Data, Operazione, Descrizione, Dare, Avere, [Data Scadenza], [Banca Appoggio], Firmatario, CC, Numero, IDAz ) VALUES(" & IDc & ", '" & DateForSQL(vdata) & "', " & vope & ", '" &  trim(replace(request.form("vdescrizione"), "'", "''")) & " ', 0, " & replace(int(csng("0" & request.form("VImporto"))*100)/100,",",".") & ", '" & DateForSQL(vDataSca) & "', '" & trim(replace(request.form("vBancaApp"), "'", "''")) & " ', '" & trim(replace(request.form("vFirmatario"), "'", "''")) & " ', '" & trim(replace(request.form("vContocor"), "'", "''")) & " ', '" & trim(replace(request.form("vNumero"), "'", "''")) & " '," & IDAz & ")"
			Case 5, 6
				sql ="INSERT INTO DaAv ( IDCliente, Data, Operazione, Descrizione, Dare, Avere, [Data Scadenza], [Banca Appoggio], Firmatario, IDAz ) VALUES(" & IDc & ", '" & DateForSQL(vdata) & "', " & vope & ", '" &  trim(replace(request.form("vdescrizione"), "'", "''")) & "', 0, " & replace(int(csng("0" & request.form("VImporto"))*100)/100,",",".") & ", '" & DateForSQL(vDataSca) & "', '" & trim(replace(request.form("vBancaApp"), "'", "''")) & " ', '" & trim(replace(request.form("vFirmatario"), "'", "''")) & " '," & IDAz & ")"
			Case 8
				sql ="INSERT INTO DaAv ( IDCliente, Data, Operazione, Descrizione, Dare, Avere, IDAz ) VALUES(" & IDc & ", '" & DateForSQL(vdata) & "', " & vope & ", '" &  trim(replace(request.form("vdescrizione"), "'", "''")) & " ', " & replace(int(csng("0" & request.form("vdare"))*100)/100,",",".") & ", " & replace(int(csng("0" & request.form("vavere"))*100)/100,",",".") & "," & IDAz & ")"
			End Select
			response.write(sql)
			rs.open sql,conn
			sql="SELECT MAX(IDDaAv) AS mmax FROM DaAv"
			rs.open sql,conn
			if not rs.EOF then
				IDsel=clng("0" & rs("mmax"))
			end if
			rs.close
		end if
		%>
		<script language=javascript>top.location='index.asp?page=console&consoleact=3&IDc=<% response.write(IDc) %>&retdaavIDsel=<% response.write(IDsel) %>&retdaavopesel=<% response.write(vope) %>';</script>
		<%

	end if
end if
if delpas=1 then
	if opesel=11 then	
		sql ="DELETE FROM Finanziamenti WHERE (((Finanziamenti.IDFinanziamento)=" & IDsel & "));"
		rs.open sql,conn
	else
		sql ="DELETE FROM DaAv WHERE (((DaAv.IDDaAv)=" & IDsel & "));"
		rs.open sql,conn
	end if
	%>
	<script language=javascript>top.location='index.asp?page=console&consoleact=3&IDc=<% response.write(IDc) %>';</script>
	<%
end if
if request.form("confform")="new" then
	xvdatasca=date()
	xvdata=date()
	xvimporto=csng("0" & request.form("vimporto"))
	xvdare=csng("0" & request.form("vdare"))
	xvavere=csng("0" & request.form("vavere"))
	xVBancaApp=request.form("VBancaApp")		
	xVFirmatario=request.form("VFirmatario")		
	xVContocor=request.form("VContocor")		
	xVnumero=request.form("Vnumero")		
	xVDescrizione=request.form("VDescrizione")		
	xvIDFinanziaria=clng("0" & request.form("vIDFinanziaria"))
	if opesel=0 then 
		opesel=1
	end if
	IDsel=0
else
	xvimporto=0
	xvdare=0
	xvavere=0
	xvdatasca=date()	
	xVBancaApp=""	
	xVFirmatario=""	
	xVContocor=""	
	xVnumero=""	
	xVDescrizione=""	
	xvIDFinanziaria=0
	if opesel=0 then 
		opesel=1
	end if
end if
'ope=clng("0" & request.querystring("ope"))
'session("opeve")=ope
'IDDaAv=clng("0" & request.querystring("IDDaAv"))

if IDsel>0 then
	if opesel=11 then
		rs.open "SELECT Finanziamenti.* FROM Finanziamenti WHERE (((Finanziamenti.IDFinanziamento)=" & IDsel & "));",conn
		xvdata=rs("data")
		xvimporto=rs("Importo")
		xvIDFinanziaria=rs("IDFinanziaria")
		rs.close
	else
		rs.open "SELECT DaAv.* FROM DaAv WHERE (((DaAv.IDDaAv)=" & IDsel & "));",conn
		xvdata=rs("data")
		xVDescrizione=rs("Descrizione")
		Select Case opesel
		Case 2, 7, 12, 18
	   		xvimporto = rs("Avere")
	    Case 3, 4
	   		xvimporto = rs("Avere")
	   		xvdatasca = rs("Data Scadenza")
			xVBancaApp=trim(rs("Banca Appoggio"))
	        xVFirmatario=trim(rs("Firmatario"))
	        xVContocor=trim(rs("CC"))
	        xVnumero=trim(rs("Numero"))
	    Case 5, 6
	       	xvimporto = rs("Avere")
	   		xvdatasca = rs("Data Scadenza")
	        xVBancaApp=trim(rs("Banca Appoggio"))
	        xVFirmatario=trim(rs("Firmatario"))
	    Case 8
	    	xvAvere  = rs("Avere")
	    	xvDare  = rs("Dare")
	    End Select
		rs.close
	end if
	%>
	</head>

	<div style="position:absolute; top:4px; left:5px; width: 300px; height: 15px; background: #cccccc; border : 1px solid #000000; padding: 0px 5px 0px; color:#008000; font-size: 12px; ">Modifica pagamento</div>
	<%
else
	%>
	<div style="position:absolute; top:4px; left:5px; width: 300px; height: 15px; background: #cccccc; border : 1px solid #000000; padding: 0px 5px 0px; color:#CC0000; font-size: 12px;">Nuovo pagamento</div>
	<%
end if
	%>
	<form method="POST" id="formFRdaav" action="INconsolevendiFRopera.asp?IDc=<% response.write(IDc) %>&opesel=<% response.write(opesel) %>&IDsel=<% response.write(IDsel) %>&FRtipo=1">
	<font color="#000000" size="1">
	<div id="divvdata" style="position:absolute; top:25px; left:5px; width: 180px; height: 18px; background: #cccccc; border : 1px solid #000000; padding: 0px 2px 0px;">Data operazione<div style="position:absolute; top:0px; left:115px;">
		<input type="text" class="data" id="vdata" name="vdata" size="10" style="padding:0; font-size: 10px; font-family: Arial; height:12;background-color:#99FFCC;" value="<% response.write(xvdata) %>"></div></div>
	
		
	<div id="divvdare" style="position:absolute; top:45px; left:5px; width: 180px; height: 18px; background: #cccccc; border : 1px solid #000000; padding: 0px 2px 0px;">Imp.Dare<div style="position:absolute; top:0px; left:115px;">
		<input type="text" id="vdare" class="numeric" onblur="$(this).val($(this).val().replace('.',','));" name="vdare" size="10" style="padding:0; font-size: 10px; font-family: Arial; height:12;background-color:#99FFCC;" value="<% response.write(xvdare) %>"></div></div>
	
	
	<div id="divvavere" style="position:absolute; top:45px; left:200px; width: 180px; height: 18px; background: #cccccc; border : 1px solid #000000; padding: 0px 2px 0px;">Imp.Avere<div style="position:absolute; top:0px; left:115px;">
		<input type="text" id="vavere" class="numeric" onblur="$(this).val($(this).val().replace('.',','));" name="vavere" size="10" style="padding:0; font-size: 10px; font-family: Arial; height:12;background-color:#99FFCC;" value="<% response.write(xvavere) %>"></div></div>
	
	<div id="divvimporto" style="position:absolute; top:65px; left:5px; width: 180px; height: 18px; background: #cccccc; border : 1px solid #000000; padding: 0px 2px 0px;">Importo<div style="position:absolute; top:0px; left:115px;">
		<input type="text" id="vimporto" class="numeric" onblur="$(this).val($(this).val().replace('.',','));" name="vimporto" size="10" style="padding:0; font-size: 10px; font-family: Arial; height:12;background-color:#99FFCC;" value="<% response.write(xvimporto) %>"></div></div>
	
	<div id="divvdatasca" style="position:absolute; top:45px; left:215px; width: 180px; height: 18px; background: #cccccc; border : 1px solid #000000; padding: 0px 2px 0px;">Data Scad.<div style="position:absolute; top:0px; left:115px;">
		<input type="text" class="data" id="vdatasca" name="vdatasca" size="10" style="padding:0; font-size: 10px; font-family: Arial; height:12;background-color:#99FFCC;" value="<% response.write(xvDataSca) %>"></div></div>
	
	<div id="divvbancaapp" style="position:absolute; top:85px; left:5px; width: 180px; height: 18px; background: #cccccc; border : 1px solid #000000; padding: 0px 2px 0px;">Banca<div style="position:absolute; top:0px; left:70px;">
		<input type="text" id="vbancaapp" name="vbancaapp" size="21" maxlength="50"  style="padding:0; font-size: 10px; font-family: Arial; height:12;background-color:#99FFCC;" value="<% response.write(xvbancaapp) %>"></div></div>
	<div id="divvfirmatario" style="position:absolute; top:85px; left:215px; width: 180px; height: 18px; background: #cccccc; border : 1px solid #000000; padding: 0px 2px 0px;">Firma<div style="position:absolute; top:0px; left:70px;">
		<input type="text" id="vfirmatario" name="vfirmatario" size="21" maxlength="30" style="padding:0; font-size: 10px; font-family: Arial; height:12;background-color:#99FFCC;" value="<% response.write(xvfirmatario) %>"></div></div>
	<div id="divvcontocor" style="position:absolute; top:105px; left:5px; width: 180px; height: 18px; background: #cccccc; border : 1px solid #000000; padding: 0px 2px 0px;">C/C<div style="position:absolute; top:0px; left:70px;">
		<input type="text" id="vcontocor" name="vcontocor" size="21" maxlength="10" style="padding:0; font-size: 10px; font-family: Arial; height:12;background-color:#99FFCC;" value="<% response.write(xvcontocor) %>"></div></div>
	<div id="divvnumero" style="position:absolute; top:105px; left:215px; width: 180px; height: 18px; background: #cccccc; border : 1px solid #000000; padding: 0px 2px 0px;">num. assegno<div style="position:absolute; top:0px; left:110px;">
		<input type="text" id="vnumero" name="vnumero" size="10" maxlength="10" style="padding:0; font-size: 10px; font-family: Arial; height:12;background-color:#99FFCC;" value="<% response.write(xvnumero) %>"></div></div>
	<div id="divvdescrizione" style="position:absolute; top:125px; left:5px; width: 390px; height: 18px; background: #cccccc; border : 1px solid #000000; padding: 0px 2px 0px;">Descrizione<div style="position:absolute; top:0px; left:70px;">
		<input type="text" id="vdescrizione" name="vdescrizione" size="53"  maxlength="50" style="padding:0; font-size: 10px; font-family: Arial; height:12;background-color:#99FFCC;" value="<% response.write(xvdescrizione) %>"></div></div>
	<div id="divCBFinanziaria" style="position:absolute; top:145px; left:5px; width: 390px; height: 18px; background: #cccccc; border : 1px solid #000000; padding: 0px 2px 0px;">finanziaria<div style="position:absolute; top:0px; left:70px;">
		<select size="1" id="CBFinanziaria" name="CBFinanziaria" style="padding:3; font-size: 10px; font-family: Arial; height:20px; background: #cccccc; border : 1px solid #000000; padding: 0px 2px 0px;">
		<option value="0" <% if vIDFinanziaria=0 then response.write("selected") end if%>)%>>seleziona ...</option>
		<%
        	rs.open "SELECT Finanziarie.* FROM Finanziarie;",conn
        	do while not rs.EOF
        		if rs("IDFinanziaria")=vIDFinanziaria then
        			sell=" selected style=""background-color:#FFFF00"""
        		else
        			sell=""
        		end if
        		%>
			<option value=<% response.write("" & rs("IDFinanziaria") & "" & sell)%>><% response.write(rs("Finanziaria"))%></option>
				<%
          		rs.Movenext
        	loop
        	rs.close
        %>
		</select>
		</div></div>
	<div id="divvtipopaga" style="position:absolute; top:165px; left:5px; width: 390px; height:50px; background: #cccccc; border : 1px solid #000000; padding: 0px 2px 0px;" >tipo<br>pagam.
		<div style="position:absolute; border : 1px solid white; top:0px; left:50px; width: 110px; height: 14px;padding:0;"><input type="radio" value="2" name="vope"  style="width: 12px; height: 12px; padding:0;" onclick="FUNtipopaga(2)" <% if opesel=2 then response.write("checked ") end if%>><font size="1">Contanti</font></div>
		<div style="position:absolute; border : 1px solid white; top:0px; left:163px; width: 110px; height: 14px;padding:0;"><input type="radio" value="3" name="vope" style="width: 12px; height: 12px; padding:0;" onclick="FUNtipopaga(3)" <% if opesel=3 then response.write("checked ") end if%>><font size="1">Assegni</font></div>
		<div style="position:absolute; border : 1px solid white; top:0px; left:276px; width: 110px; height: 14px;padding:0;"><input type="radio" value="4" name="vope" style="width: 12px; height: 12px; padding:0;" onclick="FUNtipopaga(4)" <% if opesel=4 then response.write("checked ") end if%>><font size="1">Effetti</font></div>
		<div style="position:absolute; border : 1px solid white; top:15px; left:50px; width: 110px; height: 14px;padding:0;"><input type="radio" value="7" name="vope" style="width: 12px; height: 12px; padding:0;" onclick="FUNtipopaga(7)" <% if opesel=7 then response.write("checked ") end if%>><font size="1">Pos/C.Cred.</font></div>
		<div style="position:absolute; border : 1px solid white; top:15px; left:163px; width: 110px; height: 14px;padding:0;"><input type="radio" value="18" name="vope" style="width: 12px; height: 12px; padding:0;" onclick="FUNtipopaga(18)" <% if opesel=18 then response.write("checked ") end if%>><font size="1">Bonifici</font></div>
		<div style="position:absolute; border : 1px solid white; top:15px; left:276px; width: 110px; height: 14px;padding:0;"><input type="radio" value="12" name="vope" style="width: 12px; height: 12px; padding:0;" onclick="FUNtipopaga(12)" <% if opesel=12 then response.write("checked ") end if%>><font size="1">Ri.Ba.</font></div>
		<div style="position:absolute; border : 1px solid white; top:30px; left:50px; width: 110px; height: 14px;padding:0;"><input type="radio" value="11" name="vope" style="width: 12px; height: 12px; padding:0;" onclick="FUNtipopaga(11)" <% if opesel=11 then response.write("checked ") end if%>><font size="1">Finanziam.</font></div>
		<div style="position:absolute; border : 1px solid white; top:30px; left:163px; width: 110px; height: 14px;padding:0;"><input type="radio" value="5" name="vope" style="width: 12px; height: 12px; padding:0;" onclick="FUNtipopaga(5)" <% if opesel=5 then response.write("checked ") end if%>><font size="1">Pagherò</font></div>
		<div style="position:absolute; border : 1px solid white; top:30px; left:276px; width: 110px; height: 14px;padding:0;"><input type="radio" value="8" name="vope" style="width: 12px; height: 12px; padding:0;" onclick="FUNtipopaga(8)" <% if opesel=8 then response.write("checked ") end if%>><font size="1">Dare/Avere</font></div>
	</div>
	
	<script language=javascript>FUNtipopaga(<% response.write(opesel) %>);</script>	
		
	<input type="hidden" id="confform" name="confform" value="mod">
	<input type="hidden" id="opevec" name="opevec" value="mod">
	</font>
	
	<div class="tasto_base" style="top:25px; left:325px; width: 60px; padding:0px 0px 0px;"><a href="#" onclick="$('#formFRdaav').submit();">Salva</a></div>
	<div class="tasto_base" style="top:5px; left:400px; width: 80px; padding:0px 0px 0px;"><a href="#" onclick="top.location='index.asp?page=console&consoleact=3&IDc=<%response.write(IDc)%>'">Torna menu</a></div>

	<% if IDsel>0 then %>
	<div class="tasto_base" style="top:5px; left:325px; width: 60px; padding:0px 0px 0px;"><a href="#" onclick="$('#confform').val('new'); $('#formFRdaav').submit();">Nuovo Pag.</a></div>

	<% end if %>
	</form>
	
<% if IDsel>0 then %>
<div class="tasto_base" style="top:25px; left:400px; width: 80px; padding:0px 0px 0px;"><a href="#" onclick="$('#tastodisadel').css('display','block'); $('#tastoconfdel').css('display','block'); $('#tastoconfdel').animate({ width:'250'}, 1000);">Cancella pag.</a></div>
<% end if %>
<div style="position:absolute; top:178px; left:0px; width: 488px; height: 0px;border: 1px solid #666666;"></div>

<% if IDsel>0 then %>
<div id="divFRPrNv" style="position:absolute; top:180px; left:0px; width: 490px; height: 200px;" >
 <iframe name="FRPrNv" width="100%" height="100%" src="InconsolevendiFRoperaFRPrNo.asp?vis=0&ope=<% response.write(opesel) %>&IDDaAv=<% response.write(IDsel) %>&IDc=<% response.write(IDc) %>" marginwidth="1" marginheight="1" align="top" border="0" frameborder="0" scrolling="no"></iframe>
</div>
<div class="tasto_base" id="tprno1" style="display:block; top:180px; left:400px; width: 80px; padding:0px 0px 0px;"><a href="#" onclick="$('#tprno1').css('display','none'); $('#tprno2').css('display','block'); FRPrNv.location='InconsolevendiFRoperaFRPrNo.asp?vis=1&ope=<% response.write(opesel) %>&IDDaAv=<% response.write(IDsel) %>&IDc=<% response.write(IDc) %>';">Gestione</a></div>
<div class="tasto_base" id="tprno2" style="display:none; top:180px; left:400px; width: 80px; padding:0px 0px 0px;"><a href="#" onclick="$('#tprno2').css('display','none'); $('#tprno1').css('display','block'); FRPrNv.location='InconsolevendiFRoperaFRPrNo.asp?vis=0&ope=<% response.write(opesel) %>&IDDaAv=<% response.write(IDsel) %>&IDc=<% response.write(IDc) %>';">Riepilogo</a></div>
<% end if %>


<div id="tastodisadel" style="display:none; position:absolute; filter: alpha(opacity=50); -moz-opacity: 1.0; opacity: 0.5; background-color: #EEEEEE; top:0px; left:0px; width: 490px; height: 470px"></div>
<div id="tastoconfdel" style="display:none; position:absolute;background: #cccccc; border : 1px solid #000000; top:110px; right:0px; width: 0px; height: 50px; ">
<div style="position:absolute; top:10px; left:10px;">Confermi cancellazione pagamento ?</div><font size="2"><div style="position:absolute; top:25px; left:50px; width: 20px; height: 12px; background: #336600; color=#FFFFFF; text-align:center;">
<a href="#" style="text-decoration : none; color:#FFFFFF; padding: 2px;" onclick="location.href='InconsolevendiFRopera.asp?delpas=1&IDc=<% response.write(IDc) %>&opesel=<% response.write(opesel) %>&IDsel=<% response.write(IDsel) %>&FRtipo=1'">SI</a></div>
<div style="position:absolute; top:25px; left:100px; width: 20px; height: 12px ;background: #800000;text-align:center;">
<a href="#" style="text-decoration : none; color:#FFFFFF; padding: 2px;" onclick="$('#tastoconfdel').animate({ width:'0'}, 1000, function() {$('#tastodisadel').css('display','none'); $('#tastoconfdel').css('display','none');});">NO</a></div></font>
</div>

<%
if mid(accesstxt,2,1)="0" then 
	%>
	<div style="position:absolute; filter: alpha(opacity=0); -moz-opacity: 1.0; opacity: 1.0; background-color: #EEEEEE; top:0px; left:0px; width: 330px; height: 200px;"></div>
	<%
end if
%>