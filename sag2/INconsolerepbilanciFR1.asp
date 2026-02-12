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
vtipoent=cint("0" & request.querystring("vtipoent"))
vord=cint("0" & request.querystring("vord"))

%>
<div id="grid_daav" style="position:absolute; top:0px; left:0px; width: 400px; height: 450px">	
<div style="position:absolute; top:0px; left:0px; width: 400px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">Entrate</div>
	

<div style="position:absolute; top:20px; left:0px; width: 400px; height: 20px;background-color: #cccccc;">
	<div style="position:absolute; top:0px; left:0px; width: 55px; height: 15px; border: 1px solid #666666; color:#000000;">
		<div style="position:absolute; top:-7px; left:10px; width: 33px;"><p align="center">Data</p></div>
		<div style="position:absolute; top:2px; left:0px; width: 10px; height: 10px;"><img border="0" src="images/tasfreDW<%if vord=1 then response.write("ver") end if%>.gif" style="cursor:pointer" onclick="$('#vord1', parent.document).val('1'); location='INconsolerepbilanciFR1.asp?dataini=<% response.write(vdataini)%>&datafine=<% response.write(vdatafine)%>&vtipoent=<% response.write(vtipoent)%>&vord=1'" width="10" height="10"></div>
		<div style="position:absolute; top:2px; left:42px; width: 10px; height: 10px;"><img border="0" src="images/tasfreUP<%if vord=2 then response.write("ver") end if%>.gif" style="cursor:pointer" onclick="$('#vord1', parent.document).val('2'); location='INconsolerepbilanciFR1.asp?dataini=<% response.write(vdataini)%>&datafine=<% response.write(vdatafine)%>&vtipoent=<% response.write(vtipoent)%>&vord=2'" width="10" height="10"></div>
	</div>
	<div style="position:absolute; top:0px; left:57px; width: 263px; height: 15px; border: 1px solid #666666; color:#000000;">
		<div style="position:absolute; top:-7px; left:0px; width: 263px;"><p align="center">Descrizione</p></div>
		<div style="position:absolute; top:2px; left:80px; width: 10px; height: 10px;"><img border="0" src="images/tasfreDW<%if vord=3 then response.write("ver") end if%>.gif" style="cursor:pointer" onclick="$('#vord1', parent.document).val('3'); location='INconsolerepbilanciFR1.asp?dataini=<% response.write(vdataini)%>&datafine=<% response.write(vdatafine)%>&vtipoent=<% response.write(vtipoent)%>&vord=3'" width="10" height="10"></div>
		<div style="position:absolute; top:2px; left:170px; width: 10px; height: 10px;"><img border="0" src="images/tasfreUP<%if vord=4 then response.write("ver") end if%>.gif" style="cursor:pointer" onclick="$('#vord1', parent.document).val('4'); location='INconsolerepbilanciFR1.asp?dataini=<% response.write(vdataini)%>&datafine=<% response.write(vdatafine)%>&vtipoent=<% response.write(vtipoent)%>&vord=4'" width="10" height="10"></div>
	</div>
	<div style="position:absolute; top:0px; left:322px; width: 63px; height: 15px; border: 1px solid #666666; color:#000000;">
		<div style="position:absolute; top:-7px; left:0px; width: 63px;"><p align="center">Impor.</p></div>
		<div style="position:absolute; top:2px; left:0px; width: 10px; height: 10px;"><img border="0" src="images/tasfreDW<%if vord=5 then response.write("ver") end if%>.gif" style="cursor:pointer" onclick="$('#vord1', parent.document).val('5'); location='INconsolerepbilanciFR1.asp?dataini=<% response.write(vdataini)%>&datafine=<% response.write(vdatafine)%>&vtipoent=<% response.write(vtipoent)%>&vord=5'" width="10" height="10"></div>
		<div style="position:absolute; top:2px; left:52px; width: 10px; height: 10px;"><img border="0" src="images/tasfreUP<%if vord=6 then response.write("ver") end if%>.gif" style="cursor:pointer" onclick="$('#vord1', parent.document).val('6'); location='INconsolerepbilanciFR1.asp?dataini=<% response.write(vdataini)%>&datafine=<% response.write(vdatafine)%>&vtipoent=<% response.write(vtipoent)%>&vord=6'" width="10" height="10"></div>
	</div>
