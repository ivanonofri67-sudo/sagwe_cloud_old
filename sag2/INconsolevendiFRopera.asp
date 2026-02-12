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
IDc=clng("0" & request.querystring("IDc"))
opesel=cint("0" & request.querystring("opesel"))
IDsel=cint("0" & request.querystring("IDsel"))
FRtipo=cint("0" & request.querystring("FRtipo"))
delpas=cint("0" & request.querystring("delpas"))
IDord=clng("0" & request.querystring("IDord"))
actordi=clng("0" & request.querystring("actordi"))
codfat=clng("0" & request.querystring("codfat"))


if IDc>0 then
	if FRtipo=0 then
	%>
	<div style="position:absolute; background: #cccccc; border : 1px solid #000000; top:20px; left:90px; width: 395px; height: 35px;"><div style="position:absolute; top:2px; left:10px; color:#000000;">Inserisci nuovo pagamento</div></div>
	<div class="tasto_base" style="top:20px; left:0px; width: 90px; height: 26px; padding:9px 0px 0px;"><a href="INconsolevendiFRopera.asp?IDc=<% response.write(IDc) %>&FRtipo=1&IDsel=0&opesel=2">New Pagamento</a></div>
	<div style="position:absolute; background: #cccccc; border : 1px solid #000000; top:55px; left:90px; width: 395px; height: 35px;"><div style="position:absolute; top:2px; left:10px; color:#000000;">Inserisci nuovo ordine</div></div>
	<div class="tasto_base" style="top:55px; left:0px; width: 90px; height: 26px; padding:9px 0px 0px;"><a href="INconsolevendiFRopera.asp?IDc=<% response.write(IDc) %>&FRtipo=2&actordi=60&IDsel=0">New Ordine</a></div>
	<div style="position:absolute; background: #cccccc; border : 1px solid #000000; top:90px; left:90px; width: 395px; height: 35px;"><div style="position:absolute; top:2px; left:10px; color:#000000;">Visualizza le fatture emesse al nominativo</div></div>
	<div class="tasto_base" style="top:90px; left:0px; width: 90px; height: 26px; padding:9px 0px 0px;"><a href="INconsolevendiFRopera.asp?IDc=<% response.write(IDc) %>&FRtipo=3">Fatture</a></div>
	<div style="position:absolute; background: #cccccc; border : 1px solid #000000; top:125px; left:90px; width: 395px; height: 35px;"><div style="position:absolute; top:2px; left:10px; color:#000000;">Visualizza i documenti di trasporto emesse al nominativo</div></div>
	<div class="tasto_base" style="top:125px; left:0px; width: 90px; height: 26px; padding:9px 0px 0px;"><a href="INconsolevendiFRopera.asp?IDc=<% response.write(IDc) %>&FRtipo=4">D.D.T.</a></div>
	<%
	end if

	if FRtipo=1 then
	%>
	<!-- #INCLUDE FILE="INconsolevendiFRoperaFR1.asp" -->
	<%
	end if
	if FRtipo=2 then
	%>
	<!-- #INCLUDE FILE="INconsolevendiFRoperaFR2.asp" -->
	<%
	end if
	if FRtipo=3 then
	%>
	<!-- #INCLUDE FILE="INconsolevendiFRoperaFR3.asp" -->
	<%
	end if

end if
%>

</body>
</html>