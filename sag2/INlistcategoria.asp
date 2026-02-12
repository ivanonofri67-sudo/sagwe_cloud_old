<!-- left column -->
            <td id="sx" valign="top">
            <script language="JavaScript" type="text/javascript" src="js/box-categorie-menu.js"></script>
 
	
<br>
<!-- listino per categoria -->
<div id="listino_cat3">
	<table border="0" cellpadding="0" cellspacing="0" width="100%"><tr><td class="box_titolo_sx">
		&nbsp;</td><td class="box_titolo">Prodotti</td><td class="box_titolo_dx">&nbsp;</td></tr></table><table width="100%" cellspacing="0" cellpadding="2" style="border-left:0px solid #d2dee9; border-right:0px solid #d2dee9"><tr valign="top"><td valign="top">
<%
IDvtipo2=clng("0" & request.querystring("IDvtipo2"))
'sql="SELECT tipo1, tipo2, tipo3, tipoarg FROM Tipolista ORDER BY tipo1, tipo2, tipo3"
sql="SELECT Tipo.IDTIPO, Tipo.TIPO, webtipo2.IDwebtipo2, webtipo2.tipo2, Tipo.IDAz FROM Tipo LEFT OUTER JOIN webtipo2 ON Tipo.IDTIPO = webtipo2.IDtipo WHERE (Tipo.IDAz = " & IDAz & ") ORDER BY Tipo.IDTIPO, webtipo2.IDwebtipo2"
rs.open sql,conn
xtipo1=""
xtipo2=""
xtipo3=""
xbcm=0
xhh=""
li1=0
li2=0
li3=0
do while not rs.EOF
	vtipo1=trim(rs("Tipo"))
	vtipo2=trim(rs("Tipo2"))
	
	if xtipo1<>vtipo1 then
		xtipo1=vtipo1
		if li3=1 then
			%>
			</div>
			<%
			li3=0
		end if
		if li2=1 then
			%>
			</div>
			<%
			li2=0
		end if
		if li1=1 then
			%>
			</div>
			<%
			li1=0
		end if
		%>
		<div class="l1" id="bcm<%response.write(right("000" & xbcm+1,3))%>">
		<div class="l1h" id="bcm<%response.write(right("000" & xbcm+2,3))%>"><%response.write(xtipo1)%></div>
		<%
		xbcm=xbcm+2
		li1=1
	end if
	if xtipo2<>vtipo2 then
		xtipo2=vtipo2
		if li3=1 then
			%>
			</div>
			<%
			li3=0
		end if
		if li2=1 then
			%>
			</div>
			<%
			li2=0
		end if
		
		%>
		<div class="l2" id="bcm<%response.write(right("000" & xbcm+1,3))%>" style="display:none;<% if IDvtipo2=rs("IDwebtipo2") then response.write("background-color: #afb602;") end if %>">
		<%
		li2=1
		xbcm=xbcm+1
		%>
		<div class="l2hlink" id="bcm<%response.write(right("000" & xbcm+1,3))%>"><a href="index.asp?IDvtipo2=<%response.write(rs("IDwebtipo2"))%>&expoqt=<% response.write(expoqt) %>"><%response.write(xtipo2)%></a></div>
		<%
		xbcm=xbcm+1
	end if
	rs.movenext
loop	
rs.close
%>				
</div></div></td></tr></table><table border="0" cellpadding="0" cellspacing="0" width="100%"><tr><td class="box_bottom_sx">
		&nbsp;</td><td class="box_bottom">&nbsp;</td><td class="box_bottom_dx">&nbsp;</td></tr></table></div><!-- listino_cat3 -->
<script type="text/javascript"> mybcm=leggiCookie('mybcm'); </script>
<%if login>0 and cint("0" & livello)>5 then%>
<a href="index.asp?expoqt=1">disponibili expo</a><br>
<%end if%>	
	<p>&nbsp;<a href="#"><img src="images/bt_occasioni.jpg" alt="occasioni - rientri" border="0"></a><br>
<!-- box categorie bottoni - END -->
</td></p>