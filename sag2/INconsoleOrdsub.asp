<%
Function DateForSQL(data)
  DateForSQL = Year(data)&right("00" & Month(data),2)&right("00" & Day(data),2)
End Function

		'conn = "Provider=SQLNCLI;Server=Server00\MSSQL;Database=webcom;Trusted_Connection=yes;" 
	'conn = "Provider=SQLOLEDB;Data Source=IVAN-PC\SQLEXPRESS;Initial Catalog=SagDB;Trusted_Connection=yes;"	
		'conn = "Provider=SQLOLEDB;Data Source=IVAN-PC\SQLEXPRESS;Initial Catalog=Sagweb;Trusted_Connection=yes;"	
		'conn = "Provider=SQLNCLI;Server=Server00\MSSQL;Database=Sagweb;Trusted_Connection=yes;" 
		'conn = "Provider=sqloledb; Data Source=62.149.153.27; Initial Catalog=MSSql65765; User Id=MSSql65765; Password=14223cc0;"

conn=session("conn")
Set rs = Server.CreateObject("ADODB.Recordset")

numprebolla=clng("0" & request.querystring("numprebolla"))
pagaok=request.querystring("pagaok")
if len(pagaok)>0 then
	if pagaok="achecked" then
		response.write("pagato")
	else
		response.write("non pagato")
	end if
end if
if numprebolla>0 then
	idordine=clng("0" & request.querystring("idordine"))
	prebemail=request.querystring("prebemail")
	sql = "UPDATE webprebolla SET webprebolla.Datainvio= '" & DateForSQL(date()) & "', webprebolla.emailinvio= '" & replace(prebemail, "'", "''") & "' WHERE (((webprebolla.numprebolla)=" & numprebolla & "));"
	rs.open sql,conn

	%>
	<script type="text/javascript">top.location.href='index.asp?page=console&consoleact=2&idordine=<%response.write(idordine)%>&invprebemail=1'</script>
	<%


end if
%>
