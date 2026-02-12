/** effetti per l'elenco righe:
    quando clicco sull'anno visualizza l'elenco fatture corrispondente
 */

function console_utentilist_onclick (e) {
    var dl = jQuery(e.target.parentNode).find('.dl');
    dl.toggle();
    if (dl.height()>300) {
        dl.css({'height':'300px', 'overflow-y':'scroll'});
    }
}


jQuery(document).bind("ready", function(e) {
    jQuery("#console_utentilist .y .yy").bind("click", console_utentilist_onclick);
    jQuery("#console_utentilist .y .dl").hide();
});
