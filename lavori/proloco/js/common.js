// riconoscimento browser
var browser = navigator.appName;
var b_versione = navigator.appVersion;
var versione = parseFloat(b_versione);
if (browser == "Netscape" || browser == "Opera")
    br = "ns";
else if (versione == 5)
    br = "ns";
else
    br = "ie";
// funzione detect mobile
var mobile = "no";
var isMobile = {
    Android: function () { return navigator.userAgent.match(/Android/i); },
    BlackBerry: function () { return navigator.userAgent.match(/BlackBerry/i); },
    iOS: function () { return navigator.userAgent.match(/iPhone|iPad|iPod/i); },
    Opera: function () { return navigator.userAgent.match(/Opera Mini/i); },
    Windows: function () { return navigator.userAgent.match(/IEMobile/i); },
    any: function () { return (isMobile.Android() || isMobile.BlackBerry() || isMobile.iOS() || isMobile.Opera() || isMobile.Windows()); }
};
if (isMobile.any()) mobile = "si";
if (mobile == "si") {
      window.addEventListener("load", function () {
        setTimeout(function () {
            window.scrollTo(0, 1);
        }, 0);
    });
}
window.addEventListener("resize", function misura_schermo() {
    lar_schermo = document.getElementById('schermo').clientWidth;
}, false);
window.addEventListener('orientationchange', function misura_schermo() {
    lar_schermo = document.getElementById('schermo').clientWidth;
}, false);
// funzione per destinazione pagina con JS
function vai(pg) {
    document.location = "" + pg;
}
// Variabili per link esterno
function vai_esterno(lk) {
    window.open("" + lk);
}
// Variabili e funzioni x menu responsive
var status_menu = "spento";
function gest_menu() {
    with (document.getElementById('menu').style) {
        if (status_menu == "spento") {
            display = "block";
            status_menu = "acceso";
        } else {
            if (status_smenu != "spento")
                gest_smenu("" + status_smenu);
            display = "none";
            status_menu = "spento";
        }
    }
}
// Variabili e funzioni x video home
var status_video_home = "spento";
function apri_video_home() {
    with (document) {
        if (status_video_home == "spento") {
            var html_video = "<iframe class='relativo largo' id='frame_video' src='https://www.youtube.com/embed/" + video_home + "' frameborder='0' allowfullscreen></iframe>";
            getElementById('box_frame_video').innerHTML = "" + html_video;
            getElementById('frame_video').style.visibility = "visible";
            getElementById('chiudi_video_home').style.visibility = "visible";
            status_video_home = "acceso";
        } else {
            getElementById('frame_video').style.visibility = "hidden";
            getElementById('chiudi_video_home').style.visibility = "hidden";
            getElementById('box_frame_video').innerHTML = "&nbsp;";
            status_video_home = "spento";
        }
    }
}
// Variabili e funzioni x video home
var status_video_news = "spento";
function apri_video(vd) {
    with (document) {
        if (status_video_news == "spento") {
            var html_video = "<iframe class='relativo largo' id='frame_video' src='https://www.youtube.com/embed/" + vd + "' frameborder='0' allowfullscreen></iframe>";
            getElementById('video_youtube').innerHTML = "" + html_video;
            getElementById('video_zoom').style.visibility = "visible";
            status_video_news = "acceso";
        } else {
            getElementById('video_zoom').style.visibility = "hidden";
            getElementById('video_youtube').innerHTML = "&nbsp;";
            status_video_news = "spento";
        }
    }
}
// Variabili e funzioni x gestione sottomenu
var status_smenu = "spento";
function gest_smenu(sm) {
    with (document) {
        if (status_smenu == "spento") {
            getElementById('menu_' + sm).className = "box_smenu_on";
            if (lar_schermo > 799)
                getElementById('sottomenu_' + sm).style.top = getElementById('menu_' + sm).offsetTop + 6 + "px";
            getElementById('sottomenu_' + sm).style.display = "block";
            getElementById('sfondo_sottomenu').style.visibility = "visible";
            status_smenu = "" + sm;
        } else {
            getElementById('menu_' + status_smenu).className = "box_smenu_off";
            if (lar_schermo > 799)
                getElementById('sottomenu_' + status_smenu).style.top = "0px";
            getElementById('sottomenu_' + status_smenu).style.display = "none";
            getElementById('sfondo_sottomenu').style.visibility = "hidden";
            if (status_smenu != sm) {
                getElementById('menu_' + sm).className = "box_smenu_on";
                if (lar_schermo > 799)
                    getElementById('sottomenu_' + sm).style.top = getElementById('menu_' + sm).offsetTop + 6 + "px";
                getElementById('sottomenu_' + sm).style.display = "block";
                getElementById('sfondo_sottomenu').style.visibility = "visible";
                status_smenu = "" + sm;
            } else
                status_smenu = "spento";
        }
    }
}

