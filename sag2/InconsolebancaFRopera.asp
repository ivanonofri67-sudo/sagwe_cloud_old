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
<script language=JavaScript>
function datacamb(act){
var _oldDate=cdataest.value;
var _newDate = null; 
var _tmpDate = null; 
if (act==1) {
var _addDays = 1;
}
if (act==2) {
var _addDays = -1;
}
_oldDate = _oldDate.split( '/' ); 
_tmpDate = new Date( _oldDate[2], _oldDate[1]-1, _oldDate[0] ); 
_tmpDate = new Date( _tmpDate.getTime( ) + _addDays*24*60*60*1000 ); 
_newDate = ( _tmpDate.getDate() > 9 ? _tmpDate.getDate() : "0" +_tmpDate.getDate() ) + '/' + 
( _tmpDate.getMonth()+1 > 9 ? _tmpDate.getMonth()+1 : "0" + (_tmpDate.getMonth()+1) ) + '/' + _tmpDate.getFullYear();
cdataest.value = _newDate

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
IDB=clng("0" & request.querystring("IDB"))
opesel=cint("0" & request.querystring("opesel"))
IDsel=cint("0" & request.querystring("IDsel"))
FRtipo=cint("0" & request.querystring("FRtipo"))
retforniIDsel=clng("0" & request.querystring("retforniIDsel"))
retforniopesel=clng("0" & request.querystring("retforniopesel"))
cdataest=request.querystring("cdataest")
if cdataest="" then
	cdataest=date()
end if

if (FRtipo=0 or (opesel=>1 and opesel=<3)) and IDB>0 then
	mark=request.querystring("Mark")
	CDE=request.querystring("CDE")


	if len(mark)>0 then
		sql = "SELECT Proggressivi.OrdBanc FROM Proggressivi WHERE (IDAz=" & IDAz & ")"
			rs.open sql,conn
			vOrdBan=rs("OrdBanc") + 1
		rs.close
		if mark="True" then
			xmark=1
		else
			xmark=0
		end if
		if (opesel>0 and opesel<4) then
			sql = "UPDATE Banca2 SET Banca2.Data = '" & DateForSQL(CDE) & "', Banca2.Estratto = " & xmark & ", Banca2.OrdBan = " & vOrdBan & " WHERE (((Banca2.IDBanca2)=" & IDSel & "));"
			'response.write(sql)
			rs.open sql,conn
		end if
		if (opesel>3 and opesel<19) then
			sql = "UPDATE Banca1 SET Banca1.Data = '" & DateForSQL(CDE) & "', Banca1.OrdBan = " & vOrdBan & " WHERE (((Banca1.IDBanca1)=" & IDSel & "));"
			rs.open sql,conn
		end if
		sql = "UPDATE Proggressivi SET Proggressivi.OrdBanc = " & vOrdBan & " WHERE (IDAz=" & IDAz & ")"
		rs.open sql,conn
		%>
		<script language=javascript>top.location='index.asp?page=console&consoleact=5&IDB=<% response.write(IDB) %>&retforniIDsel=<% response.write(IDsel) %>&retforniopesel=<% response.write(opesel) %>#rig_minisel';</script>
		<%

	end if
	vMark=false
	vnoMark=true
	sql="SELECT Data, Mark, Estratto FROM Banca2 WHERE (IDBanca2 = " & IDSel & ")"
	rs.open sql,conn
	if not rs.EOF then
		if rs("Estratto")<>0 then 
			vMark=true
			vnoMark=false
		end if
	end if
	rs.close

%>
	<div style="position:absolute; background: #cccccc; border : 1px solid #000000; top:20px; left:90px; width: 245px; height: 35px;"><div style="position:absolute; top:2px; left:10px; color:#000000;">Inserisci nuovo versamento</div></div>
	<div class="tasto_base" style="top:20px; left:0px; width: 90px; height: 26px; padding:9px 0px 0px;"><a href="InconsolebancaFRopera.asp?FRtipo=1&IDB=<% response.write(IDB) %>&IDsel=0&opesel=4">New Versamento</a></div>
	<div style="position:absolute; background: #cccccc; border : 1px solid #000000; top:55px; left:90px; width: 245px; height: 35px;"><div style="position:absolute; top:2px; left:10px; color:#000000;">Nuovo prelievo o Dare/Avere</div></div>
	<div class="tasto_base" style="top:55px; left:0px; width: 90px; height: 26px; padding:9px 0px 0px;"><a href="InconsolebancaFRopera.asp?FRtipo=1&IDB=<% response.write(IDB) %>&IDsel=0&opesel=11">New opera</a></div>
<div id="divcdataest" style="position:absolute; top:455px; left:5px; width: 330px; height: 25px;border : 1px solid #000000; background-color: #cccccc; ">Data Default
	<div style="position:absolute; top:5px; left: 70px"><input type="text" name="cdataest" ID="cdataest" size="10" style="font-family: Arial; font-size: 10px" value="<% response.write(cdataest) %>"></div>
	<div style="position:absolute; top:5px; left: 170px; cursor: pointer;"><img border="0" src="images/tastoverdeprev.jpg" width="20" height="17" onclick="datacamb(2)"></div>
	<div style="position:absolute; top:5px; left: 210px; cursor: pointer;"><img border="0" src="images/tastoverdenext.jpg" width="20" height="17" onclick="datacamb(1)"></div>
	<div class="tasto_base" style="top:5px; left:245px; width:65px; <% if vMark then response.write("background:#ff6600;") end if %>"><a href="#" onclick="location.href='InconsolebancaFRopera.asp?IDsel=<% response.write(IDsel) %>&Mark=<% response.write(vnoMark) %>&IDB=<% response.write(IDB) %>&CDE=' + $('#cdataest').val() +'&opesel=<% response.write(opesel) %>&FRtipo=1'"><% if vMark then response.write("OUT") else response.write("IN") end if %> Estratto</a></div>
</div>

<%
end if
if FRtipo=1 and opesel>3 then
	%>
	<!-- #INCLUDE FILE="InconsolebancaFRoperaFR1.asp" -->
	<%
end if
%>
</body>

</html>
