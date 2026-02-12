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

IDAz= session("IDAz")
conn=session("conn")

if session("IDAz")="" then
	%>
	<script language=javascript>top.location='index.asp';</script>
	<%
end if

    ' Istanzio l'oggetto XMLHTTP
    Dim richiesta,htmlsito

'		conn = "Provider=SQLOLEDB;Data Source=IVAN-PC\SQLEXPRESS;Initial Catalog=SagDB;Trusted_Connection=yes;"	
		'conn = "Provider=SQLOLEDB;Data Source=IVAN-PC\SQLEXPRESS;Initial Catalog=Sagweb;Trusted_Connection=yes;"	
		'conn = "Provider=SQLNCLI;Server=Server00\MSSQL;Database=Sagweb;Trusted_Connection=yes;" 
		'conn = "Provider=sqloledb; Data Source=62.149.153.27; Initial Catalog=MSSql65765; User Id=MSSql65765; Password=14223cc0;"
	Set rs = Server.CreateObject("ADODB.Recordset")
	Set rs2 = Server.CreateObject("ADODB.Recordset")

xIDweb=clng("0" & request.querystring("xIDweb"))
if xIDweb>0 then
	xIDweb=xIDweb+1
end if
    
sql="SELECT IDweblis, ARTcodice, IDAz FROM weblis WHERE (IDAz = 1) AND (IDweblis > " & xIDweb & ") ORDER BY IDweblis"

rs.open sql,conn

if not rs.EOF then
	ARTcodice=trim(rs("ARTcodice"))
  	xIDweb=clng("0" & rs("IDweblis"))
   	rs.close
    %>
    <div style="position:absolute; top:0px; left:0px; width: 500px; height: 200px;">
	<iframe id="FRsub1" name="FRsub1" width="500" height="200" src="Inconsoleweb4sub.asp?xIDweb=<%response.write(xIDweb)%>" marginwidth="1" marginheight="1" align="top" border="0" frameborder="0" scrolling="yes"></iframe>
	</div>
	<%
else
	rs.close
end if







	   	
	   xx=0
'do while xx<Ubound(marca)
'  Response.Write marca(xx) & "-" & marcalink(xx) & "<br >"
'  xx=xx+1
'loop
   	
	   	


%>

<div style="position:absolute; top:210px; left:0px; width: 500px; height: 50px;">
IDwebtipo2= <%response.write(xIDweb)%> (Scheda cod.= <%response.write(ARTcodice)%>)<br>
</div>




</body>

</html>