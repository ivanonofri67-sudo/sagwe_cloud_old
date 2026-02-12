<!doctype html>
<html>
<head>
	<link rel="stylesheet" type="text/css" href="css/style2012.css">

<script src="http://code.jquery.com/jquery-latest.js"></script>
 
</head>
<script language=javascript>
function formattanum(numero) {
	var s='' + (numero);
	s = s.split('.');
	if (s[0].length > 3) {
		s[0] = s[0].replace(/\B(?=(?:\d{3})+(?!\d))/g, '.');
	};
	if ((s[1] || '').length < 2) {
		s[1] = s[1] || '';
		s[1] += new Array(2 - s[1].length + 1).join('0');
	};
	return s.join(','); 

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

vdataini=request.querystring("dataini")
vdatafine=request.querystring("datafine")
vtipousc=cint("0" & request.querystring("vtipousc"))
vord=cint("0" & request.querystring("vord"))
txtgraph=""
%>
<input type="hidden" name="vord" size="15" value="<%response.write(vord)%>">
<div id="grid_daav" style="position:absolute; top:0px; left:0px; width: 400px; height: 450px">	
<div style="position:absolute; top:0px; left:0px; width: 400px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">Uscite</div>


<%if vtipousc=1 then%>
<div style="position:absolute; top:20px; left:0px; width:400px; height: 20px;background-color: #cccccc;">
	<div style="position:absolute; top:0px; left:0px; width: 254px; height: 15px; border: 1px solid #666666; color:#000000;">
		<div style="position:absolute; top:-7px; left:0px; width: 254px;"><p align="center">Gruppo Genere</p></div>
		<div style="position:absolute; top:2px; left:65px; width: 10px; height: 10px;"><img border="0" src="images/tasfreDW<%if vord=1 then response.write("ver") end if%>.gif" style="cursor:pointer" onclick="$('#vord2', parent.document).val('1'); location='INconsolerepbilanciFR2.asp?dataini=<% response.write(vdataini)%>&datafine=<% response.write(vdatafine)%>&vtipousc=<% response.write(vtipousc)%>&vord=1'" width="10" height="10"></div>
		<div style="position:absolute; top:2px; left:175px; width: 10px; height: 10px;"><img border="0" src="images/tasfreUP<%if vord=2 then response.write("ver") end if%>.gif" style="cursor:pointer" onclick="$('#vord2', parent.document).val('2'); location='INconsolerepbilanciFR2.asp?dataini=<% response.write(vdataini)%>&datafine=<% response.write(vdatafine)%>&vtipousc=<% response.write(vtipousc)%>&vord=2'" width="10" height="10"></div>
	</div>
	<div style="position:absolute; top:0px; left:255px; width: 63px; height: 15px; border: 1px solid #666666; color:#000000;">
		<div style="position:absolute; top:-7px; left:0px; width: 63px;"><p align="center">Impon</p></div>
		<div style="position:absolute; top:2px; left:0px; width: 10px; height: 10px;"><img border="0" src="images/tasfreDW<%if vord=3 then response.write("ver") end if%>.gif" style="cursor:pointer" onclick="$('#vord2', parent.document).val('3'); location='INconsolerepbilanciFR2.asp?dataini=<% response.write(vdataini)%>&datafine=<% response.write(vdatafine)%>&vtipousc=<% response.write(vtipousc)%>&vord=3'" width="10" height="10"></div>
		<div style="position:absolute; top:2px; left:51px; width: 10px; height: 10px;"><img border="0" src="images/tasfreUP<%if vord=4 then response.write("ver") end if%>.gif" style="cursor:pointer" onclick="$('#vord2', parent.document).val('4'); location='INconsolerepbilanciFR2.asp?dataini=<% response.write(vdataini)%>&datafine=<% response.write(vdatafine)%>&vtipousc=<% response.write(vtipousc)%>&vord=4'" width="10" height="10"></div>
	</div>
	<div style="position:absolute; top:0px; left:320px; width: 63px; height: 15px; border: 1px solid #666666; color:#000000;">
		<div style="position:absolute; top:-7px; left:0px; width: 63px; height:13px"><p align="center">ivato</p></div>
		<div style="position:absolute; top:2px; left:0px; width: 10px; height: 10px;"><img border="0" src="images/tasfreDW<%if vord=5 then response.write("ver") end if%>.gif" style="cursor:pointer" onclick="$('#vord2', parent.document).val('5'); location='INconsolerepbilanciFR2.asp?dataini=<% response.write(vdataini)%>&datafine=<% response.write(vdatafine)%>&vtipousc=<% response.write(vtipousc)%>&vord=5'" width="10" height="10"></div>
		<div style="position:absolute; top:2px; left:51px; width: 10px; height: 10px;"><img border="0" src="images/tasfreUP<%if vord=6 then response.write("ver") end if%>.gif" style="cursor:pointer" onclick="$('#vord2', parent.document).val('6'); location='INconsolerepbilanciFR2.asp?dataini=<% response.write(vdataini)%>&datafine=<% response.write(vdatafine)%>&vtipousc=<% response.write(vtipousc)%>&vord=6'" width="10" height="10"></div>
	</div>
</div>
<div id="grid_tabdaav" style="position:absolute; overflow: auto; top:40px; left:0px; width: 400px; height: 450px;">
	<table border="1" width="385" id="table1" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#000000; border-left-style:solid; border-bottom-style:solid; padding-left:1px; padding-right:1px">
	<%
	sql="SELECT FatGenere.IdFatGenere, FatGenere.Genere, SUM(Fatture.Impnoiv) AS SImpnoiv, SUM(Fatture.Importo) AS SImporto FROM Fatture LEFT OUTER JOIN FatGenere ON Fatture.Genere = FatGenere.IdFatGenere WHERE (Fatture.IDAz = " & IDAz & ") "

	if vdataini<>"" then
		sql = sql & "AND ((Fatture.Data) Between '" & DateForSQL(vdataini) & "' And '" & DateForSQL(vdatafine) & "') "
	end if	
	sql = sql & "GROUP BY FatGenere.IdFatGenere, FatGenere.Genere "
	if vord=1 then
		sql = sql & " Order By FatGenere.Genere"
	end if
	if vord=2 then
		sql = sql & " Order By FatGenere.Genere DESC"
	end if
	if vord=3 then
		sql = sql & " Order By SUM(Fatture.Impnoiv)"
	end if
	if vord=4 then
		sql = sql & " Order By SUM(Fatture.Impnoiv) DESC"
	end if
	if vord=5 then
		sql = sql & " Order By SUM(Fatture.Importo)"
	end if
	if vord=6 then
		sql = sql & " Order By SUM(Fatture.Importo) DESC"
	end if
	vTot1=0
	vTot2=0
	txtgraphval=""
	txtgraphnome=""
	UPtxtgraphval=0
  	'response.write(sql)
  	rs.open sql,conn
  	rigg=0
	do while not rs.EOF

   		%>
		<tr class="rig_mini" <%	response.write("id=""ma" & rigg & """ ")%> >
  			<a  href="#">
  			<td width="240" style="font-family: arial; font-size: 10px;text-align:left; "><% response.write(rs("Genere")) %></td>
  			<td width="60" style="font-family: arial; font-size: 10px;text-align:right; "><% response.write(formatnumber(csng(rs("SImpnoiv")),2)) %></td>
  			<td width="60" style="font-family: arial; font-size: 10px;text-align:right; "><% response.write(formatnumber(csng(rs("SImporto")),2)) %></td>
			</a>
      	</tr>
      	<%
      	rigg=rigg+1
      	
	  	vTot1=vTot1 + csng(rs("SImpnoiv"))
	  	vTot2=vTot2 + csng(rs("SImporto"))
	  	if rigg>9 then
			if rigg=10 then
				txtgraphnome=txtgraphnome & "|Altri"
			end if
			UPtxtgraphval=UPtxtgraphval+csng(rs("SImporto"))
		else
	  		if len(txtgraphval)>0 then
	  			txtgraphval=txtgraphval & "/"
			  	txtgraphnome=txtgraphnome & "|"
	  		end if
	  		txtgraphval=txtgraphval & csng(rs("SImporto"))
	  		txtgraphnome=txtgraphnome & replace(trim(rs("Genere"))," ","")
	  	end if
      	rs.movenext
	loop
	rs.close
	if rigg>9 then
		txtgraphval=txtgraphval &"/" & UPtxtgraphval
	end if
	artxtgraphval=split(txtgraphval,"/")
  	arcolo=split("ffff00,ff0000,0090ff,1db000,373737,db4aff,31a142,bc424b,ffcc00,66ff66",",")
	txtgraphval=""
	txtarcolo=""
	for tt=0 to rigg-1
	  	if len(txtgraphval)>0 then
	  		txtgraphval=txtgraphval & ","
		  	txtarcolo=txtarcolo & ","
	  	end if
		txtgraphval=txtgraphval & replace(int((artxtgraphval(tt)*100/vTot2)*100)/100,",",".")
	  	txtarcolo=txtarcolo & arcolo(tt)
	next
	
 	if len(txtgraphval)>0 then
		txtgraph="<img src=""http://chart.googleapis.com/chart?chs=380x110&chf=c,lg,-45,FFE7C6,0,76A4FB,0.75&chd=t:" & txtgraphval & "&cht=p3&chco=" & txtarcolo & "&chl=" & txtgraphnome & """ alt=""Riepilogo"" />"
	end if
	
	
	%>
	</table>
</div>
	<%
end if
if vtipousc=2 then
	%>
<div style="position:absolute; top:20px; left:0px; width:400px; height: 20px;background-color: #cccccc;">
	<div style="position:absolute; top:0px; left:0px; width: 55px; height: 15px; border: 1px solid #666666; color:#000000;">
		<div style="position:absolute; top:-7px; left:0px; width: 55px;"><p align="center">Data</p></div>
		<div style="position:absolute; top:2px; left:0px; width: 10px; height: 10px;"><img border="0" src="images/tasfreDW<%if vord=1 then response.write("ver") end if%>.gif" style="cursor:pointer" onclick="$('#vord2', parent.document).val('1'); location='INconsolerepbilanciFR2.asp?dataini=<% response.write(vdataini)%>&datafine=<% response.write(vdatafine)%>&vtipousc=<% response.write(vtipousc)%>&vord=1'" width="10" height="10"></div>
		<div style="position:absolute; top:2px; left:41px; width: 10px; height: 10px;"><img border="0" src="images/tasfreUP<%if vord=2 then response.write("ver") end if%>.gif" style="cursor:pointer" onclick="$('#vord2', parent.document).val('2'); location='INconsolerepbilanciFR2.asp?dataini=<% response.write(vdataini)%>&datafine=<% response.write(vdatafine)%>&vtipousc=<% response.write(vtipousc)%>&vord=2'" width="10" height="10"></div>
	</div>
	<div style="position:absolute; top:0px; left:56px; width: 200px; height: 15px; border: 1px solid #666666; color:#000000;">
		<div style="position:absolute; top:-7px; left:0px; width: 200px;"><p align="center">Descrizione</p></div>
		<div style="position:absolute; top:2px; left:50px; width: 10px; height: 10px;"><img border="0" src="images/tasfreDW<%if vord=3 then response.write("ver") end if%>.gif" style="cursor:pointer" onclick="$('#vord2', parent.document).val('3'); location='INconsolerepbilanciFR2.asp?dataini=<% response.write(vdataini)%>&datafine=<% response.write(vdatafine)%>&vtipousc=<% response.write(vtipousc)%>&vord=3'" width="10" height="10"></div>
		<div style="position:absolute; top:2px; left:140px; width: 10px; height: 10px;"><img border="0" src="images/tasfreUP<%if vord=4 then response.write("ver") end if%>.gif" style="cursor:pointer" onclick="$('#vord2', parent.document).val('4'); location='INconsolerepbilanciFR2.asp?dataini=<% response.write(vdataini)%>&datafine=<% response.write(vdatafine)%>&vtipousc=<% response.write(vtipousc)%>&vord=4'" width="10" height="10"></div>
	</div>
	<div style="position:absolute; top:0px; left:256px; width: 63px; height: 15px; border: 1px solid #666666; color:#000000;">
		<div style="position:absolute; top:-7px; left:0px; width: 63px;"><p align="center">Impon.</p></div>
		<div style="position:absolute; top:2px; left:0px; width: 10px; height: 10px;"><img border="0" src="images/tasfreDW<%if vord=5 then response.write("ver") end if%>.gif" style="cursor:pointer" onclick="$('#vord2', parent.document).val('5'); location='INconsolerepbilanciFR2.asp?dataini=<% response.write(vdataini)%>&datafine=<% response.write(vdatafine)%>&vtipousc=<% response.write(vtipousc)%>&vord=5'" width="10" height="10"></div>
		<div style="position:absolute; top:2px; left:52px; width: 10px; height: 10px;"><img border="0" src="images/tasfreUP<%if vord=6 then response.write("ver") end if%>.gif" style="cursor:pointer" onclick="$('#vord2', parent.document).val('6'); location='INconsolerepbilanciFR2.asp?dataini=<% response.write(vdataini)%>&datafine=<% response.write(vdatafine)%>&vtipousc=<% response.write(vtipousc)%>&vord=6'" width="10" height="10"></div>
	</div>
	<div style="position:absolute; top:0px; left:320px; width: 62px; height: 15px; border: 1px solid #666666; color:#000000;">
		<div style="position:absolute; top:-7px; left:0px; width: 62px;"><p align="center">ivato</p></div>
		<div style="position:absolute; top:2px; left:0px; width: 10px; height: 10px;"><img border="0" src="images/tasfreDW<%if vord=7 then response.write("ver") end if%>.gif" style="cursor:pointer" onclick="$('#vord2', parent.document).val('7'); location='INconsolerepbilanciFR2.asp?dataini=<% response.write(vdataini)%>&datafine=<% response.write(vdatafine)%>&vtipousc=<% response.write(vtipousc)%>&vord=7'" width="10" height="10"></div>
		<div style="position:absolute; top:2px; left:51px; width: 10px; height: 10px;"><img border="0" src="images/tasfreUP<%if vord=8 then response.write("ver") end if%>.gif" style="cursor:pointer" onclick="$('#vord2', parent.document).val('8'); location='INconsolerepbilanciFR2.asp?dataini=<% response.write(vdataini)%>&datafine=<% response.write(vdatafine)%>&vtipousc=<% response.write(vtipousc)%>&vord=8'" width="10" height="10"></div>
	</div>
</div>
<div id="grid_tabdaav" style="position:absolute; overflow: auto; top:40px; left:0px; width: 400px; height: 450px;">
	<table border="1" width="385" id="table1" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#000000; border-left-style:solid; border-bottom-style:solid; padding-left:1px; padding-right:1px">
	<%
	sql = "SELECT Fatture.IDMastro, Fatture.Data, Fatture.NumeroFat, Ditte.Ditta, Ditte.IDDitta, Fatture.Impnoiv, Fatture.Importo, Fatture.Descrizione, Fatture.Mark, Fatture.Genere FROM Fatture INNER JOIN Ditte ON Fatture.IDDitta = Ditte.IDDitta  WHERE (Fatture.IDAz = " & IDAz & ") "
	if vdataini<>"" then
		sql = sql & " AND (Fatture.Data Between '" & DateForSQL(vdataini) & "' And '" & DateForSQL(vdatafine) & "') " 
	end if	
	if vord=1 then
		sql = sql & " Order By Fatture.Data"
	end if
	if vord=2 then
		sql = sql & " Order By Fatture.Data DESC"
	end if
	if vord=3 then
		sql = sql & " Order By Ditte.Ditta, Fatture.Data"
	end if
	if vord=4 then
		sql = sql & " Order By Ditte.Ditta, Fatture.Data DESC"
	end if
	if vord=5 then
		sql = sql & " Order By Fatture.Impnoiv"
	end if
	if vord=6 then
		sql = sql & " Order By Fatture.Impnoiv DESC"
	end if
	if vord=7 then
		sql = sql & " Order By Fatture.Importo"
	end if
	if vord=8 then
		sql = sql & " Order By Fatture.Importo DESC"
	end if
	vTot1=0
	vTot2=0
	
  	'response.write(sql)
  	rs.open sql,conn
  	rigg=0
	do while not rs.EOF
	
   		%>
		<tr class="rig_mini" <%	response.write("id=""ma" & rigg & """ ")%> >
  			<a  href="#">
  			<td width="50" style="font-family: arial; font-size: 10px;text-align:left;"><% response.write(rs("Data"))%></td>
  			<td width="190" style="font-family: arial; font-size: 10px;text-align:left; "><% response.write("Fat.: " & rs("Ditta") & " n°" & rs("NumeroFat")) %></td>
  			<td width="60" style="font-family: arial; font-size: 10px;text-align:right; "><% response.write(formatnumber(csng(rs("Impnoiv")),2)) %></td>
  			<td width="60" style="font-family: arial; font-size: 10px;text-align:right; "><% response.write(formatnumber(csng(rs("Importo")),2)) %></td>
			</a>
      	</tr>
      	<%
      	rigg=rigg+1
	  	vTot1=vTot1 + csng(rs("Impnoiv"))
	  	vTot2=vTot2 + csng(rs("Importo"))
      	rs.movenext
	loop
	rs.close
	
	sql="SELECT SUM(Fatture.Impnoiv) AS SImporto, Ditte.IDDitta, Ditte.Ditta FROM Fatture INNER JOIN Ditte ON Fatture.IDDitta = Ditte.IDDitta WHERE (Ditte.IDAz = " & IDAz & ") "
	
	if vdataini<>"" then
		sql = sql & " AND (Fatture.Data Between '" & DateForSQL(vdataini) & "' And '" & DateForSQL(vdatafine) & "') " 
	end if	
	sql = sql & "GROUP BY Ditte.IDDitta, Ditte.Ditta"
	'response.write(sql)
  	rs.open sql,conn
	txtgraphval=""
	txtgraphnome=""
	UPtxtgraphval=0
	vTotrep=0
	rigg=0
	do while not rs.EOF
	  	vTotrep=vTotrep + csng(rs("SImporto"))
      	rigg=rigg+1
	  	if rigg>9 then
			if rigg=10 then
				txtgraphnome=txtgraphnome & "|Altri"
			end if
			UPtxtgraphval=UPtxtgraphval+csng(rs("SImporto"))
		else
		  	if len(txtgraphval)>0 then
		  		txtgraphval=txtgraphval & "/"
			  	txtgraphnome=txtgraphnome & "|"
		  	end if
		  	txtgraphval=txtgraphval & csng(rs("SImporto"))
		  	txtgraphnome=txtgraphnome & trim(rs("Ditta"))
		end if
      	rs.movenext
	loop
	rs.close
	if rigg>9 then
		txtgraphval=txtgraphval &"/" & UPtxtgraphval
	end if
'response.write("argraphval :" & txtgraphval)
	artxtgraphval=split(txtgraphval,"/")
  	arcolo=split("ffff00,ff0000,0090ff,1db000,373737,db4aff,31a142,bc424b,ffcc00,66ff66",",")
	txtgraphval=""
	txtarcolo=""
	for tt=0 to rigg-1
	  	if len(txtgraphval)>0 then
	  		txtgraphval=txtgraphval & ","
		  	txtarcolo=txtarcolo & ","
	  	end if
		txtgraphval=txtgraphval & replace(int((artxtgraphval(tt)*100/vTotrep)*100)/100,",",".")
	  	txtarcolo=txtarcolo & arcolo(tt)
	next
'response.write("argraphval :" & txtarcolo)
 	if len(txtgraphval)>0 then
		'txtgraph="<img src=""http://chart.apis.google.com/chart?chs=380x110&chf=c,lg,-45,FFE7C6,0,76A4FB,0.75&chd=t:" & txtgraphval & "&cht=p3&chco=" & txtarcolo & "&chl=" & txtgraphnome & """ alt=""Riepilogo"" />"
		txtgraph="<img src=""http://chart.googleapis.com/chart?chs=380x160&chf=c,lg,-45,FFE7C6,0,76A4FB,0.75&chd=t:" & txtgraphval & "&cht=p3&chco=" & txtarcolo & "&chl=" & replace(txtgraphnome,"  ","_") & """ alt=""Riepilogo"" />"
	end if
	
	
	%>
	</table>
</div>
<%end if%>

</div>
<script language=javascript>
$('#vrepuscnoiva', parent.document).val(<%response.write(replace(vTot1,",","."))%>); 
$('#vrepusc', parent.document).val(<%response.write(replace(vTot2,",","."))%>); 
//bilancinototali(); 
var reptotnoivaent=$('#vrepentnoiva', parent.document).val()
var reptotent=$('#vrepent', parent.document).val()
var reptotnoivausc=$('#vrepuscnoiva', parent.document).val()
var reptotusc=$('#vrepusc', parent.document).val()
var reptotmaga=$('#vrepmaga', parent.document).val()

$('#reptotnoivaent', parent.document).html(formattanum(reptotnoivaent))
$('#reptotnoivausc', parent.document).html(formattanum(reptotnoivausc))
$('#reptotnoivatot', parent.document).html(formattanum(Math.round((reptotnoivaent-reptotnoivausc)*100)/100))
$('#reptotnoivamaga', parent.document).html(formattanum(reptotmaga))
if(reptotmaga>0 && reptotnoivaent>0 && reptotnoivausc>0){
$('#reptotnoivasaldo', parent.document).html(formattanum(Math.round((reptotmaga+reptotnoivaent-reptotnoivausc)*100)/100))
};
var xreptotivaent=Math.round((reptotent-reptotnoivaent)*100)/100;
var xreptotivausc=Math.round((reptotusc-reptotnoivausc)*100)/100

$('#reptotivaent', parent.document).html(formattanum(xreptotivaent))
$('#reptotivausc', parent.document).html(formattanum(xreptotivausc))
$('#reptotivatot', parent.document).html(formattanum(Math.round((xreptotivaent-xreptotivausc)*100)/100))
$('#reptotivamaga', parent.document).html(formattanum(Math.round((reptotmaga*0.21)*100)/100))
$('#reptotivasaldo', parent.document).html(formattanum(Math.round((xreptotivaent-xreptotivausc+(reptotmaga*0.21))*100)/100))

$('#reptotent', parent.document).html(formattanum(reptotent))
$('#reptotusc', parent.document).html(formattanum(reptotusc))
$('#reptottot', parent.document).html(formattanum(Math.round((reptotent-reptotusc)*100)/100))
$('#reptotmaga', parent.document).html(formattanum(Math.round((reptotmaga*1.21)*100)/100))
$('#reptotsaldo', parent.document).html(formattanum(Math.round((reptotent-reptotusc+(reptotmaga*1.21))*100)/100))

$('#repgraph2', parent.document).html('<%response.write(txtgraph)%>');

</script>




</body>

</html>
