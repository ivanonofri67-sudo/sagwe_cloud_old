<html>

<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
<title>Nuova pagina 1</title>
</head>
 <script src="http://code.jquery.com/jquery-latest.js"></script>

<body style="font-family: Arial; font-size: 10px">

<%


Function array_push(arr,vars)
  ' Dimensiono le variabili interne alla funzione
  Dim k, newelem, newarrsize
  ' Verifico se arr è una array
  If IsArray(arr) Then
    ' Verifico che vars non sia vuoto
    If Len(vars) > 0 Then
      ' Verifico se vars ospita una o più virgole e quindi
      ' se è uno solo o un elenco di elementi.
      ' Se è un solo elemento...
      If InStr(vars, ",") = False Then
        ' Incremento di uno il numero di elementi
        newarrsize = CInt(UBound(arr) + 1)
        ReDim Preserve arr(newarrsize)
        ' Aggiungo in coda il nuovo elemento
        arr(newarrsize) = vars
      ' Se vars è un elenco di elementi...
      Else
        ' Definisco un contatore interno con valore di partenza
        ' pari al numero di elementi dell'array originale + 1
        k = (UBound(arr) + 1)
        ' Creo una array con tutti i nuovi elementi da aggiungere
        newelem = Split(vars, ",")
        ' Incremento il numero di elementi per contenere quelli nuovi
        newarrsize = CInt(UBound(arr) + UBound(newelem) + 1)
        ReDim Preserve arr(newarrsize)
        ' Ciclo i nuovi elementi per aggiungerli all'array originale
        For Each elem In newelem
          arr(k) = Trim(elem)
          k = k + 1
        Next
      End If
    End If
    array_push = arr
  ' Se arr non è una array la nostra funzione restituisce false
  Else
    array_push = False
  End If
End Function


Function ChrB(data)  
	a = ""  
	For n = 1 To LenB(data)    
		a = a & Chr(AscB(MidB(data,n,1)))  
	Next  
	ChrB = a
End Function

IDAz=session("IDAz")
conn=session("conn")
if session("IDAz")="" then
	%>
	<script language=javascript>top.location='index.asp';</script>
	<%
end if

    ' Istanzio l'oggetto XMLHTTP
    Dim richiesta,htmlsito
'    Set richiesta = Server.CreateObject("Msxml2.ServerXMLHTTP.4.0")
    Set richiesta = Server.CreateObject("Microsoft.XMLHTTP")
   ' Apro l'oggetto ed invio la richiesta
    richiesta.Open "Get", "http://www.monclick.it/", False
 

	richiesta.Send
	htmlsito=ChrB(richiesta.ResponseBody)
   Set richiesta = Nothing

if len(trim(htmlsito))>0 then
	artipo=array()	
	arwebtipo2ID=array()	
	arwebtipo2txt=array()	
	arwebtipo2link=array()	
   		
   		
   		instr1=Instr(htmlsito, "sub2")
   		if instr1>0 then
	   		htmlsito=right(htmlsito, len(htmlsito)-instr1)
	   		
   			'htmltemp=left(htmlsito,Instr(htmlsito, "<!-- VETRINE -->"))
   			htmltemp=htmlsito
   			instr2=Instr(htmltemp, "blu14b")
   			do while instr2>0
	   			htmltemp=right(htmltemp, len(htmltemp)-instr2-7)
	   			artipo= array_push(artipo,replace(left(htmltemp,Instr(htmltemp,"</a>")-1),","," "))
	   			instr2=Instr(htmltemp, "blu14b")
   			loop
   			
   			
   			vidtipo=0
   			xvidtipo=0
   			instr1=Instr(htmlsito, "class=""col""")
   			do while instr1>0
	   			htmlsito=right(htmlsito, len(htmlsito)-instr1-11)
'	   			tronc1=Instr(htmlsito, "striscia_brand")
'	   			if tronc1>0 then
'		   			htmltemp=left(htmlsito,tronc1)
'		   		end if
				htmltemp=left(htmlsito,Instr(htmlsito, "class=""col"""))
