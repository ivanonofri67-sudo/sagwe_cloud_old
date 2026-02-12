<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Proloco Airasca</title>
    <link href="css/stile.css" rel="stylesheet" type="text/css"/>
    <script src="js/common.js"></script>
    <script src="js/lightbox.js"></script>
    <script src="js/cookie.js"></script>
    <script type="text/javascript">function doOnOrientationChange(){var i=window.orientation;90==i||-90==i?(w=sh,h=sw):(w=sw,h=sh),document.cookie="resolution="+w+("devicePixelRatio"in window?","+devicePixelRatio:",1")+"; path=/",window.jQuery&&$("img").each(function(){var i=$(this).width(),e=$(this).attr("src");-1!=e.indexOf("___w")&&(fields="img="+e+"&w="+i+"&cw="+$(this).parent().width(),$.ajax({url:"image-mobile/image-mobile.php",type:"post",data:fields,success:function(i,e,t){itemnode=getxmldoc(t);var n=getxml(itemnode,"img_r");$(this).attr("src",n)}}))})}var sw1=screen.width,sh1=screen.height;sw1>sh1?(sw=sh1,sh=sw1):(sw=sw1,sh=sh1),window.addEventListener("orientationchange",doOnOrientationChange),document.cookie="resolution="+sw+("devicePixelRatio"in window?","+devicePixelRatio:",1")+"; path=/";</script>
