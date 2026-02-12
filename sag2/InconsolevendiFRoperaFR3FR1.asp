<!doctype html>
<html>

	<head>

	<link rel="stylesheet" type="text/css" href="css/style2012.css">

<script src="http://code.jquery.com/jquery-latest.js"></script>
	<link type="text/css" href="css/south-street/jquery-ui-1.8.21.custom.css" rel="stylesheet" />
	<script type="text/javascript" src="js/jquery-1.7.2.min.js"></script>
	<script type="text/javascript" src="js/jquery-ui-1.8.21.custom.min.js"></script>
	<script type="text/javascript" src="js/i18n/jquery.ui.datepicker-it.js" ></script>
	<script type="text/javascript" src="js/sagweb2012.js"></script>

</head>




<body>

<%
Function DateForSQL(data)
  DateForSQL = Year(data)&right("00" & Month(data),2)&right("00" & Day(data),2)
End Function

IDAz=session("IDAz")
conn=session("conn")
Set rs = Server.CreateObject("ADODB.Recordset")
Set rs2 = Server.CreateObject("ADODB.Recordset")

	actfat=cint("0" & request.querystring("actfat"))
	IDfat=clng("0" & request.querystring("IDfat"))
	IDc=clng("0" & request.querystring("IDc"))
	IDOrd=clng("0" & request.querystring("IDOrd"))

