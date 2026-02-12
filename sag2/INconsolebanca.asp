<script language=JavaScript>
memrig="";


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
function mark(ob,IDsel,IDB,ope){
//alert('ff');
	xcdataest=cdataest.value
	if (ope<4) {
		if (ob.checked==true) {
			xmark=true;
		} else {
			xmark=false;
		};
	} else {
			xmark=true;
			ob.checked=true;
	}
	
    FRopera2.location.href="InbancheFRopera.asp?IDsel=" + IDsel + "&Mark=" + xmark + "&IDB=" + IDB + "&CDE=" + xcdataest + "&opesel=" + ope
    
        
}

</script>
<%
IDB=clng("0" & request.querystring("IDB"))
retforniIDsel=clng("0" & request.querystring("retforniIDsel"))
retforniopesel=clng("0" & request.querystring("retforniopesel"))
IDBnew=clng("0" & request.querystring("IDBnew"))

if IDB=0 and IDBnew=0 then
	sql="SELECT IDBanca FROM Banca WHERE (IDAz=" & IDAz &")"
	rs.open sql,conn
	if not rs.EOF then
		IDB=clng("0" & rs("IDBanca"))
	else
		IDB=0
		IDBnew=1
	end if
	rs.close
end if
if request.form("confform")="mod" and trim(request.form("vBanca"))<>"" then
	if IDB>0 then
		sql = "UPDATE Banca SET Banca.Banca = '" & trim(replace(request.form("vBanca"), "'", "''")) & "', Banca.[C/C]= '" & trim(replace(request.form("vCC"), "'", "''")) & "', Banca.Telefono =  '" & trim(replace(request.form("vtelefono"), "'", "''")) & "' WHERE (((Banca.IDBanca)=" & IDB & "))" 
		rs.open sql,conn
	else
		sql="SELECT IDBanca FROM Banca WHERE (Banca = '"& trim(replace(request.form("vBanca"), "'", "''")) & "')"
'response.write(sql)
		rs.open sql,conn
		if rs.EOF then
			rs.close
			sql = "INSERT INTO Banca (Banca, [C/C], Telefono, IDAz) VALUES('" & trim(replace(request.form("vBanca"), "'", "''")) & "','" & trim(replace(request.form("vCC"), "'", "''")) & "','" & trim(replace(request.form("vtelefono"), "'", "''")) & "'," & IDaz & ")"
			rs.open sql,conn
			sql="SELECT MAX(IDBanca) AS xIDB FROM Banca"
			rs.open sql,conn
			IDB=clng("0" & rs("xIDB"))
			rs.close
			IDBnew=0
		else
			rs.close
			IDBnew=1
		end if
	end if
end if


xvBanca=""
xvCC=""
xvTelefono =""
if IDB>0 and IDBnew=0 then
	sql="SELECT Banca, [C/C], Telefono FROM Banca WHERE (IDBanca = " & IDB & ")"
	rs.open sql,conn
	if not rs.EOF then
		xvBanca=rs("Banca")
		xvCC=rs("C/C")
		xvTelefono =rs("Telefono")
	end if
	rs.close
end if

%>
<div style="position:absolute; left:160px; width:805px">
<img src="images/tit-base.gif" alt="carrello" width="792" height="60" border="0">
<div style="position:absolute; left:20px; width:150px; top:20px;text-align:center;color:#ffffff;font-family: Arial;font-size: 15px;">CONTI BANCARI</div>
</div>

<div style="position:absolute; top:220px;left:0px; width:151px; height: 200px; border: 1px solid #666666;">
<div style="position:absolute; top:0px; left:0px; width: 150px; height: 40px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">seleziona Banca

<% if IDBnew=0 then %>
<select  name="vBanca" onchange="location.href='index.asp?page=console&consoleact=5&IDB=' + this.value" style="font-family: Arial; font-size: 10px; color:#000000;">

	<%
	sql = "SELECT Banca.IDBanca, Banca.Banca FROM Banca WHERE (IDAz=" & IDAz &")"	
	rs.open sql,conn
	do while not rs.EOF
		%>
		<option value="<% response.write(rs("IDBanca")) %>" <% if IDB = clng("0" & rs("IDBanca")) then response.write("selected") end if %>><% response.write(rs("Banca")) %></option>
		<%
        rs.movenext	
	loop
	rs.close
	%>
</select>
<%else%>