</head>
<body onload="javascript:prepara('index','it',3,0,'kfB2buDVwCs');">
    <div class="assoluto totale" id="schermo">
        <div class="relativo centrato" id="capo">
            <div class="relativo" id="box_testata">
                <div class="relativo sfondo_marrone_00" id="box_logo_menu">
                <div class="rientro">
                    <div id="box_logo">
                    <img class="ratio desktop" src="./img/ratio_logo_desktop.png" alt="" title=""/>
                    <img class="mobile" src="./img/logo_proloco_airasca.png" width="43" height="60" alt="Logo Proloco Airasca" title="Logo Proloco Airasca"/>
                    <div class="content_ratio" id="box_payoff">&nbsp;</div>
                </div>
                <div class="separatore desktop">&nbsp;</div>
            </div>
            <div class="assoluto mobile cursore" id="box_icona_menu" onclick="javascript:gest_menu();">&nbsp;</div>
            <table class="box_lingue mobile">
                <tbody><tr>
                    <td><div class="icona_en" onclick="javascript:vai('./en/');">&nbsp;</div></td>
                </tr></tbody>
            </table>

            <div class="dos_re bianco sfondo_marrone_00" id="menu">
                <div class="relativo" id="menu_1"><span>Home</span></div>
                <div class="relativo box_smenu_off" id="menu_2"><span><a class="link_01" href="javascript:gest_smenu('2');" title="Eventi">Eventi</a></span><div class="smenu" id="sottomenu_2"><p><a class="link_01" href="./it/culturali.html" title="Cuturali">Culturali</a></p><p><a class="link_01" href="./it/ludici.html" title="Ludici">Ludici</a></p></div></div>
                <div class="relativo box_smenu_off" id="menu_3"><span><a class="link_01" href="javascript:gest_smenu('3');" title="Scuola di Equitazione">Il Territorio</a></span></div>
                <div class="relativo box_smenu_off" id="menu_4"><span><a class="link_01" href="javascript:gest_smenu('4');" title="Dove Mangiare">Dove Mangiare</a></span><div class="smenu" id="sottomenu_4"><p><a class="link_01" href="./it/ristoranti.html" title="Ristoranti">Ristoranti</a></p><p><a class="link_01" href="./it/bar.html" title="Bar">Bar</a></p></div></div>
                <div class="relativo box_smenu_off" id="menu_5"><span><a class="link_01" href="javascript:gest_smenu('5');" title="Dove Dormire">Dove Dormire</a></span><div class="smenu" id="sottomenu_5"><p><a class="link_01" href="./it/Hotel.html" title="Hotel">Hotel</a></p><p><a class="link_01" href="./it/beb.html" title="B&B">B&B</a></p></div></div>
                <div class="relativo box_smenu_off" id="menu_6"><span><a class="link_01" href="javascript:gest_smenu('6');" title="Parteners">Parteners</a></span><div class="smenu" id="sottomenu_6"><p><a class="link_01" href="./it/comercianti.html" title="Hotel">Commercianti</a></p><p><a class="link_01" href="./it/beb.html" title="Servizi">Servizi</a></p></div></div>
                <div class="relativo voce_menu_off" id="menu_7"><span><a class="link_01" href="it/news.html" title="News">News</a></span></div>
                <div class="relativo voce_menu_off" id="menu_8"><span><a class="link_01" href="it/contatti.html" title="Contatti">Contatti</a></span></div>
            </div>
            <div class="rientro">
                <div class="separatore desktop">&nbsp;</div>
                <table class="box_social desktop">
                    <tbody><tr>
                        <td><div class="box_fb" onclick="javascript:vai_esterno('https://www.facebook.com/prolocoairasca/');">&nbsp;</div></td>
                        <td><div class="box_yt" onclick="javascript:vai_esterno('https://www.youtube.com/user/prolocoairasca');">&nbsp;</div></td>
                    </tr></tbody>
                </table>
            </div>
        </div>
        <div class="desktop sfondo_marrone_01 opaco_00 invisibile" id="sfondo_sottomenu">&nbsp;</div>
        <div class="relativo" id="box_foto_testata">
            <img class="ratio" src="./img/ratio_foto_testata.png" alt="" title=""/>
            <div class="content_ratio">
                <div class="content_ratio slide_index" style="background: url(&quot;./img/slide/index/big/1.jpg&quot;) center top / cover; visibility: hidden; opacity: 0;" id="slide_index_0">&nbsp;</div>
                <div class="content_ratio fade slide_index" style="background: url(&quot;./img/slide/index/big/2.jpg&quot;) center top / cover; visibility: hidden; opacity: 0;" id="slide_index_1">&nbsp;</div>
                <div class="content_ratio fade slide_index" style="background: url(&quot;./img/slide/index/big/3.jpg&quot;) center top / cover; visibility: visible; opacity: 0.99;" id="slide_index_2">&nbsp;</div>
            </div>
            <table class="box_lingue desktop">
                <tbody><tr>
                    <td><div class="icona_en" onclick="javascript:vai('./en/');">&nbsp;</div></td>
                </tr></tbody>
            </table>
            <div class="assoluto dos_sb bianco maiuscolo" id="dida_testata">
                <span>LA PASSIONE PER IL PAESE</span>
            </div>
        </div>
    </div>




    <div class="relativo txt_centro sfondo_bianco" id="box_testo_home">
        <table class="relativo centrato">
            <tbody><tr>
                <td><h1 class="maiuscolo marrone_00 rob_bo titolo_home" id="titolo_home_00">Proloco Airasca</h1></td>
            </tr></tbody>

        </table>
        <div class="relativo box_testo">
            <p>La Proloco di Airasca nasce bla bla bla bla bla bla bla bla bla bla bla bla bla bla bla bla bla bla bla bla bla bla bla bla bla bla bla bla bla bla.</p><p>&nbsp;</p><p>&nbsp;</p><p>&nbsp;</p><p>&nbsp;</p><p>&nbsp;</p><p>&nbsp;</p><p>&nbsp;</p><p>&nbsp;</p><p>&nbsp;</p><p>&nbsp;</p>    		</div>
        </div>
        <div class="relativo grigio_00" id="box_fascia_news_video">
            <div class="relativo" id="box_news">
                <div class="box_news_video">
                <div class="box_foto_news_video">
                <img class="ratio" src="./img/ratio_foto_news_video.png" alt="" title=""/>
              <div class="content_ratio" id="sfondo_box_foto_news">
              </div>
            </div>
            <div class="box_testo_news_video">
              <img class="ratio ratio_testo_00" src="./img/ratio_testo_news_video_00.png" alt="" title="">
              <img class="ratio ratio_testo_01" src="./img/ratio_testo_news_video_01.png" alt="" title="">
              <div class="assoluto origine">
                <div class="testo_news_video">
                  <div class="titolo_box_news_video">News ed eventi</div>
                  <div class="elemento_news_video" id="box_slide_news_home">
                    <div></div>
                  </div>
                </div>
                <div class="box_icona_tagliata">
                  <img class="ratio" src="./img/ratio_quadro.png" alt="" title="">
                  <div class="content_ratio icona_tagliata_sx">
                    <p>+</p>
                  </div>
                </div>
              </div>
            </div>
            <div class="chiusura">&nbsp;</div>
          </div>
        </div>
        <div class="relativo" id="box_video">
          <div class="box_news_video">
            <div class="box_foto_news_video cursore" onclick="javascript:apri_video_home();">
              <img class="ratio" src="./img/ratio_foto_news_video.png" alt="" title="">
              <div class="content_ratio" style="background:url(https://i1.ytimg.com/vi/kfB2buDVwCs/mqdefault.jpg) center no-repeat;background-size:cover;">&nbsp;</div>
              <div class="content_ratio box_icona_video">&nbsp;</div>
              <div class="content_ratio invisibile sfondo_nero" id="box_frame_video"><iframe class="relativo largo" id="frame_video" src="https://www.youtube.com/embed/kfB2buDVwCs" frameborder="0" allowfullscreen=""></iframe></div>
            </div>
            <div class="box_testo_news_video">
              <img class="ratio ratio_testo_00" src="./img/ratio_testo_news_video_00.png" alt="" title="">
              <img class="ratio ratio_testo_01" src="./img/ratio_testo_news_video_01.png" alt="" title="">
              <div class="assoluto origine">
                <div class="testo_news_video">
                  <div class="titolo_box_news_video">Video</div>
                  <div class="elemento_news_video">
                    <h2><a class="link_02" href="javascript:apri_video_home();" title="Guarda il video">Francesco Aondio Bertero su Quality Cruiser a Vairano</a></h2>
                    <div><a class="link_02" href="javascript:apri_video_home();" title="Guarda il video"><p>Francesco Aondio Bertero e Quality Cruiser, ISH castrone baio del 2009 impegnati nel CIC di Vairano</p></a></div>
                  </div>
                </div>
                <div class="box_icona_tagliata">
                  <img class="ratio" src="./img/ratio_quadro.png" alt="" title="">
                  <div class="content_ratio icona_tagliata_dx">
                    <p>+</p>
                  </div>
                </div>
              </div>
            </div>
            <div class="chiusura">&nbsp;</div>
            <div class="box_chiudi invisibile cursore" id="chiudi_video_home" onclick="javascript:apri_video_home();">&nbsp;</div>
          </div>
        </div>
        <div class="chiusura">&nbsp;</div>
      </div>      <table class="relativo centrato" id="box_icona_gallery">
        <tbody><tr>
          <td>
            <div class="relativo">
              <img class="ratio" src="./img/ratio_icona_gallery.png" alt="" title="">
              <div class="content_ratio">
                <table class="relativo totale txt_centro">
                  <tbody><tr>
                    <td class="linea_icona"><div>&nbsp;</div></td>
                    <td id="icona_gallery">&nbsp;</td>
                    <td class="linea_icona"><div>&nbsp;</div></td>
                  </tr>
                </tbody></table>
              </div>
            </div>
          </td>
        </tr>
      </tbody></table>

      <div class="relativo" id="box_gallery">
