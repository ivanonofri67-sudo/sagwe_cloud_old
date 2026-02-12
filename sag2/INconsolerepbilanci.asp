<style type="text/css">
	.rig_mini {
		position:relative;
		float:left;
		top:0px;
		left:0px;
		width: 100%;
		height: 12px;
		cursor:pointer;
		border: 1px solid #666666;
		background:#c9cf22;
		color:#000000;
		padding:0px 1px 0px;
		font-family: Arial; 
		font-size: 1em;
		text-align:left
	}
	.rig_mini2 {
		position:relative;
		float:left;
		top:0px;
		left:0px;
		width: 100%;
		height: 12px;
		cursor:pointer;
		border: 1px solid #666666;
		background:#c9cf22;
		color:#000000;
		padding:0px 0px 0px;
		font-family: Arial; 
		font-size: 1em;
		text-align:left
	}
	.rig_mini:hover {
		background:#8ea52b;
		color:#ffffff
	}
	
	.rig_minisel {
		cursor:pointer;
		background:#66ffcc;
	}
	.tasto_base {
		position:absolute;
		height: 12px;
		cursor:pointer;
		border: 1px solid #666666;
		background:#c9cf22;
		color:#000000;
		padding:0px 0px 0px;
		font-family: Arial; 
		font-size: 1em;
		text-align:center
	}
	.tasto_base:hover {
		background:#8ea52b;
		color:#ffffff
	}
</style>
<script language=javascript>
maxdd=31
</script>
<%

if session("TypeDB")=1 then
	addsql2="WHERE (Ditte.IDAz = " & numsql & ") "
else 
	addsql2=""
end if
sql="SELECT ivabase FROM Proggressivi WHERE (IDAz=" & IDAz & ")"
rs.open sql,conn
if not rs.EOF then
	ivabase=cint("0" & rs("ivabase"))
end if
rs.close

vdatainiyy=request.form("vdatainiyy")
if vdatainiyy="" then
	xvdatainiyy=1980
	xvdatainimm=1
	xvdatainidd=1
	xvdatafineyy=year(date())
	xvdatafinemm=month(date())
	xvdatafinedd=day(date())
	xvord1=0
	xvord2=0
	xvtipoent=1
	xvtipousc=1
else
	xvdatainiyy=vdatainiyy
	xvdatainimm=request.form("vdatainimm")
	xvdatainidd=request.form("vdatainidd")
	xvdatafineyy=request.form("vdatafineyy")
	xvdatafinemm=request.form("vdatafinemm")
	xvdatafinedd=request.form("vdatafinedd")
	xvord1=request.form("vord1")
	xvord2=request.form("vord2")
	xvtipoent=request.form("vtipoent")
	xvtipousc=request.form("vtipousc")
	colelemento="background-color: #99ff33;"
end if
vdataini=xvdatainidd & "/" & xvdatainimm & "/" & xvdatainiyy
xvdataini=vdataini

vdatafine=xvdatafinedd & "/" & xvdatafinemm & "/" & xvdatafineyy
xvdatafine=vdatafine


%>
<div style="position:absolute; left:160px; width:805px">
<img src="images/tit-base.gif" alt="carrello" width="792" height="60" border="0">
<div style="position:absolute; left:20px; width:150px; top:20px;text-align:center;color:#ffffff;font-family: Arial;font-size: 15px;">BILANCIO</div>
</div>

<div style="position:absolute; top:220px;left:0px; width:151px; height: 280px; border: 1px solid #666666;background-color: #cccccc;">
<div style="position:absolute; top:0px; left:0px; width: 150px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">Filtri ricerca</div>

