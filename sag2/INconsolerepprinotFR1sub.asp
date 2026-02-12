<%
Function DateForSQL(data)
  DateForSQL = Year(data)&right("00" & Month(data),2)&right("00" & Day(data),2)
End Function

IDAz=session("IDAz")
conn=session("conn")
Set rs = Server.CreateObject("ADODB.Recordset")
Set rs2 = Server.CreateObject("ADODB.Recordset")

'idchiu=clng("0" & request.querystring("idchiu"))
datachiu=request.querystring("datachiu")

response.write("-----" &datachiu)	
if datachiu<>"" then
	rep1=csng(replace(request.querystring("rep1"),".",","))
	rep2=csng(replace(request.querystring("rep2"),".",","))
	rep3=csng(replace(request.querystring("rep3"),".",","))
	rep4=csng(replace(request.querystring("rep4"),".",","))
	sql="SELECT IdChiusure FROM ChiusureFiscali WHERE (DataChiu='" & datachiu & "') AND " & addsql
	rs.open sql,conn
	if rs.EOF then
		idchiu=0
	else
		idchiu=clng("0" & rs("IdChiusure"))
	end if
	rs.close
	if idchiu=0 then
		if session("TypeDB")=0 then
			sql="INSERT INTO ChiusureFiscali ( DataChiu, Rep1, Rep2, Rep3, Rep4) VALUES('" & DateForSQL(cdate(datachiu)) & "', " & replace(int(rep1*100)/100,",",".") & ", " & replace(int(rep2*100)/100,",",".") & ", " & replace(int(rep3*100)/100,",",".") & ", " & replace(int(rep4*100)/100,",",".") & ") "
		else
			sql="INSERT INTO ChiusureFiscali ( DataChiu, Rep1, Rep2, Rep3, Rep4,IDAz) VALUES('" & DateForSQL(cdate(datachiu)) & "'," & replace(int(rep1*100)/100,",",".") & "," & replace(int(rep2*100)/100,",",".") & "," & replace(int(rep3*100)/100,",",".") & "," & replace(int(rep4*100)/100,",",".") & "," & numsql & ") "
		end if
	else
		sql="UPDATE ChiusureFiscali SET ChiusureFiscali.Rep1= " & replace(int(rep1*100)/100,",",".") & ", ChiusureFiscali.Rep2= " & replace(int(rep2*100)/100,",",".") & ",ChiusureFiscali.Rep3= " & replace(int(rep3*100)/100,",",".") & ",ChiusureFiscali.Rep4= " & replace(int(rep4*100)/100,",",".") & " WHERE (IdChiusure=" & idchiu & ")"
	end if
	rs.open sql,conn
	
end if
%>