<div class="box_titolo_gallery mobile"><img class="ratio" src="./img/ratio_titolo_gallery.png" alt="" title=""><div class="content_ratio sfondo_grigio_00"><table class="relativo totale txt_centro"><tbody><tr><td><div class="rob_bo maiuscolo marrone_01">Fotogallery</div><p>La Proloco di Airasca è bla bla bla bla bla bla bla bla bla bla bla bla bla bla bla.</p> </td></tr></tbody></table></div></div><div class="box_thumb_gallery" style="background:url(./a/media/f/fotogallery-homepage/concorso_completo_thumbfg.jpg);background-size:cover;"><img class="ratio" src="./img/ratio_thumb_gallery.png" alt="" title=""><div class="content_ratio sfondo_nero opaco_01 sfondo_zoom_thumb">&nbsp;</div><div class="content_ratio bianco maiuscolo box_dida_thumb"><table class="bianco largo txt_centro"><tbody><tr><td>Il Concorso Completo,  passione che da sempre ci accompagna</td></tr></tbody></table></div><div class="content_ratio icona_zoom icona_zoom_gallery" onclick="javascript:attiva_zoom(0,10);">&nbsp;</div></div><div class="box_thumb_gallery" style="background:url(./a/media/f/fotogallery-homepage/8E5A3278_thumbfg.jpg);background-size:cover;"><img class="ratio" src="./img/ratio_thumb_gallery.png" alt="" title=""><div class="content_ratio sfondo_nero opaco_01 sfondo_zoom_thumb">&nbsp;</div><div class="content_ratio bianco maiuscolo box_dida_thumb"><table class="bianco largo txt_centro"><tbody><tr><td>Gli allievi della Tenuta La Mandria si distinguono sempre sui campi di gara</td></tr></tbody></table></div><div class="content_ratio icona_zoom icona_zoom_gallery" onclick="javascript:attiva_zoom(1,10);">&nbsp;</div></div><div class="box_thumb_gallery" style="background:url(./a/media/f/fotogallery-homepage/cancello_thumbfg.jpg);background-size:cover;"><img class="ratio" src="./img/ratio_thumb_gallery.png" alt="" title=""><div class="content_ratio sfondo_nero opaco_01 sfondo_zoom_thumb">&nbsp;</div><div class="content_ratio bianco maiuscolo box_dida_thumb"><table class="bianco largo txt_centro"><tbody><tr><td>LA prolococcc</td></tr></tbody></table></div><div class="content_ratio icona_zoom icona_zoom_gallery" onclick="javascript:attiva_zoom(2,10);">&nbsp;</div></div><div class="box_thumb_gallery" style="background:url(./a/media/f/fotogallery-homepage/cavalli-liberi-durante-un-viaggio_thumbfg.jpg);background-size:cover;"><img class="ratio" src="./img/ratio_thumb_gallery.png" alt="" title=""><div class="content_ratio sfondo_nero opaco_01 sfondo_zoom_thumb">&nbsp;</div><div class="content_ratio bianco maiuscolo box_dida_thumb"><table class="bianco largo txt_centro"><tbody><tr><td>Cavalli al prato</td></tr></tbody></table></div><div class="content_ratio icona_zoom icona_zoom_gallery" onclick="javascript:attiva_zoom(3,10);">&nbsp;</div></div><div class="box_thumb_gallery" style="background:url(./a/media/f/fotogallery-homepage/mandriaelicottero_thumbfg.jpg);background-size:cover;"><img class="ratio" src="./img/ratio_thumb_gallery.png" alt="" title=""><div class="content_ratio sfondo_nero opaco_01 sfondo_zoom_thumb">&nbsp;</div><div class="content_ratio bianco maiuscolo box_dida_thumb"><table class="bianco largo txt_centro"><tbody><tr><td>Il complesso aziendale della Proloco di Airasca </td></tr></tbody></table></div><div class="content_ratio icona_zoom icona_zoom_gallery" onclick="javascript:attiva_zoom(4,10);">&nbsp;</div></div><div class="box_titolo_gallery desktop"><img class="ratio" src="./img/ratio_titolo_gallery.png" alt="" title=""><div class="content_ratio sfondo_grigio_00"><table class="relativo totale txt_centro"><tbody><tr><td><div class="rob_bo maiuscolo marrone_01">Fotogallery</div><p>Tenuta la Proloco è da sessant’anni sinonimo di passione cura e dedizione dedicate all’agricoltura, all’agriturismo e all’insegnamento dell’equitazione.</p> </td></tr></tbody></table></div></div><div class="box_thumb_gallery" style="background:url(./a/media/f/fotogallery-homepage/paddokcarlotta_thumbfg.jpg);background-size:cover;"><img class="ratio" src="./img/ratio_thumb_gallery.png" alt="" title=""><div class="content_ratio sfondo_nero opaco_01 sfondo_zoom_thumb">&nbsp;</div><div class="content_ratio bianco maiuscolo box_dida_thumb"><table class="bianco largo txt_centro"><tbody><tr><td>Un momento di relax dopo il lavoro per cavallo e cavaliere</td></tr></tbody></table></div><div class="content_ratio icona_zoom icona_zoom_gallery" onclick="javascript:attiva_zoom(5,10);">&nbsp;</div></div><div class="box_thumb_gallery" style="background:url(./a/media/f/fotogallery-homepage/rotoballe_thumbfg.jpg);background-size:cover;"><img class="ratio" src="./img/ratio_thumb_gallery.png" alt="" title=""><div class="content_ratio sfondo_nero opaco_01 sfondo_zoom_thumb">&nbsp;</div><div class="content_ratio bianco maiuscolo box_dida_thumb"><table class="bianco largo txt_centro"><tbody><tr><td>Il raccolto del fieno. Momento importantissimo per l'azienda  La Proloco di Candelo</td></tr></tbody></table></div><div class="content_ratio icona_zoom icona_zoom_gallery" onclick="javascript:attiva_zoom(6,10);">&nbsp;</div></div><div class="box_thumb_gallery" style="background:url(./a/media/f/fotogallery-homepage/sondafieno_thumbfg.jpg);background-size:cover;"><img class="ratio" src="./img/ratio_thumb_gallery.png" alt="" title=""><div class="content_ratio sfondo_nero opaco_01 sfondo_zoom_thumb">&nbsp;</div><div class="content_ratio bianco maiuscolo box_dida_thumb"><table class="bianco largo txt_centro"><tbody><tr><td>Il controllo dell'umidità residua del fieno dopo l'essicazione artificiale. Un'attento esame del prodotto garantisce la qualità del prodotto. </td></tr></tbody></table></div><div class="content_ratio icona_zoom icona_zoom_gallery" onclick="javascript:attiva_zoom(7,10);">&nbsp;</div></div><div class="box_thumb_gallery" style="background:url(./a/media/f/fotogallery-homepage/000-46_thumbfg.jpg);background-size:cover;"><img class="ratio" src="./img/ratio_thumb_gallery.png" alt="" title=""><div class="content_ratio sfondo_nero opaco_01 sfondo_zoom_thumb">&nbsp;</div><div class="content_ratio bianco maiuscolo box_dida_thumb"><table class="bianco largo txt_centro"><tbody><tr><td>Un gruppo di allieve alla fine di  uno stage alla Proloco</td></tr></tbody></table></div><div class="content_ratio icona_zoom icona_zoom_gallery" onclick="javascript:attiva_zoom(8,10);">&nbsp;</div></div><div class="box_thumb_gallery" style="background:url(./a/media/f/fotogallery-homepage/DSCI0493_thumbfg.jpg);background-size:cover;"><img class="ratio" src="./img/ratio_thumb_gallery.png" alt="" title=""><div class="content_ratio sfondo_nero opaco_01 sfondo_zoom_thumb">&nbsp;</div><div class="content_ratio bianco maiuscolo box_dida_thumb"><table class="bianco largo txt_centro"><tbody><tr><td>I giochi a cavallo del giovedì</td></tr></tbody></table></div><div class="content_ratio icona_zoom icona_zoom_gallery" onclick="javascript:attiva_zoom(9,10);">&nbsp;</div></div>        <div class="chiusura">&nbsp;</div>
      </div>
      <div class="relativo sfondo_bianco" id="box_affiliazioni">
        <div id="box_titolo_affiliazioni">
          <table class="relativo rob_re bianco maiuscolo sfondo_azzurro_00">
            <tbody><tr>
              <td>Affiliazioni</td>
            </tr>
          </tbody></table>
        </div>
        <div class="logo_affiliazione">
          <img src="./img/logo_coni.png" width="120" height="77" alt="Logo Coni Italia" title="Logo Coni Italia">
        </div>
        <div class="logo_affiliazione">
          <img src="./img/logo_fise.png" width="124" height="80" alt="Logo FISE" title="Logo FISE">
        </div>
      </div>

      <div class="relativo sfondo_marrone_02 grigio_00" id="box_footer">
        <div class="blocco_footer">
          <div class="box_footer">
            <img src="./img/logo_proloco_airasca_footer.png" width="201" height="81" alt="Logo Proloco Airasca" title="Logo Proloco Airasca">
          </div>
          <div class="box_footer blocco_footer_dw1">
            <div class="margine_footer">&nbsp;</div>
            <div class="rob_bo">Proloco Airasca</div>
            <br>
            <p>
              <span class="rob_bo">Indirizzo</span><br>
              via Roma 1<br>
              10060 Airasca (TO)<br>
            </p>
          </div>
          <div class="chiusura">&nbsp;</div>
        </div>
        <div class="blocco_footer blocco_footer_dw0">
          <div class="margine_footer">&nbsp;</div>
          <div class="box_footer">
            <p>
              <span class="rob_bo">Telefono &amp; Fax</span><br>
              +39 011.123456<br>

              Francesco: +39 333.333333<br>
              Betta: +39 333.333333<br>

              <br>
              <span class="rob_bo">E-mail:</span><br>
              <a class="link_02" href="mailto:info@prolocoairasca.it" title="info@prolocoairasca.it">info@prolocoairasca.it</a>
            </p>
          </div>
          <div class="box_footer blocco_footer_dw1">
            <div class="rob_bo">In evidenza</div>
            <br>
            <p class="maiuscolo">