<br>
<form method="POST" id="formFRRep" action="index.asp?page=console&consoleact=15" style="font-family: Arial; font-size: 10px">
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
			
			<div style="position:absolute; top:90px; left:5px; width: 130px; height: 50px;border : 1px solid #666666">
				<div style="position:absolute; top:-5px; left:15px; width: 40px; height: 15px;background-color: #cccccc; text-align: center">Entrate</div>
				<div style="position:absolute; top:10px; left:2px;">
				<select size="1" name="vtipoent" style="font-family: Arial; font-size: 10px">
				<option value="1" <% if xvtipoent= 1 then response.write("selected") end if %>>Mese</option>
				<option value="2" <% if xvtipoent= 2 then response.write("selected") end if %>>Settimana</option>
				<option value="3" <% if xvtipoent= 3 then response.write("selected") end if %>>Giorno</option>
				<option value="4" <% if xvtipoent= 4 then response.write("selected") end if %>>Dettaglio</option>
				<%if mid(accesstxt,81,1)="1" then %>
				<option value="5" <% if xvtipoent= 5 then response.write("selected") end if %>>Serate GG Eff.</option>
				<option value="6" <% if xvtipoent= 6 then response.write("selected") end if %>>Serate GG Fiscale</option>
				<option value="7" <% if xvtipoent= 7 then response.write("selected") end if %>>Serate GG SIAE</option>
				<option value="8" <% if xvtipoent= 8 then response.write("selected") end if %>>Serate sett.</option>
				<option value="9" <% if xvtipoent= 9 then response.write("selected") end if %>>Serate sett.Eff.</option>
				<option value="10" <% if xvtipoent= 10 then response.write("selected") end if %>>Serate sett.Fis.</option>
				<option value="11" <% if xvtipoent= 11 then response.write("selected") end if %>>Serate sett.SIAE</option>
				<option value="12" <% if xvtipoent= 12 then response.write("selected") end if %>>Presenze sett.</option>
				<%end if%>
				</select>
				</div>
			</div>
						<div style="position:absolute; top:150px; left:5px; width: 130px; height: 50px;border : 1px solid #666666">
				<div style="position:absolute; top:-5px; left:15px; width: 40px; height: 15px;background-color: #cccccc;  text-align: center">Uscite</div>
				<div style="position:absolute; top:10px; left:2px;">
				<select size="1" name="vtipousc" style="font-family: Arial; font-size: 10px">
				<option value="1" <% if xvtipousc = 1 then response.write("selected") end if %>>Gruppi Genere Ft</option>
				<option value="2" <% if xvtipousc = 2 then response.write("selected") end if %>>Lista Fatture</option>
				</select>
				</div>
			</div>
	<input type="hidden" id="vord1" name="vord1" value="<%response.write(xvord1)%>">
	<input type="hidden" id="vord2" name="vord2" value="<%response.write(xvord2)%>">

			
			
	<input type="hidden" id="confform" name="confform" value="mod">

	<div class="tasto_base" style="top:250px; left:90px; width:60px;"><a href="#" onclick="formFRRep.submit();">filtra</a></div>
	</form>
</div>
<div style="position:absolute; top:60px;left:160px; width:805px;">