</div>
<div id="grid_tabdaav" style="position:absolute; overflow: auto; top:40px; left:0px; width: 400px; height: 410px;">
	<table border="1" width="385" id="table1" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#000000; border-left-style:solid; border-bottom-style:solid; padding-left:1px; padding-right:1px">
	<%
	'sql="SELECT Scheda.IdRiga, Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.Rivendi, Scheda.Data, Scheda.Operazione, Scheda.impnoiv, Scheda.Dare, Scheda.[Note Ordine], Scheda.Numero, Anagrafico.IDClienti FROM Scheda INNER JOIN Anagrafico ON Scheda.IDCliente = Anagrafico.IDClienti "
if vtipoent=1 then
	sql="SELECT SUM(Scheda.impnoiv) AS Simpnoiv, SUM(Scheda.Dare) AS Sdare, MONTH(Scheda.Data) AS mese, YEAR(Scheda.Data) AS anno FROM Scheda INNER JOIN Anagrafico ON Scheda.IDCliente = Anagrafico.IDClienti WHERE  (Anagrafico.IDAz = " & IDAz & ") "
	if vdataini<>"" then
		sql = sql & "AND ((Scheda.Data) Between '" & DateForSQL(vdataini) & "' And '" & DateForSQL(vdatafine) & "') "
	end if	
	sql = sql & "GROUP BY MONTH(Scheda.Data), YEAR(Scheda.Data)"
	if vord=1 then
		sql = sql & " Order By anno, mese"
	end if
	if vord=2 then
		sql = sql & " Order By anno, mese DESC"
	end if
	if vord=3 then
		sql = sql & " Order By anno, mese"
	end if
	if vord=4 then
		sql = sql & " Order By anno, mese DESC"
	end if
	if vord=5 then
		sql = sql & " Order By Sdare"
	end if
	if vord=6 then
		sql = sql & " Order By Sdare DESC"
	end if
end if
if vtipoent=2 then
	sql="SELECT  SUM(Scheda.impnoiv) AS Simpnoiv, SUM(Scheda.Dare) AS Sdare, { fn WEEK(Scheda.Data) } AS week, YEAR(Scheda.Data) AS anno FROM  Scheda INNER JOIN Anagrafico ON Scheda.IDCliente = Anagrafico.IDClienti WHERE (Anagrafico.IDAz = " & IDAz & ") "
	if vdataini<>"" then
		sql = sql & "AND ((Scheda.Data) Between '" & DateForSQL(vdataini) & "' And '" & DateForSQL(vdatafine) & "') "
	end if	
	sql = sql & "GROUP BY { fn WEEK(Scheda.Data) }, YEAR(Scheda.Data) "
	if vord=1 then
		sql = sql & " Order By anno, week"
	end if
	if vord=2 then
		sql = sql & " Order By anno, week DESC"
	end if
	if vord=3 then
		sql = sql & " Order By anno, week"
	end if
	if vord=4 then
		sql = sql & " Order By anno, week DESC"
	end if
	if vord=5 then
		sql = sql & " Order By Sdare"
	end if
	if vord=6 then
		sql = sql & " Order By Sdare DESC"
	end if
end if
if vtipoent=3 then
	sql="SELECT Scheda.Data, SUM(Scheda.impnoiv) AS Simpnoiv, SUM(Scheda.Dare) AS Sdare FROM Scheda INNER JOIN Anagrafico ON Scheda.IDCliente = Anagrafico.IDClienti WHERE (Anagrafico.IDAz = " & IDAz & ") GROUP BY Scheda.Data "
	if vdataini<>"" then
		sql = sql & "HAVING ((Scheda.Data) Between '" & DateForSQL(vdataini) & "' And '" & DateForSQL(vdatafine) & "') "
	end if	
	if vord=1 then
		sql = sql & " Order By Scheda.Data"
	end if
	if vord=2 then
		sql = sql & " Order By Scheda.Data DESC"
	end if
	if vord=3 then
		sql = sql & " Order By Scheda.Data"
	end if
	if vord=4 then
		sql = sql & " Order By Scheda.Data DESC"
	end if
	if vord=5 then
		sql = sql & " Order By Sdare"
	end if
	if vord=6 then
		sql = sql & " Order By Sdare DESC"
	end if
