<!doctype html>
<html>
<head>
	<link rel="stylesheet" type="text/css" href="css/style2012.css">

<script src="http://code.jquery.com/jquery-latest.js"></script>
 
</head>
<script language=javascript>


function sumrep(tt,datachi) {
var vrep1=Math.round($('#vrep1'+tt).val().replace(",",".")*100)/100
var vrep2=Math.round($('#vrep2'+tt).val().replace(",",".")*100)/100
var vrep3=Math.round($('#vrep3'+tt).val().replace(",",".")*100)/100
var vrep4=Math.round($('#vrep4'+tt).val().replace(",",".")*100)/100
$('#vrep1'+tt).val(vrep1);
$('#vrep2'+tt).val(vrep2);
$('#vrep3'+tt).val(vrep3);
$('#vrep4'+tt).val(vrep4);
$('#totrep'+tt).html(formattanum(vrep1*1+vrep2*1+vrep3*1+vrep4*1))
var totrep1=0
var totrep2=0
var totrep3=0
var totrep4=0
for (i=1;i<=maxdd;i++) {
	totrep1=totrep1+$('#vrep1'+i).val()*1;
	totrep2=totrep2+$('#vrep2'+i).val()*1;
	totrep3=totrep3+$('#vrep3'+i).val()*1;
	totrep4=totrep4+$('#vrep4'+i).val()*1;
};
$('#vtot1').html(formattanum(totrep1));
$('#vtot2').html(formattanum(totrep2));
$('#vtot3').html(formattanum(totrep3));
$('#vtot4').html(formattanum(totrep4));
$('#vtottot').html(formattanum(totrep1+totrep2+totrep3+totrep4));

FRCorrisub.location='INRepPriNotFR1sub.asp?datachiu=' + datachi + '&rep1=' + vrep1 + '&rep2=' + vrep2 + '&rep3=' + vrep3 + '&rep4=' + vrep4
}


</script>

<body>
<%
Function DateForSQL(data)
  DateForSQL = Year(data)&right("00" & Month(data),2)&right("00" & Day(data),2)
End Function

IDAz=session("IDAz")
conn=session("conn")
Set rs = Server.CreateObject("ADODB.Recordset")
Set rs2 = Server.CreateObject("ADODB.Recordset")

vyear=cint("0" & request.form("vyear"))
if vyear=0 then
	vyear=year(date())
	vmese=month(date())
	xvyear=vyear
	xvmese=vmese
else
	xvyear=vyear
	vmese=cint("0" & request.form("vmese"))
	xvmese=vmese
	'colelemento="background-color: #99ff33;"
end if
vdataini="1/" & vmese& "/" & vyear
if vmese=12 then
	vday=day(dateserial(vyear+1, 1, 0))
else
	vday=day(dateserial(vyear, vmese+1, 0))
end if
'response.write(vday)
vggname=split("Dom,Lun,Mar,Mer,Gio,Ven,Sab",",")
vdatafine=vday & "/" & vmese & "/" & vyear

%>
<script language=javascript>maxdd=<% response.write(vday) %>;</script>
<div id="grid_daav" style="position:absolute; top:0px; left:0px; width: 400px; height: 600px;background-color: #cccccc;">	
<form method="POST" action="INconsolerepPrinotFR1.asp" style="font-family: Arial; font-size: 10px">
<div style="position:absolute; top:5px; left:5px; width: 390px;">Mese corrispettivi
		<select name="vmese" style="padding:0; font-size: 10px; font-family: Arial;  <% response.write(colelemento) %>" onchange="if ((this.value==11) || (this.value==4) || (this.value==6) || (this.value==9)) {maxdd=30;} else { maxdd=31;}; if (this.value==2) {if (annobise($('#vyear').val())==true){maxdd=29;} else {maxdd=28}}; if($('#vdatainidd').val()>maxdd){$('#vdatainidd').val(maxdd)};">
		<option <% if xvmese=1 then response.write("selected") end if %> value="1">Gennaio</option>
		<option <% if xvmese=2 then response.write("selected") end if %> value="2">Febbraio</option>
		<option <% if xvmese=3 then response.write("selected") end if %> value="3">Marzo</option>
		<option <% if xvmese=4 then response.write("selected") end if %> value="4">Aprile</option>
		<option <% if xvmese=5 then response.write("selected") end if %> value="5">Maggio</option>
		<option <% if xvmese=6 then response.write("selected") end if %> value="6">Giugno</option>
		<option <% if xvmese=7 then response.write("selected") end if %> value="7">Luglio</option>
		<option <% if xvmese=8 then response.write("selected") end if %> value="8">Agosto</option>
		<option <% if xvmese=9 then response.write("selected") end if %> value="9">Settembre</option>
		<option <% if xvmese=10 then response.write("selected") end if %> value="10">Ottobre</option>
		<option <% if xvmese=11 then response.write("selected") end if %> value="11">Novembre</option>
		<option <% if xvmese=12 then response.write("selected") end if %> value="11">Dicembre</option>
		</select>
		<input type="text" id="vyear" name="vyear" size="2" onchange="if ($('#vyear').val()<1980 ){$('#vyear').val(1980)}; if( $('#vyear').val()><% response.write(xvyear) %>) {$('#vyear').val(<% response.write(xvyear) %>)}" style="padding:0; font-size: 6pt; font-family: Arial; height:14px; font-size: 10px; <% response.write(colelemento) %>" value="<% response.write(xvyear) %>">
		<input type="submit" value="Carica mese" name="B1" style="cursor:pointer; font-family: Arial; font-size: 10px; width: 70; height: 20">
