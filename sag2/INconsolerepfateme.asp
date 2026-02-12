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

IDFat=clng("0" & request.querystring("IDFat"))
Set rs2 = Server.CreateObject("ADODB.Recordset")

sql="SELECT ivabase FROM Proggressivi WHERE (IDAz = " & IDAz & ")"
rs.open sql,conn
if not rs.EOF then
	ivabase=cint("0" & rs("ivabase"))
end if
rs.close

vdatainiyy=request.form("vdatainiyy")
if vdatainiyy="" then
	xvdatainiyy=year(date())
	xvdatainimm=1
	xvdatainidd=1
	xvdatafineyy=year(date())
	xvdatafinemm=month(date())
	xvdatafinedd=day(date())

else
	xvdatainiyy=vdatainiyy
	xvdatainimm=request.form("vdatainimm")
	xvdatainidd=request.form("vdatainidd")
	xvdatafineyy=request.form("vdatafineyy")
	xvdatafinemm=request.form("vdatafinemm")
	xvdatafinedd=request.form("vdatafinedd")
	colelemento="background-color: #99ff33;"
end if
vdataini=xvdatainidd & "/" & xvdatainimm & "/" & xvdatainiyy
xvdataini=vdataini

vdatafine=xvdatafinedd & "/" & xvdatafinemm & "/" & xvdatafineyy
xvdatafine=vdatafine

xriv=0
filtxt=""


   sql = "SELECT FatClie1.IDFat, FatClie1.IDCliente, FatClie1.Intestazione, FatClie1.Intriga2, FatClie1.Intriga3, FatClie1.Intriga4, FatClie1.Documento, FatClie1.PIva, FatClie1.Pagamento, FatClie1.Numero, FatClie1.Data, SUM((FatClie2.Qta * FatClie2.Prezzo) * (100 + FatClie2.Iva) / 100) AS ImpFat, Max(FatClie2.Iva) AS IvaApp FROM FatClie1 INNER JOIN FatClie2 ON FatClie1.IDFat = FatClie2.IDFat WHERE (FatClie1.IDAz = " & IDAz & ")  GROUP BY FatClie1.IDFat,FatClie1.IDCliente, FatClie1.Intestazione, FatClie1.Intriga2, FatClie1.Intriga3, FatClie1.Intriga4, FatClie1.Documento, FatClie1.PIva, FatClie1.Pagamento, FatClie1.Numero, FatClie1.Data HAVING ((FatClie1.Data) Between '" & DateForSQL(vdataini) & "' And '" & DateForSQL(vdatafine) & "');"

'response.write(sql)
%>
<div style="position:absolute; left:160px; width:805px">
<img src="images/tit-base.gif" alt="carrello" width="792" height="60" border="0">
<div style="position:absolute; left:20px; width:150px; top:20px;text-align:center;color:#ffffff;font-family: Arial;font-size: 15px;">FATTURE EMESSE</div>
</div>

<div style="position:absolute; top:220px;left:0px; width:151px; height: 280px; border: 1px solid #666666;background-color: #cccccc;">
<div style="position:absolute; top:0px; left:0px; width: 150px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">Filtri ricerca</div>

