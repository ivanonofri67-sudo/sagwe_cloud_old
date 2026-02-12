  <!--#include file="Upload.asp"-->

<style type="text/css">
	.rig_mini {
		position:relative;
		float:left;
		top:0px;
		left:0px;
		width: 100%;
		height: 12px;
		cursor:pointer;
		border: 1px solid #666666;
		background:#c9cf22;
		color:#000000;
		padding:0px 1px 0px;
		font-family: Arial; 
		font-size: 1em;
		text-align:left
	}
	.rig_mini2 {
		position:relative;
		float:left;
		top:0px;
		left:0px;
		width: 100%;
		height: 12px;
		cursor:pointer;
		border: 1px solid #666666;
		background:#c9cf22;
		color:#000000;
		padding:0px 0px 0px;
		font-family: Arial; 
		font-size: 1em;
		text-align:left
	}
	.rig_mini:hover {
		background:#8ea52b;
		color:#ffffff
	}
	
	.rig_minisel {
		cursor:pointer;
		background:#66ffcc;
	}
	.tasto_base {
		position:absolute;
		height: 12px;
		cursor:pointer;
		border: 1px solid #666666;
		background:#c9cf22;
		color:#000000;
		padding:0px 0px 0px;
		font-family: Arial; 
		font-size: 1em;
		text-align:center
	}
	.tasto_base:hover {
		background:#8ea52b;
		color:#ffffff
	}
</style>
<%	
if cint("0" & Request.querystring("upload"))=1 then
'		Dim oUpload
'		Set oUpload = new cUpload
'			oUpload.AutoRename = False
'			oUpload.Overwrite = true
'			oUpload.SetPath "images\loghi\"
'			oUpload.Upload
'			oUpload.SaveAs "LO_id" & IDAz & ".jpg"
'		Set oUpload=Nothing

Response.Expires=0
  Response.Buffer = TRUE
  Response.Clear
  byteCount = Request.TotalBytes
  RequestBin = Request.BinaryRead(byteCount)
  Dim Cartella
  'attenzione, unica riga da modificare
  'inserire il percorso della sotto-cartella in public, ESISTENTE, nella quale verranno inseriti i files
  '-----------------------------------------------------
  Cartella = "images/loghi/"
  '------------------------------------------------------
  'nota, se vuoi fare upload in cartella nella quale i files siano raggiungibili solo via FTP (per massima sicurezza)
  'puoi cambiare il percorso, ad esempio con "/mdb-database/nomecartella/"
  'fine modifica linkbc 07/07/2008

  Dim UploadRequest
  Set UploadRequest = CreateObject("Scripting.Dictionary")
  BuildUploadRequest  RequestBin
  contentType = UploadRequest.Item("blob").Item("ContentType")
  filepathname = UploadRequest.Item("blob").Item("FileName")
'  filename = Right(filepathname,Len(filepathname)-InstrRev(filepathname,"\"))
  filename = "LOid" & IDAz & ".jpg"
  value = UploadRequest.Item("blob").Item("Value")

  'Create FileSytemObject Component
  Set ScriptObject = Server.CreateObject("Scripting.FileSystemObject")

response.write(byteCount )
pathEnd = Cartella 
Set MyFile = ScriptObject.CreateTextFile(Server.mappath(pathEnd & filename), true)

 
  For i = 1 to LenB(value)
	 MyFile.Write chr(AscB(MidB(value,i,1)))
  Next
  MyFile.Close

end if



idclick=clng("0" & request.form("idclick"))
if idclick>0 then
	if request.form("ID" & idclick)="ON" then
		vchkk=1
	else
		vchkk=0
	end if
	sql = "UPDATE Banca SET Banca.PrNo=" & vchkk & " WHERE (((Banca.IDBanca)=" & idclick & "));"
	'response.write(sql)
	rs.open sql,conn

end if
idclick2=clng("0" & request.form("idclick2"))
if idclick2>0 then
	if request.form("ID" & idclick2)="ON" then
		vchkk=1
	else
		vchkk=0
	end if
	sql = "UPDATE Finanziarie SET Finanziarie.PrNo=" & vchkk & " WHERE (((Finanziarie.IDFinanziaria)=" & idclick & "));"
	'response.write(sql)
	rs.open sql,conn

end if

tipofat=request.form("tipofat")
if tipofat<>"" then
	sql = "UPDATE Proggressivi SET Proggressivi.tipovistafat=" & tipofat & " WHERE (IDAz=" & IDAz & ")"
	'response.write(sql)
	rs.open sql,conn
end if

tipofat2=request.form("tipofat2")
if tipofat2<>"" then
	sql = "UPDATE Proggressivi SET Proggressivi.tipovistafat2=" & tipofat2 & " WHERE (IDAz=" & IDAz & ")"
	'response.write(sql)
	rs.open sql,conn
end if

sql="SELECT tipovistafat, tipovistafat2 FROM Proggressivi WHERE (IDAz = " & IDAz & ")"
rs.open sql,conn
tipovistafat=cint("0" & rs("tipovistafat"))
tipovistafat2=cint("0" & rs("tipovistafat2"))
rs.close



