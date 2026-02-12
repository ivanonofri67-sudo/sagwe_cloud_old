<head>
	<link rel="stylesheet" type="text/css" href="css/style2012.css">

<script src="http://code.jquery.com/jquery-latest.js"></script>
 
</head>
 

<body>
<script language=javascript>
idmem = "";	
dispdaav=1;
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

<%

IDAz=session("IDAz")
conn=session("conn")
Set rs = Server.CreateObject("ADODB.Recordset")
Set rs2 = Server.CreateObject("ADODB.Recordset")
vis=clng("0" & request.querystring("vis"))
IDc=clng("0" & request.querystring("IDc"))
IDDaAv=clng("0" & request.querystring("IDDaAv"))
ope=clng("0" & request.querystring("ope"))
act=clng("0" & request.querystring("act"))

	if act=1 then
		IDFat=clng("0" & request.querystring("IDFat"))
		sql = "SELECT IDDaAv, IDFat1 FROM RelFat WHERE (IDDaAv = " & IDDaAv & ") AND (IDFat1 = " & IDFat & ")"
		rs.open sql,conn
		if rs.EOF then
			rs.close
			if session("TypeDB")=0 then
				sql = "INSERT INTO RelFat ( IDDaAv, IDFat1 ) VALUES(" & IDDaAv & ", " & IDFat & ");"
			else
				sql = "INSERT INTO RelFat ( IDDaAv, IDFat1, IDAz ) VALUES(" & IDDaAv & ", " & IDFat & "," & IDAz & ");"
			end if
			rs.open sql,conn
		else
			rs.close
		end if
		%>
		<script language=javascript>parent.FRPrNv.location='InconsolevendiFRoperaFRPrNo.asp?vis=1&ope=<% response.write(ope) %>&IDDaAv=<% response.write(IDDaAv ) %>&IDc=<% response.write(IDc) %>';</script>
		<%
	end if
	if act=2 then
		IDRelFat=request.querystring("IDRelFat")
		sql = "DELETE FROM RelFat WHERE (((RelFat.IDRelFat)=" & IDRelFat & "));"
		'response.write(sql)
		rs.open sql,conn
		%>
		<script language=javascript>parent.FRPrNv.location='InconsolevendiFRoperaFRPrNo.asp?vis=1&ope=<% response.write(ope) %>&IDDaAv=<% response.write(IDDaAv ) %>&IDc=<% response.write(IDc) %>';</script>
		<%
	end if	

if vis=1 then

%>
<div id="divFRPrNotit" style="position:absolute; top:0px; left:5px; width: 380px; height: 19px; background: #cccccc; border : 1px solid #000000; padding: 0px 5px 0px; color:#008000; font-size: 12px; ">Gestione Prima Nota pagamento</div>


