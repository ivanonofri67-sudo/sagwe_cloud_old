<table id="topregion" border="0" cellspacing="0" cellpadding="0" align="center">
    <tr>
      <td id="logo"><a href="index.asp"><font size="7">SAG</font><font size="7"> 
		WEB</font></a><br /></td>
      <td id="hd_banner">	<!-- <a href="pagine.php?mv_arg=torneoamd"><img src="immagini/banner/torneo-ati-680x90.gif" alt="Torneo NEXT - ATI" width="680" height="90" border="0" /></a> -->
 
 
 
		</td>
    </tr>
<tr>
      <td colspan="2" id="menu_su_cerca">
<div align="center">
 
</div>
 
<div id="procontainer_blue">
	<div id="pronav_blue">
		<ul>
			<li><a href="index.asp" title="Home" <%if trim("" & sele)="" then response.write("class=""current""") end if%>><span>Home</span></a></li>
			<li><a href="info.asp?infotipo=chisiamo" title="Chi siamo" <%if trim("" & sele)="chisiamo" then response.write("class=""current""") end if%>><span>Chi Siamo</span></a></li>
		  <li><a href="info.asp?infotipo=faq" title="FAQ" <%if trim("" & sele)="faq" then response.write("class=""current""") end if%>><span>FAQ</span></a></li>
			<li><a href="info.asp?infotipo=pc" title="PERSONAL COMPUTER" <%if trim("" & sele)="pc" then response.write("class=""current""") end if%>><span>PERSONAL COMPUTER</span></a></li>
            <li><a href="info.asp?infotipo=server" title="SERVER" <%if trim("" & sele)="server" then response.write("class=""current""") end if%>><span>SERVER</span></a></li>
            <li><a href="info.asp?infotipo=contatti" title="CONTATTI" <%if trim("" & sele)="contatti" then response.write("class=""current""") end if%>><span>CONTATTI</span></a></li>
            <li><a href="info.asp?infotipo=rivenditori" title="Rivenditori" <%if trim("" & sele)="rivenditori" then response.write("class=""current""") end if%>><span>Rivenditori</span></a></li>			
			<%
				if len(request.cookies("www.workline.it")("bkqta"))>0 then
					arbkqta=split(request.cookies("www.workline.it")("bkqta"),"(*/*)")
					arbkprezzo=split(request.cookies("www.workline.it")("bkprezzo"),"(*/*)")
					totele=0
					totprezzo=0
					for xxtt=0 to ubound(arbkqta)
					'response.write("qta:" & ubound(arbkqta) & "-")
					'response.write("prz:" & ubound(arbkprezzo) & "-")
						totele=totele+cint("0" & arbkqta(xxtt))
						totprezzo=totprezzo+csng("0" & arbkprezzo(xxtt))*cint("0" & arbkqta(xxtt))
					next
					%>
			<li><a href="index.asp?selebasket=1" title="Carrello" <%if trim("" & sele)="basket" then response.write("class=""current""") end if%>><span>CARRELLO<font color="#FFFF66">(<%response.write(totele)%>) &euro;<%response.write(formatnumber(totprezzo,2))%></font></span></a></li>
					<%
				end if
			%>									
		</ul>
	<div id="shopbox">
	<a href="serchfly.asp?mv_custom_search=brand_profile&mv_order=&mv_arg=amd"><img src="images/shop_amd.jpg" alt="AMD shop" /></a>
	<a href="serchfly.asp?mv_custom_search=brand_profile&mv_order=&mv_arg=nvidia"><img src="images/shop_nvidia.jpg" alt="NVIDIA shop" /></a>
	<a href="serchfly.asp?mv_custom_search=brand_profile&mv_order=&mv_arg=sony"><img src="images/shop_vaio.jpg" alt="VAIO Store" /></a></div>
	</div>
</div>
 
	
<div id="logincontainer">
<div id="searchbox">
<fieldset id="cerca">
		<form id="quicksearch_form" name="quicksearch" action="serchfly.asp" method="POST" style="spacing:0px">
		    <input type="hidden" name="mv_order" value="category,brand,inactive,descrbreve">
		    <input type="hidden" name="mv_set_ordermode" value="">
		    <input type="hidden" name="mv_custom_search" value="toolbarsearch_profile">			
			<input id="searchfor" name="searchfor" type="text" value="Cerca..."  tabindex="10" onblur="if(this.value=='') this.value='Cerca...';" onfocus="if(this.value=='Cerca...') this.value='';" />
			<input id="bt_cerca" name="cerca" tabindex="11" value="cerca" type="image" src="images/bt_cerca.jpg" alt="cerca" title="cerca">
		</form>
</fieldset>
</div>
<div id="topnav" class="topnav"><img src="./images/utente.gif" alt="login" style="float:left; margin-right:5px; margin-top:-4px;" />
<%
if login=0 then

%> 
Effettua Login <a href="#" class="signin" onClick="$('#signin_menu').css('display','block');"><span>Login</span></a>  
	oppure <a class="link_green" href="newaccount.asp">Registrati!</a></div>
	
	
<fieldset id="signin_menu">
<p style="text-align: right; cursor:pointer">chiudi<img border="0" src="images/toggle_up_dark.png" width="13" height="13" onClick="$('#signin_menu').css('display','none');"></p>
	<form method="post" id="signin" name="box_login" action="index.asp">
		<input name="mv_login" value="login" type="hidden">
		<label for="username">Username</label>
		<input id="username" name="mv_username" value="" title="username" tabindex="4" type="text">
		</p>
		<p>
		<label for="password">Password</label>
		<input id="password" name="mv_password" value="" title="password" tabindex="5" type="password">
		</p>
		<p class="remember">
		<input id="signin_submit" name="invia" value="Login" tabindex="6" type="submit">
		</p>
		<p class="forgot"> <a id="link_passwordpersa" href="password_persa.asp">
		Password dimenticata?</a> </p>
	</form>
</fieldset>
<%else%>
	
	
	<div id="ute_menu2" class="ute_menu2">
	<div style="position:relative;float:left; top: 0px; left:0px; font-family: Arial; font-size: 1em;color:#666666">Utente: <b><%response.write(arlogin(0))%> </b></div>
	<div class="ute_tasto" onclick="location.href=''" >Anagrafica</div>
	<div class="ute_tasto" onclick="location.href='index.asp?page=gestordini'" >Gestione ordini</div>
	<%if cint("0" & livello)>5 then %>
	<div class="ute_tasto<%if page="console.asp" then response.write("sel") end if%>" onclick="location.href='index.asp?page=console'" >Console master</div>
	<%end if%>
	<div class="ute_tasto" onclick="location.href='index.asp?mv_logout=logout'" >Esci</div>
	</div>
	
	<%if expoqt=1 then %>
	<div style="position:relative;cursor:pointer; float:left; top: 0px; left:60px;background-color: #ff3300; font-family: Arial; font-size: 1em;color:#000000" onclick="location.href='index.asp?expoqt=0'">IN EXPO</div>
	<%else%>
	<div style="position:relative;cursor:pointer; float:left; top: 0px; left:60px;background-color: #669900; font-family: Arial; font-size: 1em;color:#000000" onclick="location.href='index.asp?expoqt=1'">TUTTO</div>
	<%end if%>
<%end if%>




</div>
      </td>
    </tr>
  </table>