// Variabili per scrollbar e top page
window.onscroll = controlla_top;
function controlla_top() {
    if (br != "ie")
        page_scroll = window.pageYOffset;
    else
        page_scroll = documentElement.scrollTop;
    with (document) {
        if (page_scroll > getElementById('schermo').clientHeight)
            getElementById('pulsante_top').style.visibility = "visible";
        else
            getElementById('pulsante_top').style.visibility = "hidden";
    }
}
// Variabili e funzioni preparazione e caricamenti pagina e sfondi
var caricamento = "iniziato";
var pagina = "";
var lingua = "";
var video_home = "";
var animazione = "spenta";
var lar_schermo = 0;
var alt_schermo = 0;
var orientamento = "";
function prepara(par_1, par_2, par_3, par_4, par_5) {
    with (document) {
        lar_schermo = getElementById('schermo').clientWidth;
        alt_schermo = getElementById('schermo').clientHeight;
        pagina = "" + par_1;
        lingua = "" + par_2;
        n_slide = par_3;
        if (n_slide > 0) {
            if (n_slide > 1)
                azione_slide = "auto";
            cambia_slide();
        }
        switch (pagina) {
            case "contatti":
                var html_mappa = "<iframe src='https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d44718.01346100015!2d8.129772999999993!3d45.53270399999954!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x4786247845f259df%3A0xb88e12755c16f1a0!2sTENUTA+LA+MANDRIA!5e0!3m2!1sit!2sit!4v1400660746912' width='100%' height='100%' frameborder='0' style='border:0'></iframe>";
                document.getElementById('box_mappa').innerHTML = "" + html_mappa;
                var html_meteo = "<iframe class='sfondo_bianco' src='https://www.meteo.it/mymeteo/widget/public/it/widget_7gg.shtml?i=96012&mt=1&r=1&f=Arial' width='100%' height='327px' frameborder='0' scrolling='no'></iframe>";
                document.getElementById('meteo').innerHTML = "" + html_meteo;


                break;
            case "index":
                n_slide_news = par_4;
                if (n_slide_news > 0) {
                    if (n_slide_news > 1)
                        azione_slide_news = "auto";
                    cambia_slide_news();
                }
                video_home = "" + par_5;
                var html_video = "<iframe class='relativo largo' id='frame_video' src='https://www.youtube.com/embed/" + video_home + "' frameborder='0' allowfullscreen></iframe>";
                getElementById('box_frame_video').innerHTML = "" + html_video;
                break;
                /* case "template_pagina_interna":
                   video_home = ""+par_4;
                   var html_video = "<iframe class='relativo largo' id='frame_video' src='https://www.youtube.com/embed/"+video_home+"' frameborder='0' allowfullscreen></iframe>";
                   getElementById('box_frame_video').innerHTML = ""+html_video;
                 break;*/
        }
    }
    caricamento = "finito";
}

