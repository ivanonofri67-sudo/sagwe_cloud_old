<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">

<html>
<head>
    <meta http-equiv="Content-Language" content="it">
    <meta http-equiv="Content-Type" content="text/html;charset=iso-8859-1">
    <title>Work line computer  - Vendita Assistenza Informatica Hardware Software Grafica Siti Internet Airasca </title>
	<meta name="description" content="Azienda specializzata nella vendita ed assistenza di materiale per l'informatica a Airasca, servizi di web design e progettazione software personalizzati, vendita assistenza informatica grafica web design siti internet"/>
    <meta name="keywords" content="Assistenza, Vendita, Networking, Accessori, ACCESSORI_, ADD-ON_, Alimentatori, batteria_, Batterie, Borse, Cabinet / Case, Cavi e Accessori, Console, Consumabile, Cpu-Fan, CTRL Scsi-Sata-IDE-SAS, Cuffie - Microfoni, DATARECOVE_, DAT_, Decoder, DIGITUS_, Disk Drive, DPF Digital Photo Frame, DVD-Rom, Fax, Fine Serie / Rigenerati, Firewall, Fotocamere, Game-Pad, Gruppi di Continuita', Hard Disk, HP_, HTPC e Accessori, HUB_, INTELRACK_, KVM Console, Kvm Switch, M.O. ECC_, M.O_, Main Board, MAINBOARD_, Masterizzatori, MASTERIZZ_, Memorie Corsair, Memorie Flash, Memorie OCZ, Memorie Ram, Memorie Ram Apple, Mini-PC, Barebone, Modding, Modem, Monitor, Mouse, Mouse Pad, MP3 Player, Multimedia, NASTRI_, NAS_, Navigatori Satellitari, Networking, Notebook, Notebook Accessori, Palmari, Palmari Accessori, PC Compaq_, PC MSI, PC NEXT, Pc Sony, PC Zotac, PC2, PCHP_, Personal Computer, Personal Computer Acer, Personal Computer Asus, Personal Computer Foxconn, Processori, Proiettori, Rack Case 19, Rack Case 19 Accessori, Rack Server MSI, Rack Server Supermicro, Rack Server Tyan, RIMOVIBILI_, Scanner, Schede Audio, Schede di Rete, Schede Tv Acquisizione, Schede Video, Servers, SERVER_, SK. SCSI_, SK.VIDEO_, SODIMM_, Software, SONYDAT_, SONYMONIT_, SONY_, Speaker, Stampanti, Storage Bay/Nas, Supercomputer, Supporti scrivibili, SWITCH_, Tastiere, Telefonia, Televisori LCD, Toner, Videocamere, VoIP, Web Cam, WEB_, WIN_, Workstation, Workstation, Workstations, _, , 3Com, 3Ware, A-Head, Acer, Adaptec, Add-On, ADDON, Adobe, Aic, Amd, Amw, Antec, AOPEN, Apc, Apple, Artic, AsRock, Asus, Aten, Ati Technology, Atlantis Land, ATP Electronics, AVC, BenQ, Blu Power, BlueH Tecnology, Boogie Bug, Canon, Case, Chieftec, Cnet, Cooler Master, CoolJag, Corsair, Creative, CyberLink, D-Link, Datalogic, Defenx, Delta, Di Fusion, Digicom, Digitus, ECS, EPOX, Epson, Ever Case, EVGA, Fan Cpu, Foxconn, Freecom, FSP Fortron, Fujitsu, Fujitsu, Gainward, Geil, Gigabyte, Guillemot, Hanns.G, Hannspree, Hiper, Hitachi, HP, HQ, Hyundai, I-Ink, Ibm/Hitachi, Icy Dock, Intel, Iomega, JAMIC, Jnc, Keomo, Kingmax, Kingston, Konnet, Labtec, Leadtek, LG Electronics, Logitech, LSI, Manodopera, Matrox, Maxtor, Microdowell, Microsoft, MIMO_, Movida, MSI Microstar, Nec, Netgear,  NILOX, Nintendo, NVIDIA, OCZ Technology, Oem, Palm, Pataco, Patriot, Philips, Pioneer, Plextor, Pny, Qimonda, RAM, REALM_, ROCKW_, Ronin, Route, S3, SafeWay, Samsung, Sanyo, Sapphire, Seagate, Snt, SoftJob, Sony, Sony Optiarc, Spire, SSI, Supermicro, Swissgear, Symantec, Targus, Techsolo Ms Tech, Thermaltake, Thrusmaster, Tom Tom, Toshiba, TwinHan, Tyan, U-Rack, Ulan, UMAX_, US Robotics, Vdata, Verbatim, WesternDigital, XFX, Yeong Yang, Zalman, zerozero39, Zippy, Zoltrix, Zotac, Zyxel, ">
	<meta name="author" content="Ivan Onofri">
	<meta name="ROBOTS" content="INDEX,FOLLOW" />
	<meta name="revisit-after" content="1 days">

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
			if IDvtipo2=0 then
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