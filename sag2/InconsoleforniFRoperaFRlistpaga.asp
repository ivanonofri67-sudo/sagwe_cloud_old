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

act=clng("0" & request.querystring("act"))
IDD=clng("0" & request.querystring("IDD"))
opesel=clng("0" & request.querystring("opesel"))
retforniIDsel=clng("0" & request.querystring("retforniIDsel"))
retforniopesel=clng("0" & request.querystring("retforniopesel"))
%>


<font color="#000000">

<div id="divFRPrNotit" style="position:absolute; top:0px; left:0px; width: 438px; height: 25px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;" >Lista pagamenti con esiti bancari</div>
<div id="grid_tabPrNo2" style="position:absolute; overflow: auto; top:25px; left:0px; width: 440px; height: 190px;">
	<table border="1" width="420" id="tabPrNoV1" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#000000; border-left-style:solid; border-bottom-style:solid; padding-left:1px; padding-right:1px">
      <tr>
    		<td height="18" style="text-align:center; width:60px;">Data</td>
    		<td nowrap height="18" style="text-align:center; width:160px;">Descrizione</td>
    		<td height="18" style="text-align:center; width:50px;">Dare</td>
    		<td height="18" style="text-align:center; width:50px;">Avere</td>
    		<td height="18" style="text-align:center; width:40px;">Banca</td>
    		<td height="18" style="text-align:center; width:10px;">Esito</td>

      </tr>
    </table>
	<table border="1" width="420" id="tabPrNoV1" cellspacing="0" cellpadding="0" style="font-family: Arial; font-size: 10px; color:#000000; border-left-style:solid; border-bottom-style:solid; padding-left:1px; padding-right:1px">
	<%
if IDD>0 then
	sql = "SELECT Banca2.Data, Null AS NumeroFat, Banca2.Descrizione, 0 AS Dare, Banca2.Importo AS Avere, Banca2.IDBanca2 AS IDMastro, Banca2.IDDitta, Banca2.Operazione, Banca2.DataEmissione, Banca2.Numero,Banca2.Estratto,Banca2.Mark,Banca.Banca "
	sql = sql & "FROM Banca2 INNER JOIN Banca ON Banca2.IDBanca = Banca.IDBanca WHERE (((Banca2.IDDitta)=" & IDD & ")) "
	sql = sql & "UNION SELECT Mastro.Data, Null AS Expr1, Mastro.Descrizione, Mastro.Dare, Mastro.Avere, Mastro.IDMastro, Mastro.IDDitta, Mastro.Operazione, Null AS DataEmissione, Null AS Numero,1 as Estratto,Mastro.Mark, Null AS Expr1 "
	sql = sql & "FROM Mastro WHERE (((Mastro.IDDitta)=" & IDD & ")) "
	sql = sql & "UNION SELECT MIN(CesDitte.Data) AS FirstOfData, NULL AS Expr1, MIN(CesDitte.Descrizione) AS FirstOfDescrizione, 0 AS Expr2, SUM(DaAv.Avere) "
	sql = sql & "AS SumOfAvere, CesDitte.IDCesDit, CesDitte.IDDitta AS FirstOfIDDitta, 6 AS Operazione, NULL AS DataEmissione, NULL AS Numero, "
	sql = sql & "1 AS Estratto, CesDitte.Mark AS Mark , Null AS Expr1 FROM DaAv INNER JOIN CesDitte ON DaAv.IDCesDit = CesDitte.IDCesDit GROUP BY CesDitte.IDCesDit, CesDitte.IDDitta, CesDitte.Mark "
	sql = sql & "UNION SELECT Protesti.Data, Null AS Expr1, Protesti.Descrizione, Sum(DaAv.Avere) AS Imp, 0 AS Avere, Protesti.IDProt, Protesti.IDDitta, 12 AS Operazione, Null AS DataEmissione, Null AS Numero, 1 AS Estratto, Protesti.Mark, Null AS Expr1 "
	sql = sql & "FROM Protesti INNER JOIN DaAv ON Protesti.IDProt = DaAv.IDProt WHERE (((Protesti.IDDitta)=" & IDD & ")) "
	sql = sql & "GROUP BY Protesti.Data, Protesti.Descrizione, Protesti.IDProt, Protesti.IDDitta, Protesti.Mark"

'response.write(sql)
	rs.open sql,conn
	vTot1=0
	rigg=1
   	do while not rs.EOF
   		Fope = rs("Operazione")
   		Select case Fope
		Case 0
		    defdesc = "Fatt.n°" & rs("NumeroFat") 
		Case 1
		    defdesc = "Ass.n°" & rs("Numero") & " (" & rs("DataEmissione") & ") " 
		Case 2
		    defdesc = "RiBa" & " (" & rs("DataEmissione") & ") "
		Case 3
		    defdesc = "Bonifico "
		Case 6
		    defdesc = "Cessioni " 
		Case 7
		    defdesc = "Contanti "
		Case 8
		    defdesc = "Dare/Avere "
		Case 12
		    defdesc = "Cess.Prot. " 
		end select

	%>
		<tr class="rig_mini" <%
		if retforniIDsel=clng("0" & rs("IDMastro")) and retforniopesel=clng("0" & rs("Operazione")) then
			response.write("id=""gridpass"" ")
		else
			response.write("id=""d" & rigg & """ ")
		end if
  		%> onclick="top.location='index.asp?page=console&consoleact=4&IDD=<% response.write(IDD) %>&retforniIDsel=<% response.write(rs("IDMastro")) %>&retforniopesel=<% response.write(rs("Operazione")) %>&FRtipo=1';" >
  			<a  href="#"> 
    		<td height="18" style="text-align:left; width:60px;"><% response.write(rs("Data")) %></td>
    		<td nowrap height="18" style="text-align:left; width:180px;"><% response.write(defdesc) %></td>
    		<td height="18" style="text-align:right; width:50px;"><% response.write(Formatnumber(rs("Dare"),2)) %></td>
    		<td height="18" style="text-align:right; width:50px;"><% response.write(Formatnumber(rs("Avere"),2)) %></td>
    		<td height="18" style="text-align:left; width:40px;"><% response.write(left(rs("Banca"),10)) %></td>
    		<td height="12" style="text-align:center; width:10px;" <%
			if rs("Estratto")=1 then
				response.write("bgcolor=""#66ff33""> Pag.")
			else
				response.write("bgcolor=""#ff3300""> N/P.")
			end if		
			%></td>
			</a>
      </tr>

	<%
	rigg=rigg+1
	rs.movenext
    Loop
    rs.close
	%>
	</table>
</div>
</font>
	<%
	if retforniIDsel>0 then
		%>
	<script language=javascript>overtr2(); </script>
	<%
	end if

end if
%>



</body>
</html>