// Variabili e funzioni slideshow
var n_slide = 0;
var slide_vista = "nessuna";
var slide_nuova = "nessuna";
var slide_sfondi = "";
var azione_slide = "nessuna";
var restart_slide = "";
var animazione_slide = "spenta";
function avvia_slideshow() {
    if (azione_slide == "manuale") {
        clearTimeout(restart_slide);
        azione_slide = "auto";
    }
    slide_sfondi = setInterval('cambia_slide()', 7500);
}
function cambia_slide(n) {
    if (animazione_slide == "spenta") {
        with (document) {
            if (!isNaN(n)) {
                clearInterval(slide_sfondi);
                clearTimeout(restart_slide);
                azione_slide = "manuale";
            }
            animazione_slide = "accesa";
            var mov_start_slide = 0;
            var mov_end_slide = 99;
            var tempo_totale_slide = 1000;
            if (azione_slide == "auto") {
                if (slide_vista == "nessuna")
                    slide_nuova = 0;
                else
                    slide_nuova = slide_vista + 1;
                if (slide_nuova >= n_slide)
                    slide_nuova = 0;
            }
            if (azione_slide == "manuale") {
                if (slide_vista == "nessuna")
                    slide_vista = 0;
                slide_nuova = slide_vista + n;
            }
            if (azione_slide == "nessuna")
                slide_nuova = 0;
            getElementById('slide_' + pagina + '_' + slide_nuova).style.visibility = "visible";
            var frequenza_slide = (1 / tempo_totale_slide);
            var partenza_slide = new Date().getTime();
            var tempo_slide = setInterval(
              function () {
                  var trascorso_slide = new Date().getTime() - partenza_slide;
                  if (trascorso_slide < tempo_totale_slide) {
                      var f_slide = trascorso_slide * frequenza_slide;
                      cnt_slide = Math.round(f_slide * mov_end_slide - mov_start_slide);
                      if (cnt_slide < 10) {
                          getElementById('slide_' + pagina + '_' + slide_nuova).style.opacity = ".0" + cnt_slide;
                      } else if (cnt_slide > 89) {
                          if (slide_vista != "nessuna")
                              getElementById('slide_' + pagina + '_' + slide_vista).style.opacity = ".0" + (mov_end_slide - cnt_slide);
                      } else {
                          getElementById('slide_' + pagina + '_' + slide_nuova).style.opacity = "." + cnt_slide;
                          if (slide_vista != "nessuna")
                              getElementById('slide_' + pagina + '_' + slide_vista).style.opacity = "." + (mov_end_slide - cnt_slide);
                      }
                      getElementById('slide_' + pagina + '_' + slide_nuova).style.filter = "alpha(opacity=" + cnt_slide + ")";
                      if (slide_vista != "nessuna")
                          getElementById('slide_' + pagina + '_' + slide_vista).style.filter = "alpha(opacity=" + (mov_end_slide - cnt_slide) + ")";
                  } else {
                      clearInterval(tempo_slide);
                      getElementById('slide_' + pagina + '_' + slide_nuova).style.opacity = "." + mov_end_slide;
                      getElementById('slide_' + pagina + '_' + slide_nuova).style.filter = "alpha(opacity=" + mov_end_slide + ")";
                      if (slide_vista != "nessuna") {
                          getElementById('slide_' + pagina + '_' + slide_vista).style.opacity = ".0";
                          getElementById('slide_' + pagina + '_' + slide_vista).style.filter = "alpha(opacity=0" + mov_start_slide + ")";
                          getElementById('slide_' + pagina + '_' + slide_vista).style.visibility = "hidden";
                      }
                      if (slide_vista == "nessuna" && azione_slide == "auto")
                          avvia_slideshow();
                      slide_vista = slide_nuova;
                      if (azione_slide == "manuale")
                          restart_slide = setTimeout('avvia_slideshow()', 5000);
                      animazione_slide = "spenta";
                  }
              }, 10
            );
        }
    }
}