</div>
</form>

<div style="position:absolute; top:45px; left:5px; ">
	<table border="1" width="390" id="tabdaav" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#000000; border-left-style:solid; border-bottom-style:solid; padding-left:1px; padding-right:1px">
	<tr>
		<td style="border-left-width: 1px; border-top-width: 1px; border-bottom-style: solid; border-bottom-width: 1px" colspan="2">Giorno</td>
		<td width="70" style="border-left-style: solid; border-left-width: 1px; border-right-style: solid; border-right-width: 1px; border-top-style: solid; border-top-width: 1px; border-bottom-width: 1px"><p align="center">Totale</td>
		<td style="border-left-style: solid; border-left-width: 1px; border-right-style: solid; border-right-width: 1px; border-top-style: solid; border-top-width: 1px; border-bottom-width: 1px" align="center">Rep.1</td>
		<td style="border-left-style: solid; border-left-width: 1px; border-right-style: solid; border-right-width: 1px; border-top-style: solid; border-top-width: 1px; border-bottom-width: 1px" align="center">Rep.2</td>
		<td style="border-left-style: solid; border-left-width: 1px; border-right-style: solid; border-right-width: 1px; border-top-style: solid; border-top-width: 1px; border-bottom-width: 1px" align="center">Rep.3</td>
		<td style="border-left-style: solid; border-left-width: 1px; border-right-style: solid; border-right-width: 1px; border-top-style: solid; border-top-width: 1px; border-bottom-width: 1px" align="center">Rep.4</td>
	</tr>

	<%
	tt=1
	totrep1=0
	totrep2=0
	totrep3=0
	totrep4=0
	do while tt<vday+1
		vdatafind=tt & "/" & vmese & "/" & vyear
		sql="SELECT IdChiusure, DataChiu, Rep1, Rep2, Rep3, Rep4 FROM ChiusureFiscali WHERE (DataChiu='" & DateForSQL(vdatafind) & "') AND (IDAz=" & IDAz & ")"
	  	rs.open sql,conn
		if rs.EOF then
			vIdChiusure=0
			vDataChiu=tt & "/" & vmese& "/" & vyear
			vrep1=0
			vrep2=0
			vrep3=0
			vrep4=0
		else
			vIdChiusure=clng(rs("IdChiusure"))
			vDataChiu=rs("DataChiu")
			vrep1=csng(rs("rep1"))
			vrep2=csng(rs("rep2"))
			vrep3=csng(rs("rep3"))
			vrep4=csng(rs("rep4"))
		end if
		rs.close
		totrep1=totrep1+vrep1
		totrep2=totrep2+vrep2
		totrep3=totrep3+vrep3
		totrep4=totrep4+vrep4

	%>
	<tr>
		<td style="border-left-width: 1px; border-top-width: 1px; border-bottom-style: solid; border-bottom-width: 1px"><% response.write(tt) %></td>
		<td style="border-left-width: 1px; border-right-style: solid; border-right-width: 1px; border-top-width: 1px; border-bottom-style: solid; border-bottom-width: 1px;"><% response.write(vggname(weekDay(cdate(tt & "/" & vmese & "/" & vyear))-1))%></td>
		<td Id="totrep<% response.write(tt) %>" width="70" style="border-left-style: solid; border-left-width: 1px; border-right-style: solid; border-right-width: 1px; border-top-style: solid; border-top-width: 1px; border-bottom-width: 1px; text-align: right; color:#666666"><% response.write(formatnumber(vrep1+vrep2+vrep3+vrep4,2)) %></td>
		<td style="border-left-style: solid; border-left-width: 1px; border-right-style: solid; border-right-width: 1px; border-top-style: solid; border-top-width: 1px; border-bottom-width: 1px" align="center"><input class="numeric" type="text" id="vrep1<% response.write(tt) %>" name="vrep1" size="6" onchange="if(this.value==null) {$('#vrep1<% response.write(tt) %>').val(0);}; sumrep(<% response.write(tt) %>,'<% response.write(vDataChiu) %>');" style="padding:0; font-size: 6pt; font-family: Arial; height:14; font-size: 0.8em;" value="<% response.write(vrep1) %>"></td>
		<td style="border-left-style: solid; border-left-width: 1px; border-right-style: solid; border-right-width: 1px; border-top-style: solid; border-top-width: 1px; border-bottom-width: 1px" align="center"><input class="numeric" type="text" id="vrep2<% response.write(tt) %>" name="vrep2" size="6" onchange="if(this.value==null) {$('#vrep2<% response.write(tt) %>').val(0);}; sumrep(<% response.write(tt) %>,'<% response.write(vDataChiu) %>');" style="padding:0; font-size: 6pt; font-family: Arial; height:14; font-size: 0.8em;" value="<% response.write(vrep2) %>"></td>
		<td style="border-left-style: solid; border-left-width: 1px; border-right-style: solid; border-right-width: 1px; border-top-style: solid; border-top-width: 1px; border-bottom-width: 1px" align="center"><input class="numeric" type="text" id="vrep3<% response.write(tt) %>" name="vrep3" size="6" onchange="if(this.value==null) {$('#vrep3<% response.write(tt) %>').val(0);}; sumrep(<% response.write(tt) %>,'<% response.write(vDataChiu) %>');" style="padding:0; font-size: 6pt; font-family: Arial; height:14; font-size: 0.8em;" value="<% response.write(vrep3) %>"></td>
		<td style="border-left-style: solid; border-left-width: 1px; border-right-style: solid; border-right-width: 1px; border-top-style: solid; border-top-width: 1px; border-bottom-width: 1px" align="center"><input class="numeric" type="text" id="vrep4<% response.write(tt) %>" name="vrep4" size="6" onchange="if(this.value==null) {$('#vrep4<% response.write(tt) %>').val(0);}; sumrep(<% response.write(tt) %>,'<% response.write(vDataChiu) %>');" style="padding:0; font-size: 6pt; font-family: Arial; height:14; font-size: 0.8em;" value="<% response.write(vrep4) %>"></td>
	</tr>
	<%
	tt=tt+1
	loop
	%>
	<tr>
		<td colspan="2"></td>
		<td id="vtottot"  width="70" style="border-left-style: solid; border-left-width: 1px; border-right-style: solid; border-right-width: 1px; border-top-style: solid; border-top-width: 1px; border-bottom-width: 1px; text-align: right; color:#666666"><% response.write(formatnumber(totrep1+totrep2+totrep3+totrep4,2)) %></td>
		<td id="vtot1" style="border-left-style: solid; border-left-width: 1px; border-right-style: solid; border-right-width: 1px; border-top-style: solid; border-top-width: 1px; border-bottom-width: 1px; text-align: right; color:#666666"><% response.write(formatnumber(totrep1,2)) %></td>
		<td id="vtot2"  style="border-left-style: solid; border-left-width: 1px; border-right-style: solid; border-right-width: 1px; border-top-style: solid; border-top-width: 1px; border-bottom-width: 1px; text-align: right; color:#666666"><% response.write(formatnumber(totrep2,2)) %></td>
		<td id="vtot3"  style="border-left-style: solid; border-left-width: 1px; border-right-style: solid; border-right-width: 1px; border-top-style: solid; border-top-width: 1px; border-bottom-width: 1px; text-align: right; color:#666666"><% response.write(formatnumber(totrep3,2)) %></td>
		<td id="vtot4"  style="border-left-style: solid; border-left-width: 1px; border-right-style: solid; border-right-width: 1px; border-top-style: solid; border-top-width: 1px; border-bottom-width: 1px; text-align: right; color:#666666"><% response.write(formatnumber(totrep4,2)) %></td>
	</tr>

	</table>
</div>

</div>
<div id="divFRCorri" style="position:absolute; display:none; top:140px; left:50px;" >
 <iframe name="FRCorrisub" src="INRepPriNotFR1sub.asp?idchiu=0&datachiu=" marginwidth="1" marginheight="1" align="top" border="0" frameborder="0" scrolling="no"></iframe>
</div>

</body>

</html>
