<script language=javascript>
idmemFT = "";	

	function overtrFT(oj) {
	if (idmemFT !== "") {
		$("#exp" + idmemFT ).css("display","none");
		$("#exp2" + idmemFT ).css("display","none");
	};
	$("#exp" + oj ).css("display","block");
	$("#exp2" + oj ).css("display","block");
	idmemFT =oj;
	
};
</script>
	<%
	actfat=cint("0" & request.querystring("actfat"))
	IDfat=clng("0" & request.querystring("IDfat"))
	IDOrd=clng("0" & request.querystring("IDOrd"))
	actddtfat=clng("0" & request.querystring("actddtfat"))
	if actddtfat=1 then
		if request.form("vInsLis")="ON" then
			vInsLis=true
		end if
		if request.form("vInsRic")="ON" then
			vInsRic=true
		end if
		vDDTSelTOT=request.form("vDDTSelTOT")
		for tt=1 to vDDTSelTOT
			vDDTSel=request.form("vDDTSel" & tt)
			if vDDTSel>0 then
				sql="SELECT DDTClie1.Numero, DDTClie1.Data FROM DDTClie1 WHERE (((DDTClie1.IDDDT)=" & vDDTSel & "));"
				rs.open sql,conn
				vNumDDT=rs("Numero")
				vDatDDT=rs("Data")
				rs.close
				if session("TypeDB")=0 then
					sql = "INSERT INTO FatClie2 ( IDFat, Descrizione ) VALUES(" & IDfat & ",'****Riferimento DDT n." & vNumDDT & " del " & vDatDDT & " ' );"
				else
					sql = "INSERT INTO FatClie2 ( IDFat, Descrizione, IDAz ) VALUES(" & IDfat & ",'****Riferimento DDT n." & vNumDDT & " del " & vDatDDT & " '," & IDAz & ");"
				end if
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
					if session("TypeDB")=0 then
						sql = "INSERT INTO FatClie2 ( IDFat, Descrizione, Qta, Prezzo,Sconto , Iva ) VALUES(" & IDFat & ",'" & trim(replace(vdescrizione, "'", "''")) & " '," & vQta & "," & replace(vPrezzo,",",".") & ", 0, 20 );"
					else
						sql = "INSERT INTO FatClie2 ( IDFat, Descrizione, Qta, Prezzo,Sconto , Iva , IDAz) VALUES(" & IDFat & ",'" & trim(replace(vdescrizione, "'", "''")) & " '," & vQta & "," & replace(vPrezzo,",",".") & ", 0, 20," & IDAz & " );"
					end if
					rs2.open sql,conn
					rs.movenext
				loop
				rs.close
				sql="UPDATE DDTClie1 SET DDTClie1.IDFat = " & IDFat & " WHERE (((DDTClie1.IDDDT)=" & vDDTSel & "));"
				rs.open sql,conn
			end if			
		next
	
	end if
	if actfat=2 then
		sql = "DELETE FROM FatClie1 WHERE (((FatClie1.IDFat)=" & IDfat & "));"
		rs.open sql,conn
		sql = "DELETE FROM FatClie2 WHERE (((FatClie2.IDFat)=" & IDfat & "));"
		rs.open sql,conn
		%>
		<script language=javascript>location='InconsolevendiFRopera.asp?FRtipo=3&IDc=<% response.write(IDc)%>&IDOrd=<% response.write(IDOrd)%>';</script>
		<%
		
	end if
	if actfat=0 then
		if IDOrd=0 then
			if IDp>0 then
				sql = "SELECT Max(FatClie1.Numero) AS Maxnum FROM FatClie1 INNER JOIN Anagrafico ON FatClie1.IDCliente = Anagrafico.IDClienti WHERE (((Anagrafico.Riv)=0) AND ((Anagrafico.IDPoint)=" & IDp & ") and (FatClie1.IDAz = " & IDAz & "));"
			else	
				sql = "SELECT Max(FatClie1.Numero) AS Maxnum FROM FatClie1 INNER JOIN Anagrafico ON FatClie1.IDCliente = Anagrafico.IDClienti WHERE (((Anagrafico.Riv)=0) and (FatClie1.IDAz = " & IDAz & "));"
			end if
		else
			sql = "SELECT Max(FatClie1.Numero) AS Maxnum FROM FatClie1 INNER JOIN Anagrafico ON FatClie1.IDCliente = Anagrafico.IDClienti WHERE (((Anagrafico.Riv)=0) AND (FatClie1.IDOrd = "& IDOrd &") and (FatClie1.IDAz = " & IDAz & "));"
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

		if IDOrd=0 then
		%>
			<div class="tasto_base" style="top:23px; left:395px; width: 90px; height: 18px; padding:0px 0px 0px;"><a href="InconsolevendiFRopera.asp?actfat=5&FRtipo=3&IDc=<% response.write(IDc) %>&IDfat=0">New Fattura</a></div>
		<%else%>
			<div class="tasto_base" style="top:23px; left:395px; width: 90px; height: 18px; padding:0px 0px 0px;"><a href="InconsolevendiFRopera.asp?FRtipo=2&actordi=20&IDc=<% response.write(IDc) %>&IDord=<% response.write(IDord) %>">New Fattura</a></div>
		<%end if%>

		<div style="position:absolute; top:0px; left:0px; width: 475px; height: 20px; background: #cccccc; border : 1px solid #000000; padding: 0px 5px 0px; color:#008000; font-size: 12px;"><% if IDOrd=0 then response.write("Fatture emesse al nominativo") else response.write("Fatture emesse riferite all'ordine n°" & IDOrd) end if %></div>
		<div style="position:absolute; border : 1px solid #000000; top:23px; left:0px; width: 375px; height: 18px;color:#000000; padding: 0px 5px 0px;">Ultimo Numero Fatture : <% response.write(visfatt) %></div>
		<%
		if mid(accesstxt,2,1)="0" then 
			%>
			<div style="position:absolute; top:25px; left:395px width: 90px; height: 25px;"><div style="position:absolute; filter: alpha(opacity=60); -moz-opacity: 1.0; opacity: 1.0; background-color: #EEEEEE; top:6px; left:1px; width: 69px; height: 13px;"></div></div>
			<%
		end if
	end if
	if actfat=1 then
		%>
		<div style="position:absolute; top:0px; left:0px; width: 475px; height: 20px; background: #cccccc; border : 1px solid #000000; padding: 0px 5px 0px; color:#008000; font-size: 12px;">Modifica fattura</div>
		<%
	end if
	if actfat=3 or actfat=4 or actfat=5 then
		%>
		<div style="position:absolute; top:0px; left:0px; width: 475px; height: 20px; background: #cccccc; border : 1px solid #000000; padding: 0px 5px 0px; color:#008000; font-size: 12px;">Nuova Fattura <%
		if actfat=3 then response.write("con Clonazione Intestazione e righe") end if
		if actfat=4 then response.write("con Clonazione solo delle righe") end if
		%></div>
		<%
	end if		
	xtopgridfat=50
	xheightgridfat=350	
	if actfat>0 then
		xtopgridfat=280
		xheightgridfat=175
		%>
		<div id="editfatt" style="position:absolute; overflow: auto; top:26px; left:0px; width: 490px; height: 235px;">
		<iframe name="I1" src="InconsolevendiFRoperaFR3FR1.asp?actfat=<% response.write(actfat)%>&FRtipo=3&IDc=<% response.write(IDc)%>&IDOrd=<% response.write(IDOrd)%>&IDfat=<% response.write(IDfat)%>" marginwidth="1" marginheight="1" border="0" frameborder="0" width="100%" height="230" scrolling="no"></iframe>
		</div>
		<div style="position:absolute; top:260px; left:0px; width: 475px; height: 20px; border-left : solid 1px #000000; border-top : solid 1px #000000; border-right : solid 1px #000000; color:#000000">
		<div style="position:absolute; top:2px; left:10px;">Riepilogo fatture</div>
		<div style="position:absolute; top:0px; left:140px;"><a href="#" onclick="$('#righeDDTsuFat').css('display','none'); $('#grid_tabfatt').css('display','block'); $('#opaaggDDT').css('display','block'); $('#opariffatt').css('display','none'); "><img border="0" src="images/tastoverdenext.jpg" width="14" height="14"></a></div>
		<div id="opaaggDDT" style="display:block; position:absolute; filter: alpha(opacity=50); -moz-opacity: 1.0; opacity: 1.0; background-color: #EEEEEE;  top:0px; left:140px; width: 14px; height: 14px;"></div>
		<div style="position:absolute; top:2px; right:10px;">Riferim. a DDT su fat.</div>
		<div style="position:absolute; top:0px; right:140px;"><a href="#" onclick="$('#grid_tabfatt').css('display','none'); $('#righeDDTsuFat').css('display','block'); $('#opariffatt').css('display','block'); $('#opaaggDDT').css('display','none'); "><img border="0" src="images/tastoverdeprev.jpg" width="14" height="14"></a></div>
		<div id="opariffatt" style="display:none; position:absolute; filter: alpha(opacity=50); -moz-opacity: 1.0; opacity: 1.0; background-color: #EEEEEE;  top:0px; right:140px; width: 14px; height: 14px;"></div>
		
		</div>
		
		<%
	end if
		%>


	<div id="grid_tabfatt" style="position:absolute; overflow: auto; top:<% response.write(xtopgridfat)%>px; left:0px; width: 490px; height: <% response.write(xheightgridfat)%>px;">
	<% if IDc>0 then %>   
	<table border="1" width="470px" id="table1" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#FFFFFF; border-collapse:collapse; border-left-style:solid; border-left-width:0; border-right-width:0; border-top-width:0; border-bottom-style:solid; border-bottom-width:0; padding-left:1px; padding-right:1px" bordercolor="#666666">
 	<%
 	if IDOrd=0 then
	    sql = "SELECT FatClie1.IDFat, FatClie1.Intestazione, FatClie1.Intriga2, FatClie1.Intriga3, FatClie1.Intriga4, FatClie1.Documento, FatClie1.PIva, FatClie1.Pagamento, FatClie1.Numero, FatClie1.Data, SUM((FatClie2.Qta * FatClie2.Prezzo) * (100 + FatClie2.Iva) / 100) AS ImpFat, Max(FatClie2.Iva) AS IvaApp FROM FatClie1 INNER JOIN FatClie2 ON FatClie1.IDFat = FatClie2.IDFat WHERE (((FatClie1.IDCliente)=" & IDc & ")) GROUP BY FatClie1.IDFat, FatClie1.Intestazione, FatClie1.Intriga2, FatClie1.Intriga3, FatClie1.Intriga4, FatClie1.Documento, FatClie1.PIva, FatClie1.Pagamento, FatClie1.Numero, FatClie1.Data;"
	else
	    sql = "SELECT FatClie1.IDFat, FatClie1.Intestazione, FatClie1.Intriga2, FatClie1.Intriga3, FatClie1.Intriga4, FatClie1.Documento, FatClie1.PIva, FatClie1.Pagamento, FatClie1.Numero, FatClie1.Data, SUM((FatClie2.Qta * FatClie2.Prezzo) * (100 + FatClie2.Iva) / 100) AS ImpFat, Max(FatClie2.Iva) AS IvaApp FROM FatClie1 INNER JOIN FatClie2 ON FatClie1.IDFat = FatClie2.IDFat WHERE (((FatClie1.IDCliente)=" & IDc & ") AND (FatClie1.IDOrd = "& IDOrd &")) GROUP BY FatClie1.IDFat, FatClie1.Intestazione, FatClie1.Intriga2, FatClie1.Intriga3, FatClie1.Intriga4, FatClie1.Documento, FatClie1.PIva, FatClie1.Pagamento, FatClie1.Numero, FatClie1.Data;"
 	end if
 	rs.open sql,conn
  	rigg=0
  	do while not rs.EOF
  	  	if session("tipovistafat")=0 then
  	  		visfatt=rs("Numero")
  	  	else
  	  		visfatt=cint(right(rs("Numero"),4))
  	  	end if
  	    vbgg=""
  	  	if isnull(rs("ImpFat")) then
	  	  	xxxinpfat=0
		else
	  	  	xxxinpfat=rs("ImpFat")
		end if	  	  	

  		%>
  		<tr class="rig_mini" <%
				if retordiidordi=clng("0" & rs("IDFat")) then
					response.write("id=""gridpass2"" ")
				else
					response.write("id=""ft" & rigg & """")
				end if
  				%> onclick=" overtrFT(this.id);//overtr(this.id,3);" >
  		<a href="#">
    	<td width="45px" valign="top" style="border-left-style: solid; border-left-width: 1px; border-right-width: 1px; border-top-style: solid; border-top-width: 1px; border-bottom-width: 1px;text-align:left;"><% response.write(visfatt) %></td>
    	<td width="45px" valign="top" style="border-left-style: solid; border-left-width: 1px; border-right-width: 1px; border-top-style: solid; border-top-width: 1px; border-bottom-width: 1px;text-align:left;"><% response.write(rs("Data")) %></td>
    	<td width="320px"valign="top" style="border-left-style: solid; border-left-width: 1px; border-right-width: 1px; border-top-style: solid; border-top-width: 1px; border-bottom-width: 1px;text-align:left;"><% response.write(rs("Documento")) %> : <% response.write(rs("Intestazione")) %></td>
        <td width="60px" valign="top" style="border-left-style: solid; border-left-width: 1px; border-right-width: 1px; border-top-style: solid; border-top-width: 1px; border-bottom-width: 1px;text-align:right;"><% response.write(FormatNumber(xxxinpfat,2)) %></td>
		</a>   	
  		</tr>
  		<tr>
  		<td width="469" colspan=4>
  		<table <% response.write("id=""exp2ft" & rigg & """")%> style="display:none; height:74px;">
  		<tr>
  		<td colspan=2 valign="top">
  		<% 
		if actfat=0 then 
			%>
  			<div style="position:relative; top:2px; left:2px; width: 90px; height: 14px; background-color: #cccccc; color:#000000;"><a href="InconsolevendiFRopera.asp?actfat=1&FRtipo=3&IDc=<% response.write(IDc) %>&IDOrd=<% response.write(IDOrd)%>&IDfat=<% response.write(rs("IDFat"))%>"><img border="0" src="images/ICedit.gif" width="14" height="14"></a><div style="position:absolute; top:1px; left:18px; width: 70px; height: 14px;">Modifica</div></div>
  			<div style="position:relative; top:2px; left:2px; width: 90px; height: 14px; background-color: #cccccc; color:#000000;"><a href="#" onclick="iffatdel=<% response.write(rs("IDFat"))%>; $('#tastodisadel').css('display','block'); $('#tastoconfdel').css('display','block'); $('#tastoconfdel').animate({ width:'250'}, 1000);"><img border="0" src="images/ICdel.gif" width="14" height="14"></a><div style="position:absolute; top:1px; left:18px; width: 70px; height: 14px;">Elimina</div></div>
  			<% end if
  			if IDOrd=0 then %>
  			<div style="position:relative; top:2px; left:2px; width: 90px; height: 14px; background-color: #cccccc; color:#000000;"><a href="InconsolevendiFRopera.asp?actfat=3&FRtipo=3&IDc=<% response.write(IDc) %>&IDfat=<% response.write(rs("IDFat"))%>"><img border="0" src="images/ICclotot.gif" width="14" height="14"></a><div style="position:absolute; top:1px; left:18px; width: 70px; height: 14px;">Clona totale</div></div>
  			<div style="position:relative; top:2px; left:2px; width: 90px; height: 14px; background-color: #cccccc; color:#000000;"><a href="InconsolevendiFRopera.asp?actfat=4&FRtipo=3&IDc=<% response.write(IDc) %>&IDfat=<% response.write(rs("IDFat"))%>"><img border="0" src="images/ICclopar.gif" width="14" height="14"></a><div style="position:absolute; top:1px; left:18px; width: 70px; height: 14px;">Clona Intestaz.</div></div>
  			<%
   		end if %>
  		<div style="position:relative; top:2px; left:2px; width: 90px; height: 14px; background-color: #cccccc; color:#000000;"><a target="" href="PrintFattura.asp?cod=<% response.write(rs("IDFat")) %>&IDc=<% response.write(IDc) %>" ><img border="0" src="images/ICprint.gif" width="14" height="14"></a><div style="position:absolute; top:1px; left:18px; width: 70px; height: 14px;">Stampa</div></div>
		</td>
  		<td bgcolor="#336600" style="width: 370px; border-left-style: solid; border-left-width: 1px; border-right-style: solid; border-right-width: 1px; border-top-width: 1px; border-bottom-width: 1px"><% response.write(rs("Intriga2") & "<br>" & rs("Intriga3") & "<br>" & rs("Intriga4") & "<br>P.Iva : " & rs("Piva")) & "<br>Pagam.: " & rs("Pagamento") %></td>
  		<td>&nbsp;</td>
  		</tr>
  		</table>
  		</td>
  		</tr>
  		
  		<tr <% response.write("id=""expft" & rigg & """")%> style="display:none;"><td width="469" colspan=4>  		
		<table border="1" width="469" id="table1" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#000000; border-collapse:collapse; border-left-style:solid; border-left-width:1px; border-right-width:1px; border-top-width:1px; border-bottom-style:solid; border-bottom-width:1px; padding-left:1px; padding-right:1px" bordercolor="#313030">
  		<tr>
  		<td style="text-align:center;background: #CCFF99;">Descrizione</td>
  		<td width="10px" style="text-align:center;background: #CCFF99;">Q.tà</td>
  		<td width="50px" style="text-align:center;background: #CCFF99;">Imponibile</td>
  		<td width="50px" style="text-align:center;background: #CCFF99;">Sconto</td>
  		<td width="10px" style="text-align:center;background: #CCFF99;">iva</td>
  		</tr>
  		<%
  		sql = "SELECT FatClie2.Descrizione, FatClie2.Qta, FatClie2.Prezzo, FatClie2.Sconto, FatClie2.Iva FROM FatClie2 WHERE (((FatClie2.IDFat)=" & rs("IDFat") & ")) ORDER BY FatClie2.IDFat2;"
      	VTot=0
        rs2.open sql,conn
  		do while not rs2.EOF
  			if isnull(rs2("Prezzo")) then
  				xxxprezzo=0
  			else
  				xxxprezzo=csng(rs2("Prezzo"))
  			end if
  			VTot=VTot + xxxprezzo*cint(rs2("qta"))
  	  		%>
  			<tr>
  			<td style="text-align:left;background: #CCFF99;"><% response.write(rs2("Descrizione")) %></td>
  			<td width="10px" style="text-align:center;background: #CCFF99;"><% response.write(rs2("qta")) %></td>
  			<td width="50px" style="text-align:right;background: #CCFF99;"><% response.write(Formatnumber(xxxprezzo,2)) %></td>
  			<td width="50px" style="text-align:right;background: #CCFF99;"><% response.write(Formatnumber(csng("0" & rs2("sconto")),2)) %></td>
  			<td width="10px" style="text-align:center;background: #CCFF99;"><% response.write(rs2("iva")) %></td>
  			</tr>
  			<%
            rs2.movenext
    	loop
    	rs2.close
        %>
		<tr>
		<td bgcolor="#CCFF99" style="text-align:right;">Totali</td>
		<td width="10px" bgcolor="#CCFF99">&nbsp;</td>
		<td width="50px" bgcolor="#CCFF99" style="text-align:right;"><% response.write(Formatnumber(VTot,2)) %></td>
		<td width="50px" bgcolor="#CCFF99">&nbsp;</td>
		<td width="10px" bgcolor="#CCFF99">&nbsp;</td>
		</tr>
		<tr>
		<td colspan=5>&nbsp;</td>

		</tr>

  		</table>
  		</td>
  		</tr>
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
<div id="righeDDTsuFat" style="display:none; position:absolute; top:<% response.write(xtopgridfat)%>px; left:0px; width: 325px; height: <% response.write(xheightgridfat)%>px;">
<div style="position:absolute; top:0px; left:0px; width: 310px; height: 15px; border: solid 1px #000000;color:#000000;background: #cccccc;">Inserisci righe di riferimeto a DDT in fattura</div>
<form name="modulo" id="formvendifr3" method="POST" action="InconsolevendiFRopera.asp?actddtfat=1&actfat=1&FRtipo=3&IDc=<% response.write(IDc) %>&IDfat=<% response.write(IDFat) %>">
	<div id="righeDDTsuFattab" style="position:absolute; overflow: auto; top:16px; left:0px; width: 325px; height:80px;border: solid 1px #ffffff;">
		<table border="1" width="310px" id="table1" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#000000; border-collapse:collapse; border-left-style:solid; border-left-width:0; border-right-width:0; border-top-width:0; border-bottom-style:solid; border-bottom-width:0; padding-left:1px; padding-right:1px" bordercolor="#666666">
			<%
			sql="SELECT DDTClie1.IDDDT, DDTClie1.Numero, DDTClie1.Data FROM DDTClie1 WHERE (((DDTClie1.IDFat) Is Null)) OR (((DDTClie1.IDFat)=0) and ((DDTClie1.IDAz)="& IDAz &"));"
			rs.open sql,conn
			tt=0
			do while not rs.EOF
				tt=tt+1
				%>
			<tr class="rig_mini">
				<td height="10" width="2%"><input type="checkbox" name="vDDTSel<% response.write(tt) %>" value="<% response.write(rs("IDDDT")) %>" ></td>
				<td height="10" width="97%">DDT n° <% response.write(rs("Numero")) %> del <% response.write(rs("Data")) %></td>
			</tr>
			<%
			rs.movenext
			loop
			rs.close
			if tt=0 then
				%>
			<tr>
				<td width="100%">Non ci sono DDT liberi</td>
			</tr>
				<%
			end if
			%>
		</table>
	</div>
	<div style="position:absolute; top:100px; left:0px; width: 320px; height:30px;color:#000000">
		<div style="position:absolute; top:0px; left:0px; width: 250px; height:12px;"><input type="checkbox" name="vInslis" value="ON" onclick="if (modulo.vInslis.checked==true) {modulo.vInsric.checked=false;} else {modulo.vInsric.checked=true;};" style="font-weight: 700">Inserisci dettagli prezzi da listini</div>
		<div style="position:absolute; top:11px; left:0px; width: 250px; height:12px;"><input type="checkbox" name="vInsric" value="ON" onclick="if (modulo.vInsric.checked==true) {modulo.vInslis.checked=false;} else {modulo.vInslis.checked=true;};" style="font-weight: 700">Inserisci dettaglio prezzi da ricarico</div>
		<input TYPE="hidden" NAME="vDDTSelTOT" VALUE="<% response.write(tt) %>">
	</div>
	<div class="tasto_base" style="top:100px; left:250px; width: 60px; height: 18px; padding:0px 0px 0px;"><a href="#" onclick="$('#formvendifr3').submit();">Conferma</a></div>
	<div id="opaconfddtinfat" style="display:none; position:absolute; filter: alpha(opacity=50); -moz-opacity: 1.0; opacity: 1.0; background-color: #EEEEEE; top:100px; left:250px; width: 60px; height:25px;"></div>
	<%
	if tt=0 then
	%>
	<script language=JavaScript>$("#opaconfddtinfat").css("display","block");</script>
	<%
	end if
	%>
</form>

</div>



<div id="tastodisadel" style="display:none; position:absolute; filter: alpha(opacity=50); -moz-opacity: 0.5; opacity: 0.5; background-color: #EEEEEE; top:0px; left:5px; width: 490px; height: 470px"></div>
<div id="tastoconfdel" style="display:none; position:absolute;background: #ffffff; border : 1px solid #000000; top:110px; right:0px; width: 0px; height: 50px; ">
<div style="position:absolute; top:10px; left:10px; color:#000000">Confermi cancellazione fattura ?</div><font size="2"><div style="position:absolute; top:25px; left:50px; width: 20px; height: 12px; background: #336600; color=#FFFFFF;text-align:center;">
<a href="#" style="text-decoration : none; color=#FFFFFF;" onclick="fatturadel(<% response.write(IDc) %>,<% response.write(IDOrd)%>);">SI</a></div><div style="position:absolute; top:25px; left:100px; width: 20px; height: 12px ;background: #800000;text-align:center;">
<a href="#" style="text-decoration : none; color=#FFFFFF;" onclick="$('#tastoconfdel').animate({ width:'0'}, 1000, function() {$('#tastodisadel').css('display','none'); $('#tastoconfdel').css('display','none');});">NO</a></div></font>
</div>