<font color="#FF0000"><br>Crea Nuova banca</font>
<%end if%>
</div>
<div id="anabanfis" style="position:absolute; top:0px; left:0px; width: 155px; height: 220px; display : <%if IDBnew=0 then response.write("block") else response.write("none") end if%>;">
	<div style="position:absolute; top:55px; left:10px; width: 120px;">Numero Conto corrente<div style="position:absolute; top:15px; left:5px;color:#000000;font-size: 10px;"><% response.write(xvCC) %></div></div>
	<div style="position:absolute; top:85px; left:10px; width: 120px;">Telefono<div style="position:absolute; top:15px; left:5px;color:#000000;font-size: 10px;"><% response.write(xvTelefono ) %></div></div>
	<div class="tasto_base" style="top:120px; left:90px; width: 60px;"><a href="#" onclick="$('#anabanfis').css('display','none'); $('#anabanfor').css('display','block');">Modifica</a></div>
	<div class="tasto_base" style="top:150px; left:90px; width: 60px;"><a href="#" onclick="location.href='index.asp?page=console&consoleact=5&IDB=0&FRtipo=1&IDBnew=1'">New Banca</a></div>
	<%
	if mid(accesstxt,42,1)="0" then 
		%>
		<div style="position:absolute; top:120px; right:0px; width: 70px; height: 25px;"><div style="position:absolute; filter: alpha(opacity=60); -moz-opacity: 1.0; opacity: 1.0; background-color: #EEEEEE; top:6px; left:1px; width: 70px; height: 13px;"></div></div>
		<div style="position:absolute; top:150px; right:0px; width: 70px; height: 25px;"><div style="position:absolute; filter: alpha(opacity=60); -moz-opacity: 1.0; opacity: 1.0; background-color: #EEEEEE; top:6px; left:1px; width: 70px; height: 13px;"></div></div>
		<%
	end if
	%>
</div>
<div id="anabanfor" style="position:absolute; top:55px; left:0px; width: 155px; height: 220px; display : <%if IDBnew=1 then response.write("block") else response.write("none") end if%>;">
	<form method="POST" id="formFRfat" action="index.asp?page=console&consoleact=5&IDB=<% response.write(IDB) %>&FRtipo=1&IDBnew=<% response.write(IDBnew) %>" style="font-family: Arial; font-size: 10px">
	<div id="divvbanca" style="position:absolute; top:0px; left:5px; width: 70px; height: 12px;">Nome Banca<div style="position:absolute; top:15px; left:0px;">
		<input type="text" id="vbanca" name="vbanca" size="28" maxlength="50" style="padding:0; font-size: 10px; font-family: Arial; height:12;background-color:#CCFF66;" value="<% response.write(xvbanca) %>"></div></div>
	<div id="divvcc" style="position:absolute; top:35px; left:5px; width: 100px; height: 12px;">Num.Conto corrente<div style="position:absolute; top:15px; left:0px;">
		<input type="text" id="vcc" name="vcc" size="15" maxlength="15" style="padding:0; font-size: 10px; font-family: Arial; height:12;background-color:#CCFF66;" value="<% response.write(xvcc) %>"></div></div>
	<div id="divvtelefono" style="position:absolute; top:70px; left:5px; width: 70px; height: 12px;">telefono<div style="position:absolute; top:15px; left:0px;">
		<input type="text" id="vTelefono" name="vTelefono" size="15" maxlength="11" style="padding:0; font-size: 10px; font-family: Arial; height:12;background-color:#CCFF66;" value="<% response.write(xvTelefono) %>"></div></div>
	<input type="hidden" id="confform" name="confform" value="mod">

	<div  class="tasto_base" style="top:110px; left:90px; width: 60px;"><a href="#" onclick="$('#formFRfat').submit();">salva</a></div>
	</form>
</div>
</div>

<div style="position:absolute; top:60px;left:160px; width:805px">
<div style="position:absolute; top:0px; left:0px; width: 460px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">Operazioni su conto corrente</div>