<div style="position:absolute; top:480px; left:0px; width: 805px; height: 200px;background-color: #cccccc;">	

	<div style="position:absolute; top:15px; left:10px; width: 120px; height: 30px;border : 1px solid #666666">
		<div style="position:absolute; top:-5px; left:5px; width: 100px; height: 15px;font-size: 10px;background:#cccccc;text-align: center">Tot.Imponib.Entrate</div>
		<div id="reptotnoivaent" style="position:absolute; top:10px; left:2px;width: 100px; font-size: 1em; text-align: right; color : #000000;">0,00</div>
	</div>
	<div style="position:absolute; top:50px; left:10px; width: 120px; height: 30px;border : 1px solid #666666">
		<div style="position:absolute; top:-5px; left:5px; width: 100px; height: 15px;font-size: 10px;background:#cccccc;text-align: center">Tot.Imponib.Uscite</div>
		<div id="reptotnoivausc" style="position:absolute; top:10px; left:2px;width: 100px; font-size: 1em; text-align: right; color : #000000;">0,00</div>
	</div>
	<div style="position:absolute; top:85px; left:10px; width: 120px; height: 30px;border : 1px solid #666666">
		<div style="position:absolute; top:-5px; left:5px; width: 100px; height: 15px;font-size: 10px;background:#cccccc;text-align: center">Totale Imponibile</div>
		<div id="reptotnoivatot" style="position:absolute; top:10px; left:2px;width: 100px; font-size: 1em; text-align: right; color : #000000;">0,00</div>
	</div>
	<div style="position:absolute; top:120px; left:10px; width: 120px; height: 30px;border : 1px solid #666666">
		<div style="position:absolute; top:-5px; left:5px; width: 100px; height: 15px;font-size: 10px;background:#cccccc;text-align: center">Imponibile magaz</div>
		<div id="reptotnoivamaga" style="position:absolute; top:10px; left:2px;width: 100px; font-size: 1em; text-align: right; color : #336600;">0,00</div>
	</div>
	<div style="position:absolute; top:155px; left:10px; width: 120px; height: 30px;border : 1px solid #666666">
		<div style="position:absolute; top:-5px; left:5px; width: 100px; height: 15px;font-size: 10px;background:#cccccc;text-align: center">Imponibile saldo</div>
		<div id="reptotnoivasaldo" style="position:absolute; top:10px; left:2px;width: 100px; font-size: 1em; text-align: right; color : #336600;">0,00</div>
	</div>
	<div style="position:absolute; top:15px; left:140px; width: 120px; height: 30px;border : 1px solid #666666">
		<div style="position:absolute; top:-5px; left:5px; width: 100px; height: 15px;font-size: 10px;background:#cccccc;text-align: center">Totale Iva Entrate</div>
		<div id="reptotivaent" style="position:absolute; top:10px; left:2px;width: 100px; font-size: 1em; text-align: right; color : #000000;">0,00</div>
	</div>
	<div style="position:absolute; top:50px; left:140px; width: 120px; height: 30px;border : 1px solid #666666">
		<div style="position:absolute; top:-5px; left:5px; width: 100px; height: 15px;font-size: 10px;background:#cccccc;text-align: center">Totale Iva Uscite</div>
		<div id="reptotivausc" style="position:absolute; top:10px; left:2px;width: 100px; font-size: 1em; text-align: right; color : #000000;">0,00</div>
	</div>
	<div style="position:absolute; top:85px; left:140px; width: 120px; height: 30px;border : 1px solid #666666">
		<div style="position:absolute; top:-5px; left:5px; width: 100px; height: 15px;font-size: 10px;background:#cccccc;text-align: center">Totale Iva</div>
		<div id="reptotivatot" style="position:absolute; top:10px; left:2px;width: 100px; font-size: 1em; text-align: right; color : #000000;">0,00</div>
	</div>
	<div style="position:absolute; top:120px; left:140px; width: 120px; height: 30px;border : 1px solid #666666">
		<div style="position:absolute; top:-5px; left:5px; width: 100px; height: 15px;font-size: 10px;background:#cccccc;text-align: center">Iva Magazzino</div>
		<div id="reptotivamaga" style="position:absolute; top:10px; left:2px;width: 100px; font-size: 1em; text-align: right; color : #336600;">0,00</div>
	</div>
	<div style="position:absolute; top:155px; left:140px; width: 120px; height: 30px;border : 1px solid #666666">
		<div style="position:absolute; top:-5px; left:5px; width: 100px; height: 15px;font-size: 10px;background:#cccccc;text-align: center">Iva saldo</div>
		<div id="reptotivasaldo" style="position:absolute; top:10px; left:2px;width: 100px; font-size: 1em; text-align: right; color : #336600;">0,00</div>
	</div>
	<div style="position:absolute; top:15px; left:270px; width: 120px; height: 30px;border : 1px solid #666666">
		<div style="position:absolute; top:-5px; left:5px; width: 100px; height: 15px;font-size: 10px;background:#cccccc;text-align: center">Totale Entrate</div>
		<div id="reptotent" style="position:absolute; top:10px; left:2px;width: 100px; font-size: 1em; text-align: right; color : #000000;">0,00</div>
	</div>
	<div style="position:absolute; top:50px; left:270px; width: 120px; height: 30px;border : 1px solid #666666">
		<div style="position:absolute; top:-5px; left:5px; width: 100px; height: 15px;font-size: 10px;background:#cccccc;text-align: center">Totale Uscite</div>
		<div id="reptotusc" style="position:absolute; top:10px; left:2px;width: 100px; font-size: 1em; text-align: right; color : #000000;">0,00</div>
	</div>
	<div style="position:absolute; top:85px; left:270px; width: 120px; height: 30px;border : 1px solid #666666">
		<div style="position:absolute; top:-5px; left:5px; width: 100px; height: 15px;font-size: 10px;background:#cccccc;text-align: center">Totale</div>
		<div id="reptottot" style="position:absolute; top:10px; left:2px;width: 100px; font-size: 1em; text-align: right; color : #000000;">0,00</div>
	</div>
	<div style="position:absolute; top:120px; left:270px; width: 120px; height: 30px;border : 1px solid #666666">
		<div style="position:absolute; top:-5px; left:5px; width: 100px; height: 15px;font-size: 10px;background:#cccccc;text-align: center">Magazzino</div>
		<div id="reptotmaga" style="position:absolute; top:10px; left:2px;width: 100px; font-size: 1em; text-align: right; color : #336600;">0,00</div>
	</div>
	<div style="position:absolute; top:155px; left:270px; width: 120px; height: 30px;border : 1px solid #666666">
		<div style="position:absolute; top:-5px; left:5px; width: 100px; height: 15px;font-size: 10px;background:#cccccc;text-align: center">Saldo</div>
		<div id="reptotsaldo" style="position:absolute; top:10px; left:2px;width: 100px; font-size: 1em; text-align: right; color : #336600;">0,00</div>
	</div>
	<div id="divrepgraph1" style="position:absolute; top:15px; left:410px; width: 385px; height: 180px;border : 1px solid #666666">
		<div style="position:absolute; top:-5px; left:15px; width: 70px; height: 16px;font-size: 10px; background:#c9cf22;color:#000000; border : 1px solid #666666; text-align: center; cursor: pointer;">Grafico Entrate</div>
		<div style="position:absolute; top:-5px; left:85px; width: 70px; height: 16px;font-size: 10px; background:#cccccc;color:#000000; border : 1px solid #666666; text-align: center; cursor: pointer;" onclick="$('#divrepgraph1').css('display','none');$('#divrepgraph2').css('display','block');">Grafico Uscite</div>
		<div id="repgraph1" style="position:absolute; top:10px; left:2px;width: 380px;">
		</div>
	</div>
	<div id="divrepgraph2" style="position:absolute;display:none; top:15px; left:410px; width: 385px; height: 180px;border : 1px solid #666666">
		<div style="position:absolute; top:-5px; left:15px; width: 70px; height: 16px;font-size: 10px; background:#cccccc;color:#000000; border : 1px solid #666666; text-align: center; cursor: pointer;" onclick="$('#divrepgraph2').css('display','none');$('#divrepgraph1').css('display','block');">Grafico Entrate</div>
		<div style="position:absolute; top:-5px; left:85px; width: 70px; height: 16px;font-size: 10px; background:#c9cf22;color:#000000; border : 1px solid #666666; text-align: center; cursor: pointer;">Grafico Uscite</div>
		<div id="repgraph2" style="position:absolute; top:10px; left:2px;width: 380px;">
		</div>
	</div>
