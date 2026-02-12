<!doctype html>
<html>
<head>
	<link rel="stylesheet" type="text/css" href="css/style2012.css">

<script src="http://code.jquery.com/jquery-latest.js"></script>
 
</head>
 
<script language=javascript>
idmem = "";	
dispdaav=1;
obsel=""
function overtr(oj, act) {
 	if (idmem !== oj) {
		 if (act == 1) { $("#" +oj).css("background","#626161")};	
		 if (act == 2) { $("#" +oj).css("background","#313030")};	
 	};
 	if (act==3) {
 		if (idmem !== "") {
 			$("#" + idmem).css("background","#313030");
 		};
 		$("#" + oj).css("background","#336600");
 		idmem=oj;
 	};	
};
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

IDD=clng("0" & request.querystring("IDD"))
IDFat=clng("0" & request.querystring("IDFat"))
IDmag=clng("0" & request.querystring("IDmag"))
height=cint("0" & request.querystring("height"))
if height<>70 then
	height=170
end if
xxIDmag=clng("0" & request.form("xxIDmag"))
if xxIDmag>0 then
	vmodxxximp =csng(request.form("vmodxxximp"))
	sql = "UPDATE Merce SET Merce.Importo= " & replace(int(vmodxxximp *100)/100,",",".") & " WHERE ((Merce.IDmagazzino)=" & xxIDmag & ");"
	rs.open sql,conn
end if

if IDmag>0 then
	sql ="DELETE FROM Merce WHERE (((Merce.IDmagazzino)=" & IDmag & "));"
	'response.write(sql)
	rs.open sql,conn
end if



%>

   



<font color="#000000">

<div id="divFRPrNotit" style="position:absolute; top:0px; left:0px; width: 438px; height: 23px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;" >Lista articoli in fattura</div>
<div id="grid_tabPrNo2" style="position:absolute; overflow: auto; top:25px; left:0px; width: 440px; height: <% response.write(height) %>px;">
	<table border="1" width="420px" id="tabPrNoV1" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#000000; border-left-style:solid; border-bottom-style:solid; padding-left:1px; padding-right:1px">
	<%
if IDFat>0 then
	sql = "SELECT Merce.IDmagazzino, Merce.Codice, Merce.TIPO, Merce.ELEMENTO, Merce.Importo, Merce.IDFat, Marca.Marca FROM Marca INNER JOIN Elementi ON Marca.IDMarca = Elementi.IDMarca RIGHT OUTER JOIN Merce ON Elementi.IDELEMENTO = Merce.IDElemento WHERE (Merce.IDFat = " & IDFat & ");"
	rs.open sql,conn
	vTot1=0
   	do while not rs.EOF
   		
    	if isnull(rs("Importo")) then
    		xxximp=0
    	else
    		xxximp=rs("Importo")
    	end if
    	vTot1=vTot1 + xxximp
	%>
		<tr class="rig_mini" <%	response.write("id=""d" & rigg & """ ")	%> onclick="$('#vmodxxximp').val(<% response.write(xxximp) %>); $('#xxIDmag').val(<% response.write(rs("IDmagazzino")) %>); jvIDmagazzino=<% response.write(rs("IDmagazzino")) %>; obsel=this; $(this).addClass('rig_minisel'); $('#tastodisadel').css('display','block'); $('#tastoconfdel').css('display','block'); $('#tastoconfdel').animate({ width:'250'}, 1000);">
        <td width="40" style="text-align:left;"><% response.write(rs("Codice")) %></td>
        <td width="280" nowrap><% response.write(rs("ELEMENTO")) %></td>
        <td width="50" style="text-align:left;"><% response.write(left(rs("Marca"),8)) %></td>
        <td width="50" style="text-align:right;"><% response.write(Formatnumber(csng(xxximp),2)) %></td>
      </tr>

	<%
	rigg=rigg+1
	rs.movenext
    Loop
    rs.close
	%>
	</table>
</div>
<div style="position:absolute; top:<% response.write(height+25) %>px; left:0px; width: 438px; height: 15px; border: 1px solid #000000" >
	<div style="position:absolute; top:0px; left:5px;"><font size="1" color="#000000">Totale imponibile articoli</font></div>
	<div style="position:absolute; top:0px; left:150px;"><font size="1" color="#000000">€<% response.write(Formatnumber(csng(vTot1),2)) %></font></div>
</div>
</font>


<div id="tastodisadel" style="display:none; position:absolute; filter: alpha(opacity=50); -moz-opacity: 1.0; opacity: 1.0; background-color: #EEEEEE; top:25px; left:0px; width: 440px; height: <% response.write(height) %>px;"></div>
<div id="tastoconfdel" style="display:none; position:absolute;background-color: #ffffff; border: 1px solid #666666; top:110px; right:0px; width: 0px; height: 50px; ">
<div style="position:absolute; top:10px; left:10px;">Confermi eliminazione articolo ?</div><font size="2"><div style="position:absolute; top:25px; left:50px; width: 20px; height: 15px; background: #336600; color=#FFFFFF; text-align:center;">
<a href="#" style="text-decoration : none; color=#FFFFFF;" onclick="location.href='InconsoleforniFRoperaFRlistarti.asp?IDFat=<% response.write(IDFat) %> &IDD=<% response.write(IDD) %>&IDmag='+jvIDmagazzino">SI</a></div>
<div style="position:absolute; top:25px; left:100px; width: 20px; height: 15px ;background: #800000; text-align:center;">
<a href="#" style="text-decoration : none; color=#FFFFFF;" onclick="$(obsel).removeClass('rig_minisel'); $('#tastoconfdel').animate({ width:'0'}, 1000, function() {$('#tastodisadel').css('display','none'); $('#tastoconfdel').css('display','none');});">NO</a></div></font>
<div style="position:absolute; top:60px; left:0px; width: 220px; height: 20px ;color: #000000; background: #800000; text-align:center;">
<form method="POST" action="InconsoleforniFRoperaFRlistarti.asp?IDFat=<% response.write(IDFat) %> &IDD=<% response.write(IDD) %>">
	Mod.Importo :<input type="text" id="vmodxxximp" name="vmodxxximp" size="5" class="numeric">
	<input type="hidden" id="xxIDmag" name="xxIDmag" value="">
	<input type="submit" value="Invia" name="B1" style="cursor:pointer;"></p>
</form>
&nbsp;</div>

</div>

<%
end if
%>

</body>
</html>