<div id="grid_tesPrNo" style="position:absolute; top:20px; left:5px; width: 240px; height: 15px; background: #cccccc; border: 1px solid #000000; color:#008000;">Riepilogo totale fatture</div>	
<div id="grid_tabPrNo" style="position:absolute; overflow: auto; top:36px; left:5px; width: 240px; height: 164px;">
	<table border="1" width="240" id="tabPrNoV1" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#FFFFFF; border-collapse:collapse; border-left-style:solid; border-left-width:1px; border-right-width:1px; border-top-width:1px; border-bottom-style:solid; border-bottom-width:1px; padding-left:1px; padding-right:1px" bordercolor="#666666">
      <%
      rigg=0
	  sql = "SELECT FatClie1.IDFat, SUM((FatClie2.Qta * FatClie2.Prezzo) * (100 + FatClie2.Iva) / 100) AS Importo, FatClie1.Numero, FatClie1.Data FROM FatClie1 INNER JOIN FatClie2 ON FatClie1.IDFat = FatClie2.IDFat WHERE (FatClie1.IDCliente = " & IDc & ") GROUP BY FatClie1.IDFat, FatClie1.Numero, FatClie1.Data ORDER BY FatClie1.Numero DESC"
	  rs.open sql,conn
	  'response.write(sql)
      do while not rs.EOF
      sql="SELECT IDDaAv, IDFat1 FROM RelFat WHERE (IDFat1 = " & rs("IDFat") & ") AND (IDDaAv = " & IDDaAv & ")"
      rs2.open sql,conn
      if not rs2.EOF then
      	%>
		<tr class="rig_mini" ID="dxx" style="background:#336600; color:#ffffff;">
        	<a  href="#">
        <%
      	vcolor="color=""#008000"""
      else
      	%>
		<tr class="rig_mini" <%	response.write("id=""d" & rigg & """ ")	%> onclick="overtr(this.id,3); location.href='InconsolevendiFRoperaFRPrNo.asp?act=1&ope=<% response.write(ope) %>&IDDaAv=<% response.write(IDDaAv ) %>&IDc=<% response.write(IDc) %>&IDFat=<% response.write(rs("IDFat")) %>';">
        	<a  href="#">
        <%
     	vcolor="color=""#FF0000"""
      end if
      rs2.close
      %>
	       	<td width="240"><font size="1">Fat.<% response.write(rs("Numero")) %> del <% response.write(right("00" & day(rs("Data")),2) & "/" & right("00" & month(rs("Data")),2) & "/" & year(rs("Data"))) %> di € <% response.write(formatnumber(rs("Importo"),2)) %></font></td>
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

<div id="grid_tesPrNo2" style="position:absolute; top:20px; left:245px; width: 240px; height: 15px; background: #cccccc; border: 1px solid #000000; color:#008000;">Fatture legate al pagam.</div>	
<div id="grid_tabPrNo2" style="position:absolute; overflow: auto; top:36px; left:245px; width: 241px; height: 134px;">
	<table border="1" width="240" id="tabPrNoV1" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#FFFFFF; border-collapse:collapse; border-left-style:solid; border-left-width:1px; border-right-width:1px; border-top-width:1px; border-bottom-style:solid; border-bottom-width:1px; padding-left:1px; padding-right:1px" bordercolor="#666666">
	<%
	sql="SELECT FatClie1.IDFat, Sum(([Qta]*[Prezzo]*(100+([iva]))/100)) AS Importo, FatClie1.Numero, FatClie1.Data, RelFat.IDDaAv, RelFat.IDRelFat FROM (FatClie1 INNER JOIN FatClie2 ON FatClie1.IDFat = FatClie2.IDFat) LEFT JOIN RelFat ON FatClie1.IDFat = RelFat.IDFat1 WHERE (((FatClie1.IDCliente)=" & IDc & ")) GROUP BY FatClie1.IDFat, FatClie1.Numero, FatClie1.Data, RelFat.IDDaAv, RelFat.IDRelFat HAVING (((RelFat.IDDaAv)=" & IDDaAv & "));"
	if vis=1 then
		wiNoPr=220
   	 	rs.open sql,conn
    	ttfatrel=0
    	do while not rs.EOF
    		ttfatrel=ttfatrel+rs("Importo")
    	rs.movenext
    	Loop
    	rs.close
	end if
   	rs.open sql,conn
    do while not rs.EOF
    	if isnull(rs("Importo")) then
    		xxximp=0
    	else
    		xxximp=rs("Importo")
    	end if
	%>
		<tr class="rig_mini" <%	response.write("id=""d" & rigg & """ ")	%> onclick="overtr(this.id,3); location.href='InconsolevendiFRoperaFRPrNo.asp?act=2&ope=<% response.write(ope) %>&IDDaAv=<% response.write(IDDaAv ) %>&IDc=<% response.write(IDc) %>&IDFat=<% response.write(rs("IDFat")) %>&IDRelFat=<% response.write(rs("IDRelFat")) %>';">
	  		<td width="240" style="height:15px; text-align:left;"><font size="1">Fat.<% response.write(rs("Numero")) %> del <% response.write(rs("Data")) %> di € <% response.write(formatnumber(csng(xxximp),2)) %></font></td>
		</tr>
	<%
	rigg=rigg+1
	rs.movenext
    Loop
    rs.close
	%>
	</table>
</div>
<div id="grid_tesPrNo2" style="position:absolute; top:180px; left:5px; width: 145px; height: 15px; background: #cccccc; border: 1px solid #000000; color:#008000;">Totale Fatture collegate</div>
<div id="grid_tesPrNo2" style="position:absolute; top:180px; left:150px; width: 85px; height: 15px; background: #cccccc; border: 1px solid #000000; color:#008000; padding: 0px 2px;">€<% response.write(formatnumber(csng(ttfatrel),2)) %></div>

<%
else
%>
<div id="divFRPrNotit" style="position:absolute; top:0px; left:5px; width: 380px; height: 20px; background: #cccccc; border : 1px solid #000000; padding: 0px 5px 0px; color:#008000; font-size: 12px; ">Riepilogo Prima Nota pagamento</div>

<div id="grid_tabPrNo2" style="position:absolute; overflow: auto; top:30px; left:0px; width: 470px; height: 170px;">
	<table border="1" width="470" id="tabPrNoV1" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#FFFFFF; border-collapse:collapse; border-left-style:solid; border-left-width:1px; border-right-width:1px; border-top-width:1px; border-bottom-style:solid; border-bottom-width:1px; padding-left:1px; padding-right:1px" bordercolor="#666666">
	<%
	sql="SELECT FatClie1.IDFat, Sum(([Qta]*[Prezzo]*(100+([iva]))/100)) AS Importo, FatClie1.Numero, FatClie1.Data, RelFat.IDDaAv, RelFat.IDRelFat FROM (FatClie1 INNER JOIN FatClie2 ON FatClie1.IDFat = FatClie2.IDFat) LEFT JOIN RelFat ON FatClie1.IDFat = RelFat.IDFat1 WHERE (((FatClie1.IDCliente)=" & IDc & ")) GROUP BY FatClie1.IDFat, FatClie1.Numero, FatClie1.Data, RelFat.IDDaAv, RelFat.IDRelFat HAVING (((RelFat.IDDaAv)=" & IDDaAv & "));"
 	rs.open sql,conn
  	ttfatrel=0
   	do while not rs.EOF
   		ttfatrel=ttfatrel+rs("Importo")
   	rs.movenext
   	Loop
   	rs.close
   	rs.open sql,conn
    do while not rs.EOF
    	if isnull(rs("Importo")) then
    		xxximp=0
    	else
    		xxximp=rs("Importo")
    	end if
	%>
		<tr class="rig_mini" <%	response.write("id=""d" & rigg & """ ")	%> >
	  		<td width="470" style="height:15px; text-align:left;"><font size="1">Fat.<% response.write(rs("Numero")) %> del <% response.write(rs("Data")) %> di € <% response.write(formatnumber(csng(xxximp),2)) %></font></td>
		</tr>
	<%
	rigg=rigg+1
	rs.movenext
    Loop
    rs.close
	%>
	</table>
</div>

<%
end if
%>


</body>
</html>