<div id="grid_tabdaav" style="position:absolute; overflow: auto; top:20px; left:0px; width: 460px; height: 500px;">
	<table border="1" width="443" id="tabdaav" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#000000; border-left-style:solid; border-bottom-style:solid; padding-left:1px; padding-right:1px">
	<%
	if IDB>0 then
	sql = "SELECT Banca1.IDBanca1, Banca1.Data, Banca1.Descrizione, Banca1.Operazione, Banca1.Dare , Banca1.Avere, Banca1.IDBanca, Banca1.Data AS Expr1, '     ' AS Expr2, Null AS Expr3, Null AS Expr4, 1 AS Estratto, Banca1.OrdBan FROM Banca1 WHERE (((Banca1.IDBanca)=" & IDB & ")) UNION SELECT Banca2.IDBanca2, Banca2.Data, Banca2.Descrizione, Banca2.Operazione, 0 AS Expr1, Banca2.Importo, Banca2.IDBanca, Banca2.DataEmissione, Banca2.Numero, Ditte.Ditta, Banca2.IDDitta, Banca2.Estratto, Banca2.OrdBan FROM Banca2 INNER JOIN Ditte ON Banca2.IDDitta = Ditte.IDDitta WHERE (((Banca2.IDBanca)=" & IDB & ")) ORDER BY Data, OrdBan;"
  	'response.write(sql)
  	rs.open sql,conn
  	rigg=0
	TotDare=0
    TotAvere=0
    TotAvere2=0

	do while not rs.EOF
  		coefimpo=1
 		vOperazione=rs("Operazione") 
 		Select Case vOperazione
		Case 1
    		txtdesc="Ass.n°" & rs("Expr2") & " (" & rs("Expr1") & ") " & rs("Expr3") & " : " & rs("Descrizione")
		Case 2
		    txtdesc="RiBa" & " (" & rs("Expr1") & ") " & rs("Expr3") & " : " & rs("Descrizione")
		Case 3
		    txtdesc="Bonifico : " & rs("Expr3") & " : " & rs("Descrizione")
		Case 4
		    txtdesc="Versamento : " & rs("Descrizione")
		Case 5
		    txtdesc="Prelievo : " & rs("Descrizione")
		Case 7
		    txtdesc="Pos : " & rs("Descrizione")
		Case 9
		    txtdesc="Vers.Cessioni: " & rs("Descrizione")
		Case 10
		    txtdesc="Effetti Scontati: " & rs("Descrizione")
		Case 11
		    txtdesc=rs("Descrizione")
		Case 12
		    txtdesc="Accred.Riba : " & rs("Descrizione")
		Case 18
		    txtdesc="Accred.Bonif.: " & rs("Descrizione")
		End Select


   		%>
		<tr class="rig_mini<%
		if retforniIDsel=clng("0" & rs("IDBanca1")) and retforniopesel=clng("0" & rs("Operazione")) then
			response.write(" rig_minisel")
		end if
		
  		%>" style="<%if rs("estratto")=1 then response.write("background:#ff9933;") end if%>" id="d<%response.write(rigg )%>" onclick=" $(this).addClass('rig_minisel'); $(memrig).removeClass('rig_minisel');memrig=$(this); FRopera.location.href='InconsolebancaFRopera.asp?IDB=<% response.write(IDB) %>&opesel=<% response.write(rs("Operazione")) %>&IDsel=<% response.write(rs("IDBanca1")) %>&FRtipo=1';" >
  			<a href="#">
    		<td width="60" style="font-family: arial; font-size: 10px;text-align:left;"><% response.write(rs("Data")) %></td>
    		<td width="283" style="font-family: arial; font-size: 10px;text-align:left;"><% response.write(txtdesc) %>&nbsp;</td>
    		<td width="50" style="font-family: arial; font-size: 10px;text-align:right;"><% response.write(Formatnumber(rs("Dare"),2)) %></td>
    		<td width="50" style="font-family: arial; font-size: 10px;text-align:right;"><% response.write(Formatnumber(rs("Avere"),2)) %></td>
    		</a>
			
      	</tr>
      	<%
      	rigg=rigg+1
      	if not isnull(rs("Dare")) then
	      	totdare=totdare + rs("Dare")
		end if
      	if not isnull(rs("Avere")) then
	      	totavere=totavere + rs("Avere")
		end if
		rs.movenext
	loop
	rs.close
	end if
	%>
	</table>
</div>

<div style="position:absolute; top:1px; left:471px;"><font color="#000000" size="4"><% response.write(xvbanca) %></font></div>
<div style="position:absolute; top:0px; left:470px;"><font color="#8ea52b" size="4"><% response.write(xvbanca) %></font></div>
<div style="position:absolute; top:30px; left:465px; width: 340px; height: 485px;border : 1px solid #000000;">
<iframe name="FRopera" src="InconsolebancaFRopera.asp?IDB=<% response.write(IDB) %>&FRtipo=0" marginwidth="1" marginheight="1"  border="0" frameborder="0" width="100%" height="100%"></iframe>
</div>

</div>