set fso=server.CreateObject("scripting.filesystemobject")
if fso.FileExists(server.MapPath("images\loghi\LO_id"& IDAz & ".jpg")) then
	xvfoto="images\loghi\LO_id"& IDAz & ".jpg"
else
	'xvfoto="images\loghi\LO_id"& IDAz & ".jpg"

	xvfoto="images\loghi\nd.jpg"
end if
%>
<div style="position:absolute; left:160px; width:805px">
<img src="images/tit-base.gif" alt="carrello" width="792" height="60" border="0">
<div style="position:absolute; left:20px; width:150px; top:20px;text-align:center;color:#ffffff;font-family: Arial;font-size: 15px;">OPZIONI</div>
</div>

<div style="position:absolute; top:60px;left:160px; width:805px">
<div style="position:absolute; top:0px; left:0px; width: 238px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">Immagine intestazione Fatture</div>
<div style="position:absolute; top:22px; left:0px; width: 238px; height: 151px;border : 1px solid #000000;"><img border="0" src="<% response.write(xvfoto) %>" width="238" height="151"></div>
<div style="position:absolute; top:175px; left:0px; width: 238px; height: 40px;border : 1px solid #000000;">
<FORM METHOD="Post" enctype="multipart/form-data" ACTION="index.asp?page=console&consoleact=20&upload=1">

	Invia File Immagine : 
	<INPUT TYPE="file" NAME="blob" style="font-family: Arial; font-size: 10px" size="10"><BR>
	<INPUT TYPE="submit" NAME="Enter" style="font-size: 10px; font-family: Arial">
</FORM>
</div>


<div style="position:absolute; top:0px; left:250px; width: 555px; height: 20px; border: 1px solid #666666;font-family: Arial; font-size: 14px;color:#008000;background-color: #cccccc;">Gestione Parametri base</div>
<div style="position:absolute; top:22px; left:250px; width: 555px; height: 50px;border : 1px solid #000000;">Banche da inserire in Prima Nota</div>
<form method="POST" id="formFRfat" action="index.asp?page=console&consoleact=20" style="font-family: Arial; font-size: 10px">

<div style="position:absolute; overflow: auto; top:40px; left:250px; width: 555px; height: 30px;">
<%
sql = "SELECT IDBanca,Banca,PrNo FROM Banca WHERE (IDAz=" & IDAz & ")"
'response.write(sql)
rs.open sql,conn
do while not rs.EOF
	%>
	<div style="float:left;"><input type="checkbox" name="ID<% response.write(rs("IDBanca") ) %>" value="ON" onclick="$('#idclick').val(<% response.write(rs("IDBanca") ) %>);  formFRfat.submit();" <% if rs("PrNo")=true then response.write("checked") end if %>><% response.write(rs("Banca") )%></div>
	<%
	rs.movenext
loop
rs.close
%>
</div>
<input type="hidden" id="idclick" name="idclick" value="">
</form>

<div style="position:absolute; top:75px; left:250px; width: 555px; height: 50px;border : 1px solid #000000;">Finanziarie da inserire in Prima Nota</div>
<form method="POST" id="formFRfat" action="index.asp?page=console&consoleact=20" style="font-family: Arial; font-size: 10px">
<div style="position:absolute; overflow: auto; top:93px; left:250px; width: 555px; height: 30px;">
<%
sql = "SELECT Finanziaria,IDFinanziaria,PrNo FROM Finanziarie WHERE (IDAz=" & IDAz & ")"
'response.write(sql)
rs.open sql,conn
do while not rs.EOF
	%>
	<div style="float:left;"><input type="checkbox" name="ID<% response.write(rs("IDFinanziaria") ) %>" value="ON" onclick="$('#idclick2').val(<% response.write(rs("IDFinanziaria") ) %>);  formFRfat.submit();" <% if rs("PrNo")=true then response.write("checked") end if %>><% response.write(rs("IDFinanziaria") )%></div>
	<%
	rs.movenext
loop
rs.close
%>
</div>
<input type="hidden" id="idclick2" name="idclick2" value="">
</form>

<div style="position:absolute; top:130px; left:250px; width: 555px; height: 50px;border : 1px solid #000000;">Modello fattura</div>
<form method="POST" id="formFRfat" action="index.asp?page=console&consoleact=20" style="font-family: Arial; font-size: 10px">
<div style="position:absolute; top:145px; left:255px; width: 180px; height: 30px;">
<select size="1" name="tipofat" onchange="formFRfat.submit();" style="font-family: Arial; font-size: 10px">
	<option <%if tipovistafat=0 then response.write("selected") %> value="0">n.fattura 2aannnn (es.2070010)</option>
	<option <%if tipovistafat=1 then response.write("selected") %> value="1">n.fattura nn (es.10)</option>
</select>
</div>
<div style="position:absolute; top:145px; left:435px; width: 180px; height: 30px;">
<select size="1" name="tipofat2" onchange="formFRfat.submit();" style="font-family: Arial; font-size: 10px">
	<option <%if tipovistafat2=0 then response.write("selected") %> value="0">Modello esteso</option>
	<option <%if tipovistafat2=1 then response.write("selected") %> value="1">Modello ridotto</option>
</select>
</div>
</form>


</div>