'  				instr2=Instr(htmltemp, "class=""blu12""")
				
  				instr2=Instr(htmltemp, "<li style=""border:none""><a href=")
  				if instr2=0 then
	  				instr2=Instr(htmltemp, "<li><a href=")
		  			xcarmove=12
	  			else
	  				xcarmove=32
	  			end if
   				do while instr2>0
					htmltemp=right(htmltemp, len(htmltemp)-instr2-xcarmove)
					arwebtipo2link= array_push(arwebtipo2link,replace(left(htmltemp,Instr(htmltemp,""" class")-1),","," "))
	   				instr2=Instr(htmltemp, "class=""blu12""")
	   				htmltemp=right(htmltemp, len(htmltemp)-instr2-13)
	   				arwebtipo2ID= array_push(arwebtipo2ID,vidtipo)
	   				arwebtipo2txt= array_push(arwebtipo2txt,replace(left(htmltemp,Instr(htmltemp,"</a>")-1),","," "))
'	   				instr2=Instr(htmltemp, "class=""blu12""")
  					instr2=Instr(htmltemp, "<li style=""border:none""><a href=")
	  				if instr2=0 then
		  				instr2=Instr(htmltemp, "<li><a href=")
		  				xcarmove=12
		  				'response.write(len("<li><a href=""/vendite_autoradio-navigatori"))
		  				if left(right(htmltemp, len(htmltemp)-instr2-xcarmove),29)="/vendite_autoradio-navigatori" then
		  					instr2=0
		  				end if
		  			else
		  				xcarmove=32
		  			end if

   				loop
	   			instr1=Instr(htmlsito, "class=""col""")
'	   			if instr1=0 then
'	   				instr1=Instr(htmlsito, "sub_cat2")
'				end if	   			
	   			if xvidtipo<>0 and xvidtipo<>4 and xvidtipo<>8 and xvidtipo<>12 and xvidtipo<>20 then
		   			vidtipo=vidtipo+1
	   			end if
	   			xvidtipo=xvidtipo+1
			loop
	   	end if
	   	
	   xx=0
'do while xx<Ubound(arwebtipo2txt)
'  Response.Write arwebtipo2ID(xx) & "-" & arwebtipo2txt(xx) & "<br >"
'  xx=xx+1
'loop
   	
	   	


'		conn = "Provider=SQLOLEDB;Data Source=IVAN-PC\SQLEXPRESS;Initial Catalog=SagDB;Trusted_Connection=yes;"	
		'conn = "Provider=SQLOLEDB;Data Source=IVAN-PC\SQLEXPRESS;Initial Catalog=Sagweb;Trusted_Connection=yes;"	
		'conn = "Provider=SQLNCLI;Server=Server00\MSSQL;Database=Sagweb;Trusted_Connection=yes;" 
		'conn = "Provider=sqloledb; Data Source=62.149.153.27; Initial Catalog=MSSql65765; User Id=MSSql65765; Password=14223cc0;"
	Set rs = Server.CreateObject("ADODB.Recordset")


	if request.form("vconfform")="ok" then
	  	xx1=0
	  	xvaddid=0
		do while xx1<Ubound(artipo)
			sql="SELECT IDTIPO FROM Tipo WHERE (IDAz = " & IDAz & ") AND (TIPO = '" & artipo(xx1) & "')"
			rs.open sql,conn
			if rs.EOF then
				rs.close
				sql = "INSERT INTO Tipo ( TIPO , IDAz ) VALUES('" & trim(replace( artipo(xx1), "'", "''")) & " '," & IDAz & ")"
				rs.open sql,conn
				if xvaddid=0 then
					sql="SELECT MAX(IDTIPO) AS Mmax FROM Tipo"
					rs.open sql,conn
					xvaddid=clng("0" & rs("Mmax"))
					rs.close
				end if
			else 
				rs.close
			end if
			xx1=xx1+1
			
		loop
	  	xx2=0
		do while xx2<Ubound(arwebtipo2txt)
			sql="SELECT IDwebtipo2 FROM webtipo2 WHERE (IDAz = " & IDAz & ") AND (tipo2 = '" & trim(replace( arwebtipo2txt(xx2), "'", "''")) & "') "
			rs.open sql,conn
			if rs.EOF then
				rs.close
				sql = "INSERT INTO webtipo2 ( tipo2 ,IDtipo , IDAz ) VALUES('" & trim(replace( arwebtipo2txt(xx2), "'", "''")) & "'," & arwebtipo2ID(xx2)+xvaddid & "," & IDAz & ")"
				'
				rs.open sql,conn
			else
				rs.close
				sql = "UPDATE webtipo2 SET webtipo2.linkAGG = '" & trim(replace( arwebtipo2link(xx2), "'", "''")) & "' WHERE (IDAz = " & IDAz & ") AND (tipo2 = '" & trim(replace( arwebtipo2txt(xx2), "'", "''")) & "') "
'				
				'response.write(sql)
				rs.open sql,conn
			end if
			xx2=xx2+1
		loop
	
	end if

end if
%>
<div style="position:absolute; top:0px; left:0px; width: 300px; height: 20px;"><font color="#000000" size="2">
	lista tipo esistente</font></div>

<div id="grid_tabtipo" style="position:absolute; overflow: auto; top:25px; left:0px; width: 300px; height: 250px;">

<table border="1" width="100%" id="table1">
	<%
	sql="SELECT Tipo.IDTIPO, Tipo.TIPO, webtipo2.tipo2 FROM Tipo LEFT OUTER JOIN webtipo2 ON Tipo.IDTIPO = webtipo2.IDtipo WHERE (Tipo.IDAz = " & IDAz & ")"
	rs.open sql,conn
  	rigg=0
  	vtipo=""
	do while not rs.EOF
		if vtipo<>trim(rs("TIPO")) then
			vtipo=trim(rs("TIPO"))
		    For i = 0 To Ubound(artipo)
     			If artipo(i) =  vtipo Then
      				vcolor="#FF9933"
      			else 
       				vcolor="#00FF00"
     			End If
   			Next
   			vtipo2=trim(rs("tipo2"))
		    For i = 0 To Ubound(arwebtipo2txt)
     			If arwebtipo2txt(i) =  vtipo2 Then
      				vcolor2="#FF9933"
      			else 
       				vcolor2="#00FF00"
     			End If
   			Next
			%>
			<tr>
				<td colspan="2"><span style="background-color: <% Response.write(vcolor) %>"><% Response.write(rs("TIPO")) %></span></td>
			</tr>
			<tr>
				<td width="12%">&nbsp;</td>
				<td width="83%"><span style="background-color: <% Response.write(vcolor2) %>"><% Response.write(rs("tipo2")) %></span></td>
			</tr>

			<%
		else 
  			vtipo2=trim(rs("tipo2"))
		    For i = 0 To Ubound(arwebtipo2txt)
     			If arwebtipo2txt(i) =  vtipo2 Then
      				vcolor2="#FF9933"
      			else 
       				vcolor2="#00FF00"
     			End If
   			Next
			%>

			
			<tr>
				<td width="12%">&nbsp;</td>
				<td width="83%"><span style="background-color: <% Response.write(vcolor2) %>"><% Response.write(rs("tipo2")) %></span></td>
			</tr>
			<%
		end if
		rs.movenext
	loop
	rs.close
	%>
</table>
</div>
<div style="position:absolute; top:0px; left:320px; width: 300px; height: 20px;"><font color="#000000" size="2">
	lista tipo da giiungere</font></div>

<div id="grid_tabtipo" style="position:absolute; overflow: auto; top:25px; left:320px; width: 400px; height: 250px;">

<table border="1" width="100%" id="table1">
	<%

  	rigg=0
  	xx1=0
	do while xx1<Ubound(artipo)
		%>
		<tr>
			<td colspan="3"><% Response.write(artipo(xx1)) %></td>
		</tr>
		<%
		xx2=0
		do while xx2<Ubound(arwebtipo2txt)
			if arwebtipo2ID(xx2)=xx1 then
			%>
			<tr>
				<td width="10%"><% Response.write(arwebtipo2ID(xx2)) %></td>
				<td width="40%"><% Response.write(arwebtipo2txt(xx2)) %></td>
				<td width="50%"><% Response.write(arwebtipo2link(xx2)) %></td>
			</tr>
			
			<%
			end if
			xx2=xx2+1
		loop
		xx1=xx1+1
	loop
	%>
</table>
</div>

<div id="risultato" style="position:absolute; overflow: auto; top:0px; left:640px; width: 100px; height: 20px;">
<form method="POST" action="Inconsoleweb2.asp">
<input type="hidden" name="vconfform" value="ok">
<input type="submit" style="font-size: 1em; font-family: Arial; width: 70; height: 20" value="conderma">
</form>

</div>
</body>

</html>