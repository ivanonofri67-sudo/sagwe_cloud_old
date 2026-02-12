<!-- main column -->
<%

' ******* elementi rotazione
dim arcodice(4), arimage(4),arimagebrand(4), arschedatitolo(4), arschedamini(4),arbrand(4),arprice(4)

'sql="SELECT MAX(datainsenew) AS Mmax FROM weblis"
'rs.open sql,conn
'mmax=rs("Mmax")
'rs.close
'sql="SELECT weblis.IDweblis, weblis.codice, weblis.category, weblis.brand, weblis.description, weblis.stock, weblis.dataarrivo, "
'sql = sql & "weblis.family, weblis.price, weblis.pricepromo, weblis.rotation, weblis.vimage, weblis.vscheda, weblis.vschedatitolo, "
'sql = sql & "weblis.vschedamini, weblis.vsitoproduttore, weblis.vschedatecnica, brandima.imagebrand FROM weblis LEFT OUTER JOIN brandima ON weblis.brand = brandima.brand WHERE ((datainsenew = '" & mmax &"') AND (dataaggio = '" & datamaxx &"')) ORDER BY NEWID()"

sql="SELECT weblis.IDweblis, weblis.codice, weblis.category, weblis.brand, weblis.description, weblis.stock, weblis.dataarrivo, weblis.family, weblis.price, weblis.pricepromo, weblis.rotation, weblis.vimage, weblis.vscheda, weblis.vschedatitolo, "
sql = sql & "weblis.vschedamini, weblis.vsitoproduttore, weblis.vschedatecnica, brandima.imagebrand FROM weblis LEFT OUTER JOIN brandima ON weblis.brand = brandima.brand "
'sql = sql & "WHERE ((weblis.dataaggio = '27/10/2010') OR(weblis.forzatoattivo =1)) AND (NOT (weblis.vimage IS NULL)) AND (NOT (weblis.vimage = N'noimage160.gif')) ORDER BY weblis.rotation DESC, NEWID()"
sql = sql & "WHERE (weblis.dataaggio = '27/10/2010') AND (NOT (weblis.vimage IS NULL)) AND (NOT (weblis.vimage = N'noimage160.gif')) OR (weblis.forzatoattivo = 1) ORDER BY weblis.rotation DESC, weblis.forzatoattivo DESC, NEWID()"


sql="SELECT weblis.IDweblis,Elementi.ARTcodice, webmarca.linkmarca, Marca.Marca, Elementi.ELEMENTO, Listini.PREZZO, weblis.rotation FROM webmarca INNER JOIN Elementi INNER JOIN weblis ON Elementi.ARTcodice = weblis.ARTcodice INNER JOIN Marca ON Elementi.IDMarca = Marca.IDMarca ON webmarca.Marca = Marca.Marca INNER JOIN Listini ON Elementi.IDELEMENTO = Listini.IDELEMENTO WHERE (Elementi.IDAz = "& IDAz &") ORDER BY weblis.rotation DESC"

