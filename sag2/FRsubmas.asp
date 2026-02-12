<!-- #INCLUDE FILE="INfuncionasp.asp" -->

<%
IDAz=session("IDAz")
conn=session("conn")
Set rs = Server.CreateObject("ADODB.Recordset")
Set rs2 = Server.CreateObject("ADODB.Recordset")
act=cint("0" & request.querystring("act"))
if act=1 then
	IDw=clng("0" & request.querystring("IDw"))
	response.write(IDw)
	sql="SELECT count(IDweblis) AS MMax FROM weblis WHERE (rotation= 1)"
	rs.open sql,conn
	Mmax=clng("0" & rs("MMax"))
	rs.close
	sql="SELECT weblis.rotation FROM weblis WHERE (IDweblis = "& IDw &")"
	rs.open sql,conn
	if not rs.EOF then
		response.write(rs("rotation"))
		pass=1
		if rs("rotation")=true then
			sql = "UPDATE weblis SET weblis.rotation=0 WHERE (IDweblis =" & IDw & ")"
			xrot1="none"
			xrot2="block"
		else
			if Mmax<6 then
				sql = "UPDATE weblis SET weblis.rotation=1 WHERE (IDweblis =" & IDw & ")"
				xrot1="block"
				xrot2="none"
			else
				pass=0
			end if
		end if
		rs.close
		rs.open sql,conn
		if pass=1 then
		%>
		<script language=javascript>
	
		parent.$('#Rrotimg<%response.write(IDw)%>').css( 'display', '<%response.write(xrot1)%>' );
		parent.$('#Vrotimg<%response.write(IDw)%>').css( 'display', '<%response.write(xrot2)%>' );
		
		</script>
		<%
		end if
	end if
end if
if act=2 then
	IDw=clng("0" & request.querystring("IDw"))
	response.write(IDw)
	sql = "UPDATE weblis SET weblis.rotation=0 WHERE (IDweblis =" & IDw & ")"
	rs.open sql,conn
	%>
	<script language=javascript>top.location.href='index.asp'</script>
	<%
end if
if act=3 then
	IDw=clng("0" & request.querystring("IDw"))
	response.write(IDw)
	listinoweb=request.querystring("listinoweb")
	response.write("listinoweb:" & listinoweb )
	sql = "UPDATE weblis SET weblis.listinoweb=" & replace(listinoweb,",",".") & " WHERE (IDweblis =" & IDw & ")"
	response.write(sql)
	rs.open sql,conn
	%>
		<script language=javascript>
	
		parent.$('#vislistweba<%response.write(IDw)%>').html( '<%response.write(priceForm(replace(listinoweb,".",",")))%>' );
		parent.$('#vislistwebb<%response.write(IDw)%>').html( '<%response.write(priceForm(replace(listinoweb,".",",")))%>' );
		
		</script>
	<%
end if
%>