<a class="link_02" href="it/PaliodeiBorghi.html" title="Palio dei Borghi">Palio dei Borghi</a><br>            </p>
            <br>
            <table class="box_social">
              <tbody><tr>
                <td><div class="box_fb" onclick="javascript:vai_esterno('https://www.facebook.com/prolocoairasca/');">&nbsp;</div></td>
                <td><div class="box_yt" onclick="javascript:vai_esterno('https://www.youtube.com/user/prolocoairasca');">&nbsp;</div></td>
              </tr>
            </tbody></table>
          </div>
          <div class="chiusura">&nbsp;</div>
        </div>
        <div class="chiusura">&nbsp;</div>
      </div>
      <div class="relativo sfondo_marrone_01 rob_re bianco txt_centro" id="box_dati_azienda">
        <p>Proloco Airasca <span class="desktop">&nbsp; - &nbsp;</span></p>
        <p>
          p.iva 1223331231 &nbsp;- &nbsp;
          <a class="link_02" href="javascript:vai_esterno('http://www.worklinecomputer.it');" title="Credits">credits</a> &nbsp;- &nbsp;
          <a class="link_02" href="./it/cookie-privacy.html" title="Cookies/Privacy">cookies/privacy</a>
        </p>
      </div>
<!--googleoff: index-->
      <div class="fisso nascosto" id="box_avviso_cookie" style="display: block;">
        <div class="relativo" id="avviso_cookie">
          Il nostro sito usa i cookies. Il sito contiene anche cookies di terze parti.<br>
      Per avere maggiori informazioni o limitarne l'uso  <a class="link_00" href="./it/cookie-privacy.html" title="Cookie/Privacy policy">clicca qui</a><br><br>
          <a class="link_00 testo_14 grassetto" href="JavaScript:doAccept();" title="Non mostrare più questo messaggio">Chiudi</a>
        </div>
      </div>