<br>
<form method="POST" id="formFRRep" action="index.asp?page=console&consoleact=12" style="font-family: Arial; font-size: 10px">
			<div style="position:absolute; top:25px; left:5px;">Dal (in formato dd/mm/yyyy)<br>
				<input type="text" id="vdatainidd" name="vdatainidd" size="1" style="padding:0; font-size: 10px; font-family: Arial; height:14px; font-size: 10px;<% response.write(colelemento) %>" onchange="if ($('#vdatainidd').val()<1 ){$('#vdatainidd').val(1)}; if( $('#vdatainidd').val()>maxdd) {$('#vdatainidd').val(maxdd)}" value="<% response.write(xvdatainidd) %>">
				<select name="vdatainimm" style="padding:0; font-size: 10px; font-family: Arial; <% response.write(colelemento) %>" onchange="if ((this.value==11) || (this.value==4) || (this.value==6) || (this.value==9)) {maxdd=30;} else { maxdd=31;}; if (this.value==2) {if (annobise($('#vdatainiyy').val())==true){maxdd=29;} else {maxdd=28}}; if($('#vdatainidd').val()>maxdd){$('#vdatainidd').val(maxdd)};">
	       		<option <% if xvdatainimm=1 then response.write("selected") end if %> value="1">Gennaio</option>
	       		<option <% if xvdatainimm=2 then response.write("selected") end if %> value="2">Febbraio</option>
	       		<option <% if xvdatainimm=3 then response.write("selected") end if %> value="3">Marzo</option>
	       		<option <% if xvdatainimm=4 then response.write("selected") end if %> value="4">Aprile</option>
	       		<option <% if xvdatainimm=5 then response.write("selected") end if %> value="5">Maggio</option>
	       		<option <% if xvdatainimm=6 then response.write("selected") end if %> value="6">Giugno</option>
	       		<option <% if xvdatainimm=7 then response.write("selected") end if %> value="7">Luglio</option>
	       		<option <% if xvdatainimm=8 then response.write("selected") end if %> value="8">Agosto</option>
	       		<option <% if xvdatainimm=9 then response.write("selected") end if %> value="9">Settembre</option>
	       		<option <% if xvdatainimm=10 then response.write("selected") end if %> value="10">Ottobre</option>
	       		<option <% if xvdatainimm=11 then response.write("selected") end if %> value="11">Novembre</option>
	       		<option <% if xvdatainimm=12 then response.write("selected") end if %> value="11">Dicembre</option>
       		</select>
				<input type="text" id="vdatainiyy" name="vdatainiyy" size="1" onchange="if ($('#vdatainiyy').val()<1980 ){$('#vdatainiyy').val(1980)}; if( $('#vdatainiyy').val()><% response.write(xvdatainiyy) %>) {$('#vdatainiyy').val(<% response.write(xvdatainiyy) %>)}" style="padding:0; font-size: 10px; font-family: Arial; height:14; font-size: 10px; <% response.write(colelemento) %>" value="<% response.write(xvdatainiyy) %>">
			</div>
			<div style="position:absolute; top:55px; left:5px;">Al (in formato dd/mm/yyyy)<br>
				<input type="text" id="vdatafinedd" name="vdatafinedd" size="1" style="padding:0; font-size: 10px; font-family: Arial; height:14px; font-size: 10px;<% response.write(colelemento) %>" onchange="if ($('#vdatafinedd').val()<1 ){$('#vdatafinedd').val(1)}; if( $('#vdatafinedd').val()>maxdd) {$('#vdatafinedd').val(maxdd)}" value="<% response.write(xvdatafinedd) %>">
				<select name="vdatafinemm" style="padding:0; font-size: 10px; font-family: Arial; <% response.write(colelemento) %>" onchange="if ((this.value==11) || (this.value==4) || (this.value==6) || (this.value==9)) {maxdd=30;} else { maxdd=31;}; if (this.value==2) {if (annobise($('#vdatafineyy').val())==true){maxdd=29;} else {maxdd=28}}; if($('#vdatafinedd').val()>maxdd){$('#vdatafinedd').val(maxdd)};">
	       		<option <% if xvdatafinemm=1 then response.write("selected") end if %> value="1">Gennaio</option>
	       		<option <% if xvdatafinemm=2 then response.write("selected") end if %> value="2">Febbraio</option>
	       		<option <% if xvdatafinemm=3 then response.write("selected") end if %> value="3">Marzo</option>
	       		<option <% if xvdatafinemm=4 then response.write("selected") end if %> value="4">Aprile</option>
	       		<option <% if xvdatafinemm=5 then response.write("selected") end if %> value="5">Maggio</option>
	       		<option <% if xvdatafinemm=6 then response.write("selected") end if %> value="6">Giugno</option>
	       		<option <% if xvdatafinemm=7 then response.write("selected") end if %> value="7">Luglio</option>
	       		<option <% if xvdatafinemm=8 then response.write("selected") end if %> value="8">Agosto</option>
	       		<option <% if xvdatafinemm=9 then response.write("selected") end if %> value="9">Settembre</option>
	       		<option <% if xvdatafinemm=10 then response.write("selected") end if %> value="10">Ottobre</option>
	       		<option <% if xvdatafinemm=11 then response.write("selected") end if %> value="11">Novembre</option>
	       		<option <% if xvdatafinemm=12 then response.write("selected") end if %> value="11">Dicembre</option>
       		</select>
				<input type="text" id="vdatafineyy" name="vdatafineyy" size="1" onchange="if ($('#vdatafineyy').val()<1980 ){$('#vdatafineyy').val(1980)}; if( $('#vdatafineyy').val()><% response.write(xvdatafineyy) %>) {$('#vdatafineyy').val(<% response.write(xvdatafineyy) %>)}" style="padding:0; font-size: 10px; font-family: Arial; height:14; font-size: 10px; <% response.write(colelemento) %>" value="<% response.write(xvdatafineyy) %>">
			</div>
			
	<input type="hidden" id="confform" name="confform" value="mod">

	<div class="tasto_base" style="top:250px; left:90px; width:60px;"><a href="#" onclick="formFRRep.submit();">filtra</a></div>
	</form>
