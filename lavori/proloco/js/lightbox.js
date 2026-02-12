var tot_zoom = 0;
var alt_zoom = 0;
var lar_zoom = 0;
var alt_schermo = 0;
var lar_schermo = 0;
var delta_zoom = 150;
var rapporto_zoom = 0;
var html_zoom = "";
var zoom_visto = "nessuno";
var zoom_nuovo = "nessuno";
var status_zoom = "spento";
function attiva_zoom(f, nf) {
    tot_zoom = nf;
    with (document) {
        lar_schermo = getElementById('sfondo_zoom').clientWidth - delta_zoom;
        alt_schermo = getElementById('sfondo_zoom').clientHeight - delta_zoom;
        if (zoom_visto == "nessuno") {
            getElementById('sfondo_zoom').style.visibility = "visible";
            getElementById('box_zoom').style.visibility = "visible";
        }
        html_zoom = "<img src='" + img_zoom[f] + "' onload='javascript:calcola_dimensioni();' />";
        getElementById('passaggio').innerHTML = "" + html_zoom;
        if (f == 0)
            getElementById('icona_precedente').style.display = "none";
        if (f == nf - 1)
            getElementById('icona_successivo').style.display = "none";
        zoom_visto = f;
    }
}

function calcola_dimensioni() {
    with (document.getElementById('passaggio')) {
        lar_zoom = clientWidth;
        alt_zoom = clientHeight;
        rapporto_zoom = lar_zoom / alt_zoom;
    }
    adatta_zoom_foto();
}

function adatta_zoom_foto() {
    with (document) {
        if (status_zoom == "spento")
            getElementById('zoom').style.background = "url(" + img_zoom[zoom_visto] + ") center no-repeat";
        if (alt_zoom > alt_schermo) {
            alt_zoom = alt_schermo;
            lar_zoom = parseInt(alt_zoom * rapporto_zoom);
            getElementById('zoom').style.backgroundSize = "cover";
        }
        if (lar_zoom > lar_schermo) {
            lar_zoom = lar_schermo;
            alt_zoom = parseInt(lar_zoom / rapporto_zoom);
            getElementById('zoom').style.backgroundSize = "cover";
        }
        var mov_start_zoom = 60;
        var mov_end_zoom_lar = lar_zoom;
        var mov_end_zoom_alt = alt_zoom;
        var tempo_totale_zoom = 250;
        var frequenza_zoom = (1 / tempo_totale_zoom);
        var partenza_zoom = new Date().getTime();
        var tempo_zoom = setInterval(
          function () {
              var trascorso_zoom = new Date().getTime() - partenza_zoom;
              if (trascorso_zoom < tempo_totale_zoom) {
                  var f_zoom = trascorso_zoom * frequenza_zoom;
                  cnt_zoom_lar = Math.round(f_zoom * mov_end_zoom_lar - mov_start_zoom);
                  cnt_zoom_alt = Math.round(f_zoom * mov_end_zoom_alt - mov_start_zoom);
                  if (status_zoom == "spento") {
                      getElementById('zoom').style.width = mov_start_zoom + cnt_zoom_lar + "px";
                      getElementById('zoom').style.height = mov_start_zoom + cnt_zoom_alt + "px";
                  } else {
                      getElementById('zoom').style.width = mov_end_zoom_lar - cnt_zoom_lar + "px";
                      getElementById('zoom').style.height = mov_end_zoom_alt - cnt_zoom_alt + "px";
                  }
              } else {
                  clearInterval(tempo_zoom);
                  if (status_zoom == "spento") {
                      getElementById('zoom').style.width = mov_end_zoom_lar + "px";
                      getElementById('zoom').style.height = mov_end_zoom_alt + "px";
                      getElementById('box_icone').style.display = "block";
                      getElementById('box_dida').style.visibility = "visible";
                      getElementById('box_dida').innerHTML = "" + dida_zoom[zoom_visto];
                      status_zoom = "acceso";
                  } else {
                      getElementById('zoom').style.width = mov_start_zoom + "px";
                      getElementById('zoom').style.height = mov_start_zoom + "px";
                      getElementById('zoom').style.background = "#ffffff url(./img/loading.gif) center no-repeat";
                      getElementById('zoom').style.backgroundSize = "initial";
                      status_zoom = "spento";
                      attiva_zoom(zoom_nuovo, tot_zoom);
                  }
              }
          }, 10
        );
    }
}

function cambia_zoom(n) {
    zoom_nuovo = zoom_visto + n;
    with (document) {
        getElementById('box_dida').style.visibility = "hidden";
        getElementById('box_dida').innerHTML = "&nbsp;";
        getElementById('box_icone').style.display = "none";
        getElementById('icona_precedente').style.display = "block";
        getElementById('icona_successivo').style.display = "block";
        if (zoom_nuovo == 0)
            getElementById('icona_precedente').style.display = "none";
        if (zoom_nuovo == tot_zoom - 1)
            getElementById('icona_successivo').style.display = "none";
        zoom_visto = zoom_nuovo;
        adatta_zoom_foto();
    }
}

function chiudi_zoom() {
    with (document) {
        getElementById('sfondo_zoom').style.visibility = "hidden";
        getElementById('box_zoom').style.visibility = "hidden";
        getElementById('zoom').style.width = "60px";
        getElementById('zoom').style.height = "60px";
        getElementById('zoom').style.background = "#ffffff url(./img/loading.gif) center no-repeat";
        getElementById('box_dida').style.visibility = "hidden";
        getElementById('box_dida').innerHTML = "&nbsp;";
        getElementById('box_icone').style.display = "none";
        getElementById('icona_precedente').style.display = "block";
        getElementById('icona_successivo').style.display = "block";
        status_zoom = "spento";
        zoom_visto = "nessuno";
    }
}