end if
if vtipoent=4 then
	sql="SELECT Scheda.IdRiga, Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.Rivendi, Scheda.Data, Scheda.impnoiv, Scheda.Dare, Anagrafico.IDClienti FROM Scheda INNER JOIN Anagrafico ON Scheda.IDCliente = Anagrafico.IDClienti "
	if vdataini<>"" then
		sql = sql & "WHERE ((Scheda.Data) Between '" & DateForSQL(vdataini) & "' And '" & DateForSQL(vdatafine) & "') "
	end if	
	if vord=1 then
		sql = sql & " Order By Scheda.Data"
	end if
	if vord=2 then
		sql = sql & " Order By Scheda.Data DESC"
	end if
	if vord=3 then
		sql = sql & " Order By Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.Rivendi, Scheda.Data"
	end if
	if vord=4 then
		sql = sql & " Order By Anagrafico.Cognome, Anagrafico.Nome, Anagrafico.Rivendi, Scheda.Data DESC"
	end if
	if vord=5 then
		sql = sql & " Order By Scheda.Dare"
	end if
	if vord=6 then
		sql = sql & " Order By Scheda.Dare DESC"
	end if
end if
	vTot1=0
	vTot2=0
  	'response.write(sql)
  	rs.open sql,conn
  	rigg=0
	txtgraphval=""
	txtgraphnome=""

	do while not rs.EOF
		if vtipoent=1 then
			txtdata=rs("mese")&"/"&rs("anno")
			txtdesc="Entarte del mese : "& rs("mese") & " dell'anno : " & rs("anno")
			txtnoiva=csng(rs("Simpnoiv"))
			txtimpo=csng(rs("Sdare"))
		end if
		if vtipoent=2 then
			txtdata=rs("week")&"/"&rs("anno")
			txtdesc="Entrate della settimana : "& rs("week") & " dell'anno : " & rs("anno")
			txtnoiva=csng(rs("Simpnoiv"))
			txtimpo=csng(rs("Sdare"))
		end if
		if vtipoent=3 then
			txtdata=rs("data")
			txtdesc="Entrate del : "& rs("data")
			txtnoiva=csng(rs("Simpnoiv"))
			txtimpo=csng(rs("Sdare"))
		end if
		if vtipoent=4 then
			txtdata=rs("Data")
			txtdesc=rs("Cognome") & " " & rs("nome") & rs("Rivendi")
			txtnoiva=csng(rs("impnoiv"))
			txtimpo=csng(rs("Dare"))
		end if
   		%>
		<tr class="rig_mini" <%	response.write("id=""ma" & rigg & """ ")%> >
  			<a  href="#">
  			<td width="50" style="font-family: arial; font-size: 10px;text-align:left; "><% response.write(txtdata)%></td>
  			<td width="250" style="font-family: arial; font-size: 10px;text-align:left;"><% response.write(txtdesc)%></td>
  			<td width="60" style="font-family: arial; font-size: 10px;text-align:right;"><% response.write(formatnumber(txtimpo,2)) %></td>
			</a>
      	</tr>
      	<%
      	rigg=rigg+1
	  	vTot1=vTot1 + txtnoiva
	  	vTot2=vTot2 + txtimpo
	  	if len(txtgraphval)>0 then
	  		txtgraphval=txtgraphval & "/"
		  	txtgraphnome=txtgraphnome & "|"
	  	end if
	  	txtgraphval=txtgraphval & txtnoiva
	  	txtgraphnome=txtgraphnome & txtdesc

      	rs.movenext
	loop
	rs.close
	

	sql="SELECT SUM(Scheda.impnoiv) AS Simpnoiv, SUM(Scheda.Dare) AS Sdare, MONTH(Scheda.Data) AS mese, YEAR(Scheda.Data) AS anno FROM Scheda INNER JOIN Anagrafico ON Scheda.IDCliente = Anagrafico.IDClienti WHERE (Anagrafico.IDAz = " & IDAz & ") "
	if vdataini<>"" then
		sql = sql & "AND ((Scheda.Data) Between '" & DateForSQL(vdataini) & "' And '" & DateForSQL(vdatafine) & "') "
	end if	
	sql = sql & "GROUP BY MONTH(Scheda.Data), YEAR(Scheda.Data) ORDER BY anno, mese"
	
  	rs.open sql,conn
  	rigg=0
	txtgraphval=""
	txtgraphnome=""
	txtanno=0
	txtserie=0
	vTotgra=0
	
	do while not rs.EOF
		if cint(rs("anno"))<>txtanno then
			if txtanno >0 then
				for tt=0 to 11
				  	if tt>0 then
				  		argraphval=argraphval& "/"
					end if
					argraphval=argraphval & arvalanno(tt)
					
				next
				 argraphval=argraphval& "/"
			end if
			txtserie=txtserie+1
			txtanno=cint(rs("anno"))
			arvalanno=split("0,0,0,0,0,0,0,0,0,0,0,0",",")
		end if
		if csng(rs("Simpnoiv"))>0 then
			arvalanno(cint(rs("mese"))-1)= csng(rs("Simpnoiv"))
			vTotgra=vTotgra + csng(rs("Simpnoiv"))			
		end if
      	rs.movenext
	loop
	rs.close
	if txtanno >0 then
		for tt=0 to 11
			if tt>0 then
		 		argraphval=argraphval& "/"
			end if
		
			argraphval=argraphval & arvalanno(tt)
		next
		'txtserie=txtserie+0
	end if
'response.write("txtserie:" & txtserie)
	arvalanno=split(argraphval,"/")
	for ts=0 to txtserie-1
		for tt=0 to 11
			if tt=0 and ts>0 then
				txtgraphval=txtgraphval & "|"
			else
		  		if tt+(12*ts)>0 then
		  			txtgraphval=txtgraphval & ","
				end if
			end if
			'response.write("ar:"& tt & "-Serie:" & ts & "valreale:" & arvalanno(tt+(12*ts)) & "calc:" & replace(int((arvalanno(tt+(12*ts))*100/vTotgra)*100)/100,",",".") & "<br>")
			if vTotgra=0 then
				txtgraphval=txtgraphval & "0"
			else
				txtgraphval=txtgraphval & replace(int((arvalanno(tt+(12*ts))*100/vTotgra)*100)/100,",",".")
			end if
		next
	next
	
 	if len(txtgraphval)>0 then
		'txtgraph="<img src=""http://chart.apis.google.com/chart?chs=380x110&cht=ls&chd=t:" & txtgraphval & "&chxs=0,cc4455,10,0,lt|1,0000ff,10,1,l&chxt=x,y&chxl=0:|Gen|Feb|Mar|Apr|Mag|Giu|Lug|Ago|Set|Ott|Nov|Dic&chco=ff0000,0090ff,1db000,373737,ffff00,db4aff,31a142,bc424b,ffcc00,66ff66"" alt=""Riepilogo"" />"
		txtgraph="<img src=""http://chart.apis.google.com/chart?chs=380x160&cht=ls&chd=t:" & txtgraphval & "&chf=c,lg,45,FFE7C6,0,76A4FB,0.75&chxs=0,cc4455,10,0,lt|1,0000ff,10,1,l&chxt=x,y&chxl=0:|Gen|Feb|Mar|Apr|Mag|Giu|Lug|Ago|Set|Ott|Nov|Dic&chco=ff0000,0090ff,1db000,373737,ffff00,db4aff,31a142,bc424b,ffcc00,66ff66"" alt=""Riepilogo"" />"
	
	end if
'response.write(txtgraph)

'************ magazzino
sql ="SELECT SUM(Importo) AS totmaga FROM Merce WHERE (IDAz = " & IDAz & ") AND (Posizione = 0)"
rs.open sql,conn
totmaga=0
if not rs.EOF then
	totmaga=csng("0" & rs("totmaga"))
end if
rs.close

	%>
</table>

</div>
</div>

<script language=javascript>
$('#vrepentnoiva', parent.document).val(<%response.write(replace(vTot1,",","."))%>); 
$('#vrepent', parent.document).val(<%response.write(replace(vTot2,",","."))%>); 
$('#vrepmaga', parent.document).val(<%response.write(replace(totmaga,",","."))%>); 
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
//$('#reptotnoivasaldo', parent.document).html(formattanum(Math.round((reptotmaga-reptotnoivaent-reptotnoivausc)*100)/100))
//$('#reptotnoivasaldo', parent.document).html('www')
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

$('#repgraph1', parent.document).html('<%response.write(txtgraph)%>');

</script>


</body>

</html>