</div>

<div style="position:absolute; top:60px;left:160px; width:805px;">
<div style="position:absolute; top:0px; left:0px; width: 805px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">Fatture emesse a clienti</div>
<div id="grid_tabdaav" style="position:absolute; overflow: auto; top:20px; left:0px; width: 805px; height: 450px;border: 1px solid #666666;">
	<table border="1" width="785" id="tabdaav" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#000000; border-left-style:solid; border-bottom-style:solid; padding-left:1px; padding-right:1px">
 	<%
  	rs.open sql,conn
  	rigg=0
  	vtotimpo=0
  	vtotfat=0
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
		vtotfat=vtotfat+xxxinpfat
  		%>
  		<tr class="rig_mini" <%
				if retordiidordi=clng("0" & rs("IDFat")) then
					response.write("id=""gridpass2"" ")
				else
					response.write("id=""ft" & rigg & """")
				end if
  				%> onclick=" overtrFT(this.id);//overtr(this.id,3);" >
  		<a href="#">
    	<td width="45" valign="top" style="border-left-style: solid; border-left-width: 1px; border-right-width: 1px; border-top-style: solid; border-top-width: 1px; border-bottom-width: 1px;text-align:left;"><% response.write(visfatt) %></td>
    	<td width="45" valign="top" style="border-left-style: solid; border-left-width: 1px; border-right-width: 1px; border-top-style: solid; border-top-width: 1px; border-bottom-width: 1px;text-align:left;"><% response.write(rs("Data")) %></td>
    	<td width="320"valign="top" style="border-left-style: solid; border-left-width: 1px; border-right-width: 1px; border-top-style: solid; border-top-width: 1px; border-bottom-width: 1px;text-align:left;"><% response.write(rs("Documento")) %> : <% response.write(rs("Intestazione")) %></td>
        <td width="60" valign="top" style="border-left-style: solid; border-left-width: 1px; border-right-width: 1px; border-top-style: solid; border-top-width: 1px; border-bottom-width: 1px;text-align:right;"><% response.write(FormatNumber(xxxinpfat,2)) %></td>
		</a>   	
  		</tr>
  		
  		
  		<tr>
  		<td width="469" colspan=4>
  		
  		<table <% response.write("id=""exp2ft" & rigg & """")%> style="display:none; height:74px;border-collapse:collapse">
  		<tr>
  		<td colspan=2 valign="top">
  		<% 
		if actfat=0 then 
			%>
  			<div style="position:relative; top:2px; left:2px; width: 90px; height: 14px; background-color: #cccccc; color:#000000;"><a href="index.asp?page=console&consoleact=3&IDc=<% response.write(rs("IDCliente")) %>"><img border="0" src="images/ICclotot.gif" width="14" height="14"></a><div style="position:absolute; top:1px; left:18px; width: 70px; height: 14px;">Scheda</div></div>
  			<% end if
  			%>
  		<div style="position:relative; top:2px; left:2px; width: 90px; height: 14px; background-color: #cccccc; color:#000000;"><a target="" href="PrintFattura.asp?cod=<% response.write(rs("IDFat")) %>&IDc=<% response.write(rs("IDCliente")) %>" ><img border="0" src="images/ICprint.gif" width="14" height="14"></a><div style="position:absolute; top:1px; left:18px; width: 70px; height: 14px;">Stampa</div></div>
		</td>
  		<td bgcolor="#336600" style="width: 360px;border-left-style: solid; border-left-width: 1px; border-right-style: solid; border-right-width: 1px; border-top-width: 1px; border-bottom-width: 1px"><% response.write(rs("Intriga2") & "<br>" & rs("Intriga3") & "<br>" & rs("Intriga4") & "<br>P.Iva : " & rs("Piva")) & "<br>Pagam.: " & rs("Pagamento") %></td>
  		<td>&nbsp;</td>
  		</tr>
  		</table>
  		</td>
  		</tr>
  		<tr <% response.write("id=""expft" & rigg & """")%> style="display:none;"><td width="469" colspan=4>  		
		<table border="1" width="469" id="table1" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#000000; border-collapse:collapse; border-left-style:solid; border-left-width:1px; border-right-width:1px; border-top-width:1px; border-bottom-style:solid; border-bottom-width:1px; padding-left:1px; padding-right:1px" bordercolor="#313030">
  		
  		<tr>
  		<td style="text-align:center;background: #CCFF99;">Descrizione</td>
  		<td width="10" style="text-align:center;background: #CCFF99;">Q.tà</td>
  		<td width="50" style="text-align:center;background: #CCFF99;">Imponibile</td>
  		<td width="50" style="text-align:center;background: #CCFF99;">Sconto</td>
  		<td width="10" style="text-align:center;background: #CCFF99;">iva</td>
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
		<td bgcolor="#CCFF99" ><p align="right">Totali</td>
		<td width="10px" bgcolor="#CCFF99">&nbsp;</td>
		<td width="50px" bgcolor="#CCFF99"><p align="right"><% response.write(Formatnumber(VTot,2)) %></td>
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
  	    vtotimpo=vtotimpo+VTot
  	    rigg=rigg+1
    	rs.movenext
    loop
    rs.close
    %>


	</table>
</div>

<div style="position:absolute; top:480px; left:0px; width: 805px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">Totali e statistiche</div>
<div id="grid_tabdaav" style="position:absolute; top:500px; left:0px; width: 805px; height: 60px;border: 1px solid #666666; background-color: #cccccc;">
<div style="position:absolute; top:5px; left:10px; width: 180px; height: 15px; border: 1px solid #666666;color:#000000;">Totale Imponibile : 
	<div style="position:absolute; top:0px; left:120px; width: 55px;text-align:right;"><% response.write(Formatnumber(vtotimpo,2)) %></div></div>

<div style="position:absolute; top:5px; left:210px; width: 180px; height: 15px; border: 1px solid #666666;color:#000000;">Totale Fatture : 
	<div style="position:absolute; top:0px; left:120px; width: 55px;text-align:right;"><% response.write(Formatnumber(vtotfat,2)) %></div></div>
<div style="position:absolute; top:5px; left:410px; width: 180px; height: 15px; border: 1px solid #666666;color:#000000;">Numero di fatture : 
	<div style="position:absolute; top:0px; left:120px; width: 55px;text-align:right;"><% response.write(rigg) %></div></div>

</div>
</div>
