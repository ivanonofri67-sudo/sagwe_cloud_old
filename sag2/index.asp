<!doctype html>
<html>
<head>
    <meta http-equiv="Content-Language" content="it">
    <meta http-equiv="Content-Type" content="text/html;charset=iso-8859-1">
<title>SAGWEB Ver.2.0 - Gestionale aziendale su piattaforma WEB</title>
<meta name="title" content="SAGWEB Ver.2.0 - Gestionale aziendale su piattaforma WEB">
<meta name="description" content="SAGWEB Software gestionale Web ERP gestisce vendite acquisti fatturazione e conti correnti utilizzabile direttamente da un browser senza la necessità di acquistare licenze aggiuntive">
<meta name="Keywords" content="SAG,SAGWEB,Gestionale Web,e-commerce,Web 2.0,Vendite,Ordini On Line,Azienda Estesa, Multiazienta" />
<meta name="Keywords" content="ASP, SqlServer 2005,Fatture, Documenti trasporto, DDT, Prima nota, Listini digitali,Gestione documentale" />
<meta name="ROBOTS" content="INDEX,FOLLOW" />
<meta name="revisit-after" content="1 days">

<meta name="author" content="Ivan Onofri">
<meta name="copyright" content="All Software">
<meta http-equiv="content-language" content="IT">
<link rel="shortcut icon" type="image/x-icon" href="favicon.ico">
	<link rel="stylesheet" type="text/css" href="css/rotator.css">
	<link rel="stylesheet" type="text/css" href="css/loginsis.css">
	<link rel="stylesheet" type="text/css" href="css/style2012.css">

	
	<link rel="shortcut icon" href="favicon.ico">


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

IDvtipo2=clng("0" & request.querystring("IDvtipo2"))
expoqt=cint("0" & request.querystring("expoqt"))

schedaArt=request.querystring("schedaArt")
selebasket=cint("0" & request.querystring("selebasket"))
if selebasket=1 then
	sele="basket"
end if
%>
<!-- #INCLUDE FILE="INbase.asp" -->

<!-- #INCLUDE FILE="INfuncionasp.asp" -->

<!-- #INCLUDE FILE="INtopbarra.asp" -->

 <table id="mainregion" border="0" cellspacing="0" cellpadding="0" align="center">
    <tr>
      <td colspan="2" id="all"><div id="menu2">
	                                      </div>
        <table border="0" cellspacing="0" cellpadding="0" width="100%">
          <tr>
<%
Select Case page
	case ".asp" 
	%>
	<!-- #INCLUDE FILE="INlistcategoria.asp" -->
	<%
	if selebasket>0 then
		%>
		<!-- #INCLUDE FILE="INMainbasket.asp" -->
		<%
	else
		if schedaArt<>"" then
		%>
		<!-- #INCLUDE FILE="INMainscheda.asp" -->
		<%
		else
			if IDvtipo2=0 and expoqt=0 then
			%>
			<!-- #INCLUDE FILE="INMaincolumn.asp" -->
			<%
			else
			%>
			<!-- #INCLUDE FILE="INMainartlis.asp" -->
			<%
			end if
		end if
	end if%>
	<!-- #INCLUDE FILE="INRightcolumn.asp" -->
	<% 
	case "console.asp" 
	%>

	<!-- #INCLUDE FILE="INconsole.asp" -->
	
	<% 
	case "gestordini.asp" 
	%>
	<!-- #INCLUDE FILE="INlistcategoria.asp" -->

	<!-- #INCLUDE FILE="INgestordini.asp" -->
	
	<% 

end select
%>
		  </tr>
		</table>
	</td>
  </tr>
</table>
<div id="divblockpage" style="display:none; position:absolute; filter: alpha(opacity=70); -moz-opacity: 1.0; opacity: 1.0; background-color: #EEEEEE; top:0px; left:0px; width: 100%; height: 100%">
<div style="position:absolute; top:50%; left:50%;"><img border="0" src="images/ajax-loader.gif" width="50" height="50"></div>
</div>
</body>
</html>