// Variabili e funzioni slideshow news
var n_slide_news = 0;
var slide_news_vista = "nessuna";
var slide_news_nuova = "nessuna";
var slide_news_sfondi = "";
var azione_slide_news = "nessuna";
var restart_slide_news = "";
var animazione_slide_news = "spenta";
function avvia_slideshow_news() {
    if (azione_slide_news == "manuale") {
        clearTimeout(restart_slide_news);
        azione_slide_news = "auto";
    }
    slide_news_sfondi = setInterval('cambia_slide_news()', 10000);
}
function cambia_slide_news(n) {
    if (animazione_slide_news == "spenta") {
        with (document) {
            if (!isNaN(n)) {
                clearInterval(slide_news_sfondi);
                clearTimeout(restart_slide_news);
                azione_slide_news = "manuale";
            }
            animazione_slide_news = "accesa";
            var mov_start_slide_news = 0;
            var mov_end_slide_news = 99;
            var tempo_totale_slide_news = 1000;
            if (azione_slide_news == "auto") {
                if (slide_news_vista == "nessuna")
                    slide_news_nuova = 0;
                else
                    slide_news_nuova = slide_news_vista + 1;
                if (slide_news_nuova >= n_slide_news)
                    slide_news_nuova = 0;
            }
            if (azione_slide_news == "manuale") {
                if (slide_news_vista == "nessuna")
                    slide_news_vista = 0;
                slide_news_nuova = slide_news_vista + n;
            }
            if (azione_slide_news == "nessuna")
                slide_news_nuova = 0;
            getElementById('slide_news_' + slide_news_nuova).style.visibility = "visible";
            getElementById('slide_foto_news_' + slide_news_nuova).style.visibility = "visible";
            var frequenza_slide_news = (1 / tempo_totale_slide_news);
            var partenza_slide_news = new Date().getTime();
            var tempo_slide_news = setInterval(
              function () {
                  var trascorso_slide_news = new Date().getTime() - partenza_slide_news;
                  if (trascorso_slide_news < tempo_totale_slide_news) {
                      var f_slide_news = trascorso_slide_news * frequenza_slide_news;
                      cnt_slide_news = Math.round(f_slide_news * mov_end_slide_news - mov_start_slide_news);
                      if (cnt_slide_news < 10) {
                          getElementById('slide_news_' + slide_news_nuova).style.opacity = ".0" + cnt_slide_news;
                          getElementById('slide_foto_news_' + slide_news_nuova).style.opacity = ".0" + cnt_slide_news;
                      } else if (cnt_slide_news > 89) {
                          if (slide_news_vista != "nessuna") {
                              getElementById('slide_news_' + slide_news_vista).style.opacity = ".0" + (mov_end_slide_news - cnt_slide_news);
                              getElementById('slide_foto_news_' + slide_news_vista).style.opacity = ".0" + (mov_end_slide_news - cnt_slide_news);
                          }
                      } else {
                          getElementById('slide_news_' + slide_news_nuova).style.opacity = "." + cnt_slide_news;
                          getElementById('slide_foto_news_' + slide_news_nuova).style.opacity = "." + cnt_slide_news;
                          if (slide_news_vista != "nessuna") {
                              getElementById('slide_news_' + slide_news_vista).style.opacity = "." + (mov_end_slide_news - cnt_slide_news);
                              getElementById('slide_foto_news_' + slide_news_vista).style.opacity = "." + (mov_end_slide_news - cnt_slide_news);
                          }
                      }
                      getElementById('slide_news_' + slide_news_nuova).style.filter = "alpha(opacity=" + cnt_slide_news + ")";
                      getElementById('slide_foto_news_' + slide_news_nuova).style.filter = "alpha(opacity=" + cnt_slide_news + ")";
                      if (slide_news_vista != "nessuna") {
                          getElementById('slide_news_' + slide_news_vista).style.filter = "alpha(opacity=" + (mov_end_slide_news - cnt_slide_news) + ")";
                          getElementById('slide_foto_news_' + slide_news_vista).style.filter = "alpha(opacity=" + (mov_end_slide_news - cnt_slide_news) + ")";
                      }
                  } else {
                      clearInterval(tempo_slide_news);
                      getElementById('slide_news_' + slide_news_nuova).style.opacity = "." + mov_end_slide_news;
                      getElementById('slide_foto_news_' + slide_news_nuova).style.opacity = "." + mov_end_slide_news;
                      getElementById('slide_news_' + slide_news_nuova).style.filter = "alpha(opacity=" + mov_end_slide_news + ")";
                      getElementById('slide_foto_news_' + slide_news_nuova).style.filter = "alpha(opacity=" + mov_end_slide_news + ")";
                      if (slide_news_vista != "nessuna") {
                          getElementById('slide_news_' + slide_news_vista).style.opacity = ".0";
                          getElementById('slide_foto_news_' + slide_news_vista).style.opacity = ".0";
                          getElementById('slide_news_' + slide_news_vista).style.filter = "alpha(opacity=0" + mov_start_slide_news + ")";
                          getElementById('slide_foto_news_' + slide_news_vista).style.filter = "alpha(opacity=0" + mov_start_slide_news + ")";
                          getElementById('slide_news_' + slide_news_vista).style.visibility = "hidden";
                          getElementById('slide_foto_news_' + slide_news_vista).style.visibility = "hidden";
                      }
                      if (slide_news_vista == "nessuna" && azione_slide_news == "auto")
                          avvia_slideshow_news();
                      slide_news_vista = slide_news_nuova;
                      if (azione_slide_news == "manuale")
                          restart_slide_news = setTimeout('avvia_slideshow_news()', 5000);
                      animazione_slide_news = "spenta";
                  }
              }, 10
            );
        }
    }
}
// funzione scroll contenuti
function scorri_home(b) {
    with (document) {
        if (br != "ie")
            page_scroll = window.pageYOffset;
        else
            page_scroll = documentElement.scrollTop;
        inizio_scroll = page_scroll;
        fine_scroll = getElementById('' + b).offsetTop;
        delta_scroll = fine_scroll - page_scroll;
        muovi_scroll(delta_scroll);
    }
}
function muovi_scroll(ds) {
    with (document) {
        var scp_start = 0;
        var scp_end = ds;
        var tempo_totale_scp = 500;
        var frequenza_scp = (1 / tempo_totale_scp);
        var partenza_scp = new Date().getTime();
        var tempo_scp = setInterval(
          function () {
              var trascorso_scp = new Date().getTime() - partenza_scp;
              if (trascorso_scp < tempo_totale_scp) {
                  var f = trascorso_scp * frequenza_scp;
                  cnt_scp = Math.round(f * scp_end - scp_start);
                  scp_temp = inizio_scroll + cnt_scp;
                  window.scrollTo(0, scp_temp);
              } else {
                  clearInterval(tempo_scp);
                  window.scrollTo(0, fine_scroll);
              }
          }, 10
        );
    }
}
function vai_top() {
    if (br != "ie")
        page_scroll = window.pageYOffset;
    else
        page_scroll = documentElement.scrollTop;
    alza_pagina();
}
function alza_pagina() {
    with (document) {
        var scp_start = 0;
        var scp_end = page_scroll;
        var tempo_totale_scp = 500;
        var frequenza_scp = (1 / tempo_totale_scp);
        var partenza_scp = new Date().getTime();
        var tempo_scp = setInterval(
          function () {
              var trascorso_scp = new Date().getTime() - partenza_scp;
              if (trascorso_scp < tempo_totale_scp) {
                  var f = trascorso_scp * frequenza_scp;
                  cnt_scp = Math.round(f * scp_end - scp_start);
                  scp_temp = scp_end - cnt_scp;
                  window.scrollTo(0, scp_temp);
              } else {
                  clearInterval(tempo_scp);
                  window.scrollTo(0, 0);
              }
          }, 10
        );
    }
}
// Variabili e funzioni x gestione modulo di contatto
var msg_alert = "nessuno";
function accendi_led(t, stile) {
    document.getElementById(stile).style.color = t ? "#ff0000" : "#ffffff";
    return t ? 1 : 0;
}
function contmail(o) {
    emailaddr = o.value;
    filtro = /^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-]{2,})+\.)+([a-zA-Z0-9]{2,})+$/;
    if (!filtro.test(emailaddr)) {
        o.value = o.defaultValue;
        avvisa('errore_mail');
    }
}
function invia() {
    with (document.forms["modulo_info"]) {
        if (
			  accendi_led(nome.value == "", "led_00")
			  + accendi_led(cognome.value == "", "led_01")
			  + accendi_led(email.value == "", "led_02")
			  + accendi_led(messaggio.value == "", "led_03")
			  + accendi_led(check.value == "", "led_04")
		)
            avvisa('errore_dati');
        else {
            invia_contatti_ajax();
            reset();
        }
    }
}
function invia_prenotazione() {
    with (document.forms["prenotazione"]) {
        if (
			  accendi_led(nome.value == 0, "led_01")
			  + accendi_led(email.value == "", "led_03")
			  + accendi_led(messaggio.value == "", "led_04")
			  + accendi_led(check.value == "", "led_05")
		)
            avvisa('errore_dati');
        else {
            invia_prenotazione_ajax();
            reset();
        }
    }
}
function cancella() {
    document.forms["modulo_info"].reset();
}
function avvisa(f) {
    with (document) {
        getElementById('schermo_avviso').style.visibility = "visible";
        getElementById('' + f).style.display = "block";
        msg_alert = "" + f;
        tempo_avviso = setTimeout('chiudi_avviso()', 7500);
    }
}
function chiudi_avviso() {
    with (document) {
        getElementById('' + msg_alert).style.display = "none";
        getElementById('schermo_avviso').style.visibility = "hidden";
        msg_alert = "nessuno";
    }
}
function invia_contatti_ajax() {
    var submit_ = './php/ajax_modulo_contatti.php';
    with (document.forms["modulo_info"]) {
        http('POST', submit_, conferma_contatti_ajax, {
            'mode': 'contatto',
            'nome': nome.value,
            'cognome': cognome.value,
            'email': email.value,
            'telefono': telefono.value,
            'messaggio': messaggio.value,
            'check': check.value,
        });
    }
}
function invia_prenotazione_ajax() {
    var submit_ = './php/ajax_modulo_prenotazione.php';
    with (document.forms["prenotazione"]) {
        http('POST', submit_, prenotazione_ajax, {
            'mode': 'contatto',
            'nome': nome.value,
            'email': email.value,
            'messaggio': messaggio.value,
            'check': check.value,
        });
    }
}
function conferma_contatti_ajax(data) {
    switch (data) {
        case 'errore_captcha':
            avvisa('errore_captcha');
            break;
        case 'conferma':
            avvisa('conferma');
            break;
    }
}
function prenotazione_ajax(data) {
    switch (data) {
        case 'errore_captcha':
            avvisa('errore_captcha');
            break;
        case 'conferma':
            avvisa('conferma');
            document.location = "./conferma_prenotazione.php?lang=it";
            break;
    }
}