<!--googleon: index-->
    <div class="fisso cursore" id="pulsante_top" onclick="javascript:scorri_home('schermo');" title="Top">&nbsp;</div>
    </div>
    <div class="fisso totale origine sfondo_nero opaco_00 invisibile" id="sfondo_zoom">&nbsp;</div>
    <div class="fisso totale origine invisibile limitato" id="box_zoom">
      <div class="relativo centrato loader" id="zoom">
        <div class="relativo totale" id="box_icone">
          <div class="assoluto sfondo_bianco cursore" id="icona_chiudi" onclick="javascript:chiudi_zoom();">X</div>
          <div class="assoluto freccia cursore" id="icona_precedente" onclick="javascript:cambia_zoom(-1);">&lt;</div>
          <div class="assoluto freccia cursore" id="icona_successivo" onclick="javascript:cambia_zoom(1);">&gt;</div>
        </div>
        <div class="relativo bianco txt_centro sfondo_nero invisibile" id="box_dida">&nbsp;</div>
      </div>
    </div>
    <div class="fisso origine invisibile" id="passaggio">&nbsp;</div>  </div>
<script type="text/javascript">
  var img_zoom = new Array();
  var dida_zoom = new Array();
img_zoom[0] = "./a/media/f/fotogallery-homepage/concorso_completo.jpg";
dida_zoom[0] = "Il Concorso Completo,  passione che da sempre ci accompagna";
img_zoom[1] = "./a/media/f/fotogallery-homepage/8E5A3278.jpg";
dida_zoom[1] = "Gli allievi della Tenuta La prolocoairasca si distinguono sempre sui campi di gara";
img_zoom[2] = "./a/media/f/fotogallery-homepage/cancello.jpg";
dida_zoom[2] = "Uno degli ingressi della Tenuta La prolocoairasca ";
img_zoom[3] = "./a/media/f/fotogallery-homepage/cavalli-liberi-durante-un-viaggio.jpg";
dida_zoom[3] = "Cavalli al prato";
img_zoom[4] = "./a/media/f/fotogallery-homepage/mandriaelicottero.jpg";
dida_zoom[4] = "Il complesso aziendale della Tenuta La Mandria  ";
img_zoom[5] = "./a/media/f/fotogallery-homepage/paddokcarlotta.jpg";
dida_zoom[5] = "Un momento di relax dopo il lavoro per cavallo e cavaliere";
img_zoom[6] = "./a/media/f/fotogallery-homepage/rotoballe.jpg";
dida_zoom[6] = "Il raccolto del fieno. Momento importantissimo per l'azienda agricola Tenuta La  d";
img_zoom[7] = "./a/media/f/fotogallery-homepage/sondafieno.jpg";
dida_zoom[7] = "Il controllo dell'umidità residua del fieno dopo l'essicazione artificiale. Un'attento esame del prodotto garantisce la qualità del prodotto. ";
img_zoom[8] = "./a/media/f/fotogallery-homepage/000-46.jpg";
dida_zoom[8] = "Un gruppo di allieve alla fine di  uno stage alla ";
img_zoom[9] = "./a/media/f/fotogallery-homepage/DSCI0493.jpg";
dida_zoom[9] = "I giochi a cavallo del giovedì";
</script>

<!-- Statistiche Google Analytics -->
<script type="text/javascript">
  //(function(i,s,o,g,r,a,m){i['GoogleAnalyticsObject']=r;i[r]=i[r]||function(){
  //(i[r].q=i[r].q||[]).push(arguments)},i[r].l=1*new Date();a=s.createElement(o),
  //m=s.getElementsByTagName(o)[0];a.async=1;a.src=g;m.parentNode.insertBefore(a,m)
  //})(window,document,'script',' https://www.google-analytics.com/analytics.js','ga');
  //ga('create', 'UA-69480770-1', 'auto');
  //ga('send', 'pageview');
</script>

</body>
</html>