fatope=request.form("fatope")
	if IDp>0 then
		sql = "SELECT Max(FatClie1.Numero) AS MAxNum FROM FatClie1 INNER JOIN Anagrafico ON FatClie1.IDCliente = Anagrafico.IDClienti WHERE (((Anagrafico.Riv)=0) AND ((Anagrafico.IDPoint)=" & IDp & ") and (FatClie1.IDAz = " & IDAz & "));"
	else	
		sql = "SELECT Max(FatClie1.Numero) AS MAxNum FROM FatClie1 INNER JOIN Anagrafico ON FatClie1.IDCliente = Anagrafico.IDClienti WHERE (((Anagrafico.Riv)=0) and (FatClie1.IDAz = " & IDAz & "));"
	end if
	rs.open sql,conn
	maxNum=rs("Maxnum")
	rs.close
	if clng("0" & maxNum)=0 then
		maxNum=((year(date())-2000)*10000)+2000000
	end if
	if session("tipovistafat")=0 then
  		visfatt=maxNum
  	else
  		visfatt=cint(right(" " & maxNum,4))
  	end if
	if fatope="ok" then
		rigfat=clng("0" & request.form("rigfat"))
		if rigfat>0 then
			vdata=cdate(request.form("vDataFat"))
			if IDfat=0 then
	
				sql ="INSERT INTO FatClie1 ( IDCliente, Numero, Data, Documento, intestazione, Intriga2, Intriga3, Intriga4, PIva, Pagamento, IDAz ) VALUES( " & IDc & ", " & MaxNum + 1 & ", '" & DateForSQL(vdata) & "', 'Fattura', '" & trim(replace(request.form("vIntestazione"), "'", "''")) & "', '" & trim(replace(request.form("vIntriga2"), "'", "''")) & "', '" & trim(replace(request.form("vIntriga3"), "'", "''")) & "', '" & trim(replace(request.form("vIntriga4"), "'", "''")) & "', '" & trim(replace(request.form("vpivafat"), "'", "''")) & "', '" & trim(replace(request.form("vPagamento"), "'", "''")) & "'," & IDAz & ");"
		'response.write(sql)
				rs.open sql,conn
				sql = "SELECT Max(FatClie1.IDFat) AS UltCod FROM FatClie1 WHERE (((FatClie1.IDCliente)=" & IDc & "));"
				rs.open sql,conn
				IDFat=rs("UltCod")
				rs.close
				for ttt=1 to rigfat
					sql = "INSERT INTO FatClie2 ( IDFat, Descrizione, Qta, Prezzo , Sconto , Iva, IDAz ) VALUES( "& IDFat & ", '" & trim(replace(request.form("vfatdes" & ttt), "'", "''")) & "', " & int("0" & request.form("vfatqta" & ttt)) & ", " & replace(int(csng( request.form("vfatimp" & ttt))*100)/100,",",".") & ", " & replace(int(csng("0" & request.form("vfatsco" & ttt))*100)/100,",",".") & ", " & cint("0" & request.form("vfativa" & ttt)) & "," & IDAz & ");"
					rs.open sql,conn
				next
				actfat=1
			else
				sql = "UPDATE FatClie1 SET FatClie1.Intestazione = '" & trim(replace(request.form("vIntestazione"), "'", "''")) & "', FatClie1.Intriga2 = '" & trim(replace(request.form("vIntriga2"), "'", "''")) & "', FatClie1.Intriga3 = '" & trim(replace(request.form("vIntriga3"), "'", "''")) & "', FatClie1.Intriga4 = '" & trim(replace(request.form("vIntriga4"), "'", "''")) & "', FatClie1.Documento = '" & trim(replace(request.form("vTipoFat"), "'", "''")) & "', FatClie1.PIva = '" & trim(replace(request.form("vpivafat"), "'", "''")) & "', FatClie1.Pagamento = '" & trim(replace(request.form("vPagaFat"), "'", "''")) & "', FatClie1.Numero = " & request.form("vNumFat") & ", FatClie1.Data = '" & DateForSQL(vdata) & "' WHERE (((FatClie1.IDFat)=" & IDFat &"));"
				'response.write(sql)
				rs.open sql,conn
				strdel=""
				for ttt=1 to rigfat
					if clng("0" & request.form("vidfat" & ttt))>0 then
						strdel=strdel & request.form("vidfat" & ttt) & ","
					end if
				next
				if len(strdel)>0 then
					strdel=left(strdel,len(strdel)-1)
				end if
				sql = "DELETE FROM FatClie2 WHERE (NOT (IDFat2 IN (" & strdel & "))) AND (IDFat = " & IDfat & ")"
				rs.open sql,conn
				for ttt=1 to rigfat
					IDFat2=clng("0" & request.form("vidfat" & ttt))
			'response.write(trim(replace(request.form("vfatdes" & ttt), "'", "''")))
					if IDFat2>0 then
						sql = "UPDATE FatClie2 SET FatClie2.Descrizione = '" & trim(replace(request.form("vfatdes" & ttt), "'", "''")) & " ', FatClie2.Qta = " & int("0" & request.form("vfatqta" & ttt)) & ", FatClie2.Prezzo = " & replace(int(csng( request.form("vfatimp" & ttt))*100)/100,",",".") & ", FatClie2.Sconto = " & replace(int(csng("0" & request.form("vfatsco" & ttt))*100)/100,",",".") & ", FatClie2.Iva = " & clng("0" & request.form("vfativa" & ttt)) & " WHERE (((FatClie2.IDFat2)=" & IDFat2 & "));"
					else
						sql = "INSERT INTO FatClie2 ( IDFat, Descrizione, Qta, Prezzo , Sconto , Iva, IDAz ) VALUES( "& IDFat & ", '" & trim(replace(request.form("vfatdes" & ttt), "'", "''")) & "', " & int("0" & request.form("vfatqta" & ttt)) & ", " & replace(int(csng( request.form("vfatimp" & ttt))*100)/100,",",".") & ", " & replace(int(csng("0" & request.form("vfatsco" & ttt))*100)/100,",",".") & ", " & cint("0" & request.form("vfativa" & ttt)) & "," & IDAz & ");"
					end if
					rs.open sql,conn
				next
				'response.write(sql)
				
				actfat=1
			end if
			%>
			<script language=javascript>parent.location='InconsolevendiFRopera.asp?actfat=1&FRtipo=3&IDc=<% response.write(IDc) %>&IDOrd=<% response.write(IDOrd)%>&IDfat=<% response.write(IDfat)%>';</script>
			<%

		end if
	end if
	if fatope="add" or fatope="del" then
		rigfat=clng("0" & request.form("rigfat"))
		vNumFat=request.form("vNumFat")
		vDataFat=request.form("vDataFat")
		vintestazione=request.form("vintestazione")
		vintriga2= request.form("vintriga2")
		vintriga3= request.form("vintriga3")
		vintriga4= request.form("vintriga4")
		vTipoFat= request.form("vTipoFat")
		vpIvafat = request.form("vpIvafat")
		vPagaFat= request.form("vPagaFat")
	
	else
		vNumFat=maxNum+1
		vDataFat=date()
		vintestazione=""
		vintriga2= ""
		vintriga3= ""
		vintriga4= ""
		vTipoFat= "Fattura"
		vpIvafat = ""
		vPagaFat= ""

		if actfat=1 then
			sql = "SELECT FatClie1.* FROM FatClie1 WHERE (((FatClie1.IDFat)=" & IDfat &"));"
			'response.write(sql)
			rs.open sql,conn
			vNumFat=int("0" &rs("Numero"))
			vDataFat=rs("data")
			vintestazione=trim(rs("intestazione"))
			vintriga2= trim(rs("Intriga2"))
			vintriga3= trim(rs("Intriga3"))
			vintriga4= trim(rs("Intriga4"))
			vTipoFat= trim(rs("Documento"))
			vpIvafat= trim(rs("PIva"))
			vPagaFat= trim(rs("Pagamento"))
			rs.close
		end if
		if actfat=3 or actfat=4 then
			sql = "SELECT FatClie1.* FROM FatClie1 WHERE (((FatClie1.IDFat)=" & IDfat &"));"
			'response.write(sql)
			rs.open sql,conn
			'vNumFat=int("0" &rs("Numero"))
			'vDataFat=rs("data")
			vintestazione=trim(rs("intestazione"))
			vintriga2= trim(rs("Intriga2"))
			vintriga3= trim(rs("Intriga3"))
			vintriga4= trim(rs("Intriga4"))
			vTipoFat= trim(rs("Documento"))
			vpIvafat= trim(rs("PIva"))
			vPagaFat= trim(rs("Pagamento"))
			rs.close
			
		end if
	end if	