'response.write(sql)
rs.open sql,conn
frnum=0
do while (not rs.EOF) and (frnum<5)
	'aggscheda(trim(rs("codforni")))
	arcodice(frnum)=trim(rs("ARTcodice"))
	arimagebrand(frnum)="public/logobrand/" & trim(rs("linkmarca"))
	arbrand(frnum)=trim(rs("marca"))
	'if trim("" & rs("IDweblis"))="" then
	'	arimage(frnum)="noimage160.gif"
	'else
		arimage(frnum)="public/artimage/" & replace(replace(trim(rs("ARTcodice")),"/","_"),"\","_") & ".jpg"
	'end if
	arschedatitolo(frnum)=trim(rs("ELEMENTO"))
	arschedamini(frnum)=""
	arprice(frnum)=trim(rs("PREZZO"))
	rs.movenext
	frnum=frnum+1
loop
rs.close

%>
<script type="text/javascript">
numrot=1;
window.setTimeout("rotaauto()", 3000);

$(document).ready(function () {
	rotasel(1); 
	})

function rotaauto() {
xnumrot=numrot+1;
if (xnumrot>5) {xnumrot=1}
rotasel(xnumrot);
window.setTimeout("rotaauto()", 3000); 
}


function rotasel(numx) {
	//alert(numrot);
	//$("#rotazione"+numrot).css("display","none");
	//$("#rotazione"+numrot).animate({opacity: 0},function () {$("#rotazione"+numrot).css("display","none");});
	$("#rotazione"+numrot).fadeOut('slow');
	$("#tas_rot"+numrot).css("background","url('images/rotator_btBG.jpg') no-repeat 0px 0px");
	
	numrot=numx;
	//$("#rotazione"+numrot).css("display","block").animate({opacity: 1});;
	$("#rotazione"+numrot).fadeIn('slow');

	//$("#rotazione"+numrot).animate({opacity: 1});

	$("#tas_rot"+numrot).css("background","url('images/rotator_btBGlink.jpg') no-repeat 0px 0px");

}

</script>
<td id="main" valign="top">
<div style="position:relative; top: 8px;">
<div id="rotazionex" style="display:block ; position:absolute; width: 620px; height: 230px; background:url('images/rotator_boxBG.jpg') no-repeat 1px 1px"></div>

<%
controt=0
vdisplay="block"
do while controt<5
	controt=controt+1
	%>
<div id="rotazione<%response.write(controt)%>" style="display:<% response.write(vdisplay) %> ; position:absolute; width: 620px; height: 230px; background:url('images/rotator_boxBG.jpg') no-repeat 1px 1px">
<div class="tagprod" style="position:absolute;left: 4px; top: 4px;z-index: 2;"><img src="images/rotator_tag_new.png" alt="new" /></div>
<div class="imgprodotto" style="position:absolute; top: 8px; left:8px; width: 160px; height: 160px;"><a href="index.asp?schedaArt=<%response.write(arcodice(controt-1))%>"><img src="<%response.write(arimage(controt-1)) %>" alt="Scheda Prodotto <%response.write(arcodice(controt-1)) %>" width="160" height="160" border="0"></a></div>
<% if arimagebrand(controt-1)="" then  %>
	<div class="imgbrand" style="position:absolute; top: 18px; left:190px; width: 96px; font-size:18px; color:#000000"><b><%response.write(arbrand(controt-1)) %></b></div>
<%else%>
	<div class="imgbrand" style="position:absolute; top: 18px; left:190px; width: 96px; height:27px ; text-align: center" ><img src="<%response.write(arimagebrand(controt-1)) %>" alt="<%response.write(arbrand(controt-1)) %>" border="0" style="display: inline"></div>
<%end if%>
<div class="tito_text" style="position:absolute; top: 56px; left:191px; width: 420px;  font-size:25px; color:#000000"><%response.write(arschedatitolo(controt-1)) %></div>
<div class="tito_text" style="position:absolute; top: 55px; left:190px; width: 420px;  font-size:25px; color:#FFFF00"><%response.write(arschedatitolo(controt-1)) %></div>
<div class="price" style="position:absolute; top:151px; left:201px;font-size:25px; color:#000000;  white-space: nowrap;font-family: Cooper Std Black;"><%response.write(priceForm(arprice(controt-1)))%></div>
<div class="price" style="position:absolute; top:150px; left:200px;font-size:25px; color:#FFFF00;  white-space: nowrap;font-family: Cooper Std Black;"><%response.write(priceForm(arprice(controt-1)))%></div>
<div class="scheda_rot" style="position:absolute; top:143px; left:400px;"><a href="index.asp?schedaArt=<%response.write(arcodice(controt-1))%>"><img src="images/rotator_scheda.jpg" alt="scheda" /></a></div>
<div class="chart_rot" style="position:absolute; top:143px; left:490px;"><a href="index.asp?basketArt=<%response.write(arcodice(controt-1))%>&selebasket=1"><img src="images/rotator_carrello.jpg" alt="acquista" /></a></div>	     
</div>

	<%
	vdisplay="none"
loop	
%>



<div id="tas_rot" style="position:absolute; top: 193px; width: 620px; height: 37px; ">
<div id="tas_rot1" style="position:absolute; top: 0px; left:0px; width: 124px; height: 37px; background:url('images/rotator_btBG.jpg') no-repeat 0px 0px; cursor:pointer" onclick="rotasel(1)">
<div style="position:absolute; top: 13px; left:1px; width: 124px; text-align: center;  font-size:12px; color:#000000;"><%response.write(left(arcodice(0),18)) %></div>
<div style="position:absolute; top: 12px; left:0px; width: 124px; text-align: center;  font-size:12px; color:#FFFF00;"><%response.write(left(arcodice(0),18)) %></div>
</div>
<div id="tas_rot2" style="position:absolute; top: 0px; left:124px; width: 124px; height: 37px; background:url('images/rotator_btBG.jpg') no-repeat 0px 0px; cursor:pointer" onclick="rotasel(2)">
<div style="position:absolute; top: 13px; left:1px; width: 124px; text-align: center;  font-size:12px; color:#000000;"><%response.write(left(arcodice(1),18)) %></div>
<div style="position:absolute; top: 12px; left:0px; width: 124px; text-align: center;  font-size:12px; color:#FFFF00;"><%response.write(left(arcodice(1),18)) %></div>
</div>
<div id="tas_rot3" style="position:absolute; top: 0px; left:248px; width: 124px; height: 37px; background:url('images/rotator_btBG.jpg') no-repeat 0px 0px; cursor:pointer" onclick="rotasel(3)">
<div style="position:absolute; top: 13px; left:1px; width: 124px; text-align: center;  font-size:12px; color:#000000;"><%response.write(left(arcodice(2),18)) %></div>
<div style="position:absolute; top: 12px; left:0px; width: 124px; text-align: center;  font-size:12px; color:#FFFF00;"><%response.write(left(arcodice(2),18)) %></div>
</div>
<div id="tas_rot4" style="position:absolute; top: 0px; left:372px; width: 124px; height: 37px; background:url('images/rotator_btBG.jpg') no-repeat 0px 0px; cursor:pointer" onclick="rotasel(4)">
<div style="position:absolute; top: 13px; left:1px; width: 124px; text-align: center;  font-size:12px; color:#000000;"><%response.write(left(arcodice(3),18)) %></div>
<div style="position:absolute; top: 12px; left:0px; width: 124px; text-align: center;  font-size:12px; color:#FFFF00;"><%response.write(left(arcodice(3),18)) %></div>
</div>
<div id="tas_rot5" style="position:absolute; top: 0px; left:496px; width: 124px; height: 37px; background:url('images/rotator_btBG.jpg') no-repeat 0px 0px; cursor:pointer" onclick="rotasel(5)">
<div style="position:absolute; top: 13px; left:1px; width: 124px; text-align: center;  font-size:12px; color:#000000;"><%response.write(left(arcodice(4),18)) %></div>
<div style="position:absolute; top: 12px; left:0px; width: 124px; text-align: center;  font-size:12px; color:#FFFF00;"><%response.write(left(arcodice(4),18)) %></div>
</div>
</div>



</div>

</td>
<!-- main column - end -->