</div>
<div id="divFRbila1" style="position:absolute; top:20px; left:0px; width: 400px; height: 460px;border : 1px solid #666666;" >
 <iframe name="FRbila1" width="400" height="460" src="INconsolerepbilanciFR1.asp?dataini=<% response.write(vdataini)%>&datafine=<% response.write(vdatafine)%>&vord=<% response.write(xvord1)%>&vtipoent=<% response.write(xvtipoent)%>" marginwidth="1" marginheight="1" align="top" border="0" frameborder="0" scrolling="no"></iframe>
</div>
<div id="divFRbila2" style="position:absolute; top:20px; left:405px; width: 400px; height: 460px;border : 1px solid #666666;" >
 <iframe name="FRbila2" width="400" height="460" src="INconsolerepbilanciFR2.asp?dataini=<% response.write(vdataini)%>&datafine=<% response.write(vdatafine)%>&vord=<% response.write(xvord2)%>&vtipousc=<% response.write(xvtipousc)%>" marginwidth="1" marginheight="1" align="top" border="0" frameborder="0" scrolling="no"></iframe>
</div>
<input type="hidden" id="vrepentnoiva" name="vrepentnoiva" value="0">
<input type="hidden" id="vrepent" name="vrepent" value="0">
<input type="hidden" id="vrepuscnoiva" name="vrepuscnoiva" value="0">
<input type="hidden" id="vrepusc" name="vrepusc" value="0">
<input type="hidden" id="vrepmaga" name="vrepmaga" value="0">


</div>