%>
<font color="#000000">

	<form method="POST" id="formfat" action="InconsolevendiFRoperaFR3FR1.asp?actfat=12&FRtipo=3&IDc=<% response.write(IDc) %>&IDOrd=<% response.write(IDOrd)%>&IDfat=<% 
	if actfat=3 or actfat=4 or actfat=5 then 
		response.write("0")
	else
		response.write(IDFat)
	end if
	%>">
	<div id="editfatt" style="position:absolute; overflow: auto; top:0px; left:0px; width: 490px; height: 230px;">


			<div id="divvTipoFat" style="position:absolute; top:0px; left:0px; width: 480px; height: 80px; background: #cccccc; color:#000000; font-size: 10px;">Tipo Doc.
			<div style="position:absolute; top:0px; left:65px;"><input type="text" id="vTipoFat" name="vTipoFat" size="11" maxlength="20" style="padding:0; font-size: 10px; font-family: Arial; height:12; background-color:#99FFCC;" value="<% response.write(vTipoFat) %>"></div></div>
			<div id="divvNumFat" style="position:absolute; top:14px; left:0px; width: 160px; height: 14px; background: #cccccc; color:#000000; font-size: 10px;">Num.Fatt.
			<div style="position:absolute; top:0px; left:65px;"><input type="text" id="vNumFat" name="vNumFat" size="11" maxlength="10" style="padding:0; font-size: 10px; font-family: Arial; height:12; background-color:#99FFCC;" value="<% response.write(vNumFat) %>"></div></div>
			<div id="divvDataFat" style="position:absolute; top:28px; left:0px;width: 160px; height: 14px; background: #cccccc; color:#000000; font-size: 10px;">Data Fatt.
			<div style="position:absolute; top:0px; left:65px;"><input type="text" class="data" id="vDataFat" name="vDataFat" size="11" maxlength="10" style="padding:0; font-size: 10px; font-family: Arial; height:12; background-color:#99FFCC;" value="<% response.write(vDataFat) %>"></div></div>
			<div id="divvIntestazione" style="position:absolute; top:0px; left:160px; width: 300px; height: 14px; background: #cccccc; color:#000000; font-size: 10px;">Intestazione
			<div style="position:absolute; top:0px; left:80px;"><input type="text" id="vintestazione" name="vintestazione" size="48" maxlength="50" style="padding:0; font-size: 10px; font-family: Arial; height:12; background-color:#99FFCC;" value="<% response.write(vintestazione) %>"></div>
			<div style="position:absolute; top:14px; left:1px;"><input type="text" id="vintriga2" name="vintriga2" size="60" maxlength="50" style="padding:0; font-size: 10px; font-family: Arial; height:12; background-color:#99FFCC;" value="<% response.write(vintriga2) %>"></div>
			<div style="position:absolute; top:28px; left:1px;"><input type="text" id="vintriga3" name="vintriga3" size="60" maxlength="50" style="padding:0; font-size: 10px; font-family: Arial; height:12; background-color:#99FFCC;" value="<% response.write(vintriga3) %>"></div>
			<div style="position:absolute; top:42px; left:1px;"><input type="text" id="vintriga4" name="vintriga4" size="60" maxlength="50" style="padding:0; font-size: 10px; font-family: Arial; height:12; background-color:#99FFCC;" value="<% response.write(vintriga4) %>"></div></div>
			<div id="divvPagaFat" style="position:absolute; top:42px; left:0px; width: 120px; height: 14px; background: #cccccc; color:#000000; font-size: 10px;">Descriz.Pagamento :
			<div style="position:absolute; top:14px; left:0px;"><input type="text" id="vPagaFat" name="vPagaFat" size="55" maxlength="150" style="padding:0; font-size: 10px; font-family: Arial; height:12; background-color:#99FFCC;" value="<% response.write(vPagaFat) %>"></div></div>
			<div id="divvpivafat" style="position:absolute; top:59px; left:270px; width: 130px; height: 16px; background: #cccccc; color:#000000; font-size: 10px;">P.Iva.
			<div style="position:absolute; top:0px; left:33px;"><input type="text" id="vpivafat" name="vpivafat" size="16" maxlength="16" style="padding:0; font-size: 10px; font-family: Arial; height:12; background-color:#99FFCC;" value="<% response.write(vpIvafat) %>"></div>
			</div>
	<div id="grid_newfatt" style="position:absolute; overflow: auto; top:80px; left:0px; width: 470px; height: 120px;">

		<table border="1" width="445" id="tabfat" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#000000; border-collapse:collapse; border-left-style:solid; border-left-width:0; border-right-width:0; border-top-width:0; border-bottom-style:solid; border-bottom-width:0; padding-left:1px; padding-right:1px" bordercolor="#313030">
  		<tr>
  		<td width="0px">&nbsp;</td>
  		<td bgcolor="#CCFF99" style="text-align:center;">Descrizione</td>
  		<td width="20px" bgcolor="#CCFF99" style="text-align:center;">Q.tà</td>
  		<td width="50px" bgcolor="#CCFF99" style="text-align:center;">Imponibile</td>
  		<td width="50px" bgcolor="#CCFF99" style="text-align:center;">Sconto</td>
  		<td width="15px" bgcolor="#CCFF99" style="text-align:center;">iva</td>
  		</tr>
		<%
		if rigfat=0 then
			if actfat<4 then
				sql = "SELECT Count(FatClie2.IDFat2) AS righ FROM FatClie2 WHERE (((FatClie2.IDFat)=" & IDFat &"));"
				rs.open sql,conn
				rigfat = rs("righ")
				rs.close
				sql = "SELECT FatClie2.Descrizione, FatClie2.Qta, FatClie2.Prezzo, FatClie2.Sconto, FatClie2.Iva, FatClie2.IDFat2 FROM FatClie2 WHERE (((FatClie2.IDFat)=" & IDFat &"));"
				rs.open sql,conn
				for ttt=1 to rigfat
					%>
  		<tr >
  		<td id="trf<% response.write(ttt) %>"><input type="hidden" id="vidfat<% response.write(ttt) %>" name="vidfat<% response.write(ttt) %>" value="<% response.write(rs("IDFat2")) %>"></td>
  		<td><input type="text" id="vfatdes<% response.write(ttt) %>" name="vfatdes<% response.write(ttt) %>" size="45" style="border-style:solid; border-width:0; padding:0; font-size: 10px; font-family: Arial; height:11; width:100%; background-color:#99FFCC;" onkeyup="insTRfat(<% response.write(ttt) %>,this.id);" value="<% response.write(trim(rs("Descrizione"))) %>"></td>
  		<td><input class="numeric" type="text" id="vfatqta<% response.write(ttt) %>" name="vfatqta<% response.write(ttt) %>" size="3" style="border-style:solid; border-width:0; padding:0; font-size: 10px; font-family: Arial; height:11; width:20px; background-color:#99FFCC;" onkeyup="insTRfat(<% response.write(ttt) %>,this.id);" value="<% response.write(rs("qta")) %>"></td>
  		<td><input class="numeric" type="text" id="vfatimp<% response.write(ttt) %>" name="vfatimp<% response.write(ttt) %>" size="10" style="border-style:solid; border-width:0; padding:0; font-size: 10px; font-family: Arial; height:11; width:50px; background-color:#99FFCC;" onkeyup="insTRfat(<% response.write(ttt) %>,this.id);" value="<% if isnull(rs("prezzo")) then response.write("0,00") else response.write(formatnumber(csng(rs("prezzo")),2)) end if %>"></td>
  		<td><input class="numeric" type="text" id="vfatsco<% response.write(ttt) %>" name="vfatsco<% response.write(ttt) %>" size="10" style="border-style:solid; border-width:0; padding:0; font-size: 10px; font-family: Arial; height:11; width:50px; background-color:#99FFCC;" onkeyup="insTRfat(<% response.write(ttt) %>,this.id);" value="<% response.write(rs("sconto")) %>"></td>
  		<td><input class="numeric" type="text" id="vfativa<% response.write(ttt) %>" name="vfativa<% response.write(ttt) %>" size="2" style="border-style:solid; border-width:0; padding:0; font-size: 10px; font-family: Arial; height:11; width:15px; background-color:#99FFCC;" onkeyup="insTRfat(<% response.write(ttt) %>,this.id);" value="<% response.write(rs("iva")) %>"></td>
  		</tr>
			  		<%
					rs.movenext
				next
				rs.close
			end if
			
		else
			for ttt=1 to rigfat
				%>
  		<tr >
  		<td id="trf<% response.write(ttt) %>"><input type="hidden" id="vidfat<% response.write(ttt) %>" name="vidfat<% response.write(ttt) %>" value="<% response.write(clng("0" & request.form("vidfat" & ttt))) %>"></td>
  		<td><input type="text" id="vfatdes<% response.write(ttt) %>" name="vfatdes<% response.write(ttt) %>" size="45" style="border-style:solid; border-width:0; padding:0; font-size: 10px; font-family: Arial; height:11; width:100%; background-color:#99FFCC;" onkeyup="insTRfat(<% response.write(ttt) %>,this.id);" value="<% response.write(trim(request.form("vfatdes" & ttt))) %>"></td>
  		<td><input class="numeric" type="text" id="vfatqta<% response.write(ttt) %>" name="vfatqta<% response.write(ttt) %>" size="3" style="border-style:solid; border-width:0; padding:0; font-size: 10px; font-family: Arial; height:11; width:20px; background-color:#99FFCC;" onkeyup="insTRfat(<% response.write(ttt) %>,this.id);" value="<% response.write(trim(request.form("vfatqta" & ttt))) %>"></td>
  		<td><input class="numeric" type="text" id="vfatimp<% response.write(ttt) %>" name="vfatimp<% response.write(ttt) %>" size="10" style="border-style:solid; border-width:0; padding:0; font-size: 10px; font-family: Arial; height:11; width:50px; background-color:#99FFCC;" onkeyup="insTRfat(<% response.write(ttt) %>,this.id);" value="<% response.write(trim(request.form("vfatimp" & ttt))) %>"></td>
  		<td><input class="numeric" type="text" id="vfatsco<% response.write(ttt) %>" name="vfatsco<% response.write(ttt) %>" size="10" style="border-style:solid; border-width:0; padding:0; font-size: 10px; font-family: Arial; height:11; width:50px; background-color:#99FFCC;" onkeyup="insTRfat(<% response.write(ttt) %>,this.id);" value="<% response.write(trim(request.form("vfatsco" & ttt))) %>"></td>
  		<td><input class="numeric" type="text" id="vfativa<% response.write(ttt) %>" name="vfativa<% response.write(ttt) %>" size="2" style="border-style:solid; border-width:0; padding:0; font-size: 10px; font-family: Arial; height:11; width:15px; background-color:#99FFCC;" onkeyup="insTRfat(<% response.write(ttt) %>,this.id);" value="<% response.write(trim(request.form("vfativa" & ttt))) %>"></td>
  		</tr>
			  	<%	
			next

		end if
		formrigfat=cint("0" & request.form("rigfat"))
		if formrigfat=0 then
			formrigfat=rigfat+1
		else
			formrigfat=formrigfat+1
			%>
			<script language=javascript>
			var mesfat=$('#<% response.write(request.form("fatido")) %>').val();
			$('#<% response.write(request.form("fatido")) %>').focus();
			$('#<% response.write(request.form("fatido")) %>').val(mesfat);
			</script>
			<%
		end if
		for ttt=rigfat+1 to formrigfat
			%>
  		<tr >
  		<td id="trf<% response.write(ttt) %>"><input type="hidden" id="vidfat<% response.write(ttt) %>" name="vidfat<% response.write(ttt) %>" value="0"></td>
  		<td><input type="text" id="vfatdes<% response.write(ttt) %>" name="vfatdes<% response.write(ttt) %>" size="45" style="border-style:solid; border-width:0; padding:0; font-size: 10px; font-family: Arial; height:11; width:100%; background-color:#99FFCC;" onkeyup="insTRfat(<% response.write(ttt) %>,this.id);" value=""></td>
  		<td><input class="numeric" type="text" id="vfatqta<% response.write(ttt) %>" name="vfatqta<% response.write(ttt) %>" size="3" style="border-style:solid; border-width:0; padding:0; font-size: 10px; font-family: Arial; height:11; width:20px; background-color:#99FFCC;" onkeyup="insTRfat(<% response.write(ttt) %>,this.id);" value="0"></td>
  		<td><input class="numeric" type="text" id="vfatimp<% response.write(ttt) %>" name="vfatimp<% response.write(ttt) %>" size="10" style="border-style:solid; border-width:0; padding:0; font-size: 10px; font-family: Arial; height:11; width:50px; background-color:#99FFCC;" onkeyup="insTRfat(<% response.write(ttt) %>,this.id);" value="0"></td>
  		<td><input class="numeric" type="text" id="vfatsco<% response.write(ttt) %>" name="vfatsco<% response.write(ttt) %>" size="10" style="border-style:solid; border-width:0; padding:0; font-size: 10px; font-family: Arial; height:11; width:50px; background-color:#99FFCC;" onkeyup="insTRfat(<% response.write(ttt) %>,this.id);" value="0"></td>
  		<td><input class="numeric" type="text" id="vfativa<% response.write(ttt) %>" name="vfativa<% response.write(ttt) %>" size="2" style="border-style:solid; border-width:0; padding:0; font-size: 10px; font-family: Arial; height:11; width:15px; background-color:#99FFCC;" onkeyup="insTRfat(<% response.write(ttt) %>,this.id);" value="0"></td>
  		</tr>
	  		<%
		next
  		%>
  		<script language=javascript>rigmaxfat=<% response.write(int("0" & rigfat)) %>; //insTRfat(<% response.write(rigfat) %>);</script>
		<input type="hidden" id="rigfat" name="rigfat" value="<% response.write(rigfat) %>">
		<input type="hidden" id="fatope" name="fatope" value="ok">
		<input type="hidden" id="fatido" name="fatido" value="">
		</table>
		

	</div>
	</div>	
	<div class="tasto_base" style="top:60px; left:403px; width: 60px; height: 16px;"><a href="#" onclick="$('#formfat').submit();">Salva</a></div>

	

	</form>
	
</font>
</body>
</html>