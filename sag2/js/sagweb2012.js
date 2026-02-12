$(function() {
opedoc();

});

function opedoc() {
	$.datepicker.setDefaults($.datepicker.regional['it']);
	$(".data:input").datepicker();
	
	$(":text").css('border','none');
	$(":text").focus(function () {
		$(this).addClass("highLightInput");	
	});
	$(":text").blur(function () {
		$(this).removeClass("highLightInput");
		concampi(this);
	});

	// impostare enter come tab
	//$("input").addClass("enter");//se necessario, rimuovere questa linea e assegnare la class="enter" ai soli campi sui quali si desidera trasformare enter in tab    
	//$("select").addClass("enter"); //se necessario, rimuovere questa linea e assegnare la class="enter" ai soli campi sui quali si desidera trasformare enter in tab
	//$("password").addClass("enter"); //se necessario, rimuovere questa linea e assegnare la class="enter" ai soli campi sui quali si desidera trasformare enter in tab
	if ($.browser.mozilla) {
		$(".enter").keypress(checkForEnter);
	} else {
		$(".enter").keydown(checkForEnter);
	};

	if ($.browser.mozilla) {
		$(".numeric").keypress(checkForNumeric);
	} else {
		$(".numeric").keydown(checkForNumeric);
	};

};

function checkForNumeric (event) {
	var key = event.charCode || event.keyCode || 0; 
		return( key == 109 || key == 188 || key == 190 || key == 110 || key == 8 || key == 9 || key == 46 || (key >= 37 && key <= 40) || (key >= 48 && key <= 57) || (key >= 96 && key <= 105));	
};
jQuery.fn.reverse = function() { 
    return this.pushStack(this.get().reverse(), arguments); 
};
function checkForEnter(event) {
	var lfound = false;
	if (event.keyCode == 37 || event.keyCode == 38) {
		var obj = this;
		$(".enter").reverse().each(function() {
			if (this == obj) {
				lfound = true
			} else {
				if (lfound) {
					if ($(this).parents("div").parents("div").css("display") != 'none') { 
						$(this).focus();
						$(this).select();
						event.preventDefault();
						return false;
					};
				};
			}
		});
	};
	if (event.keyCode == 13 || event.keyCode == 39 || event.keyCode == 40) {
		var obj = this;
		$(".enter").each(function() {
			if (this == obj) {
				lfound = true
			} else {
				if (lfound) {
					if ($(this).parents("div").parents("div").css("display") != 'none') { 
						$(this).focus();
						$(this).select();
						event.preventDefault();
						return false;
					};
				};
			}
		});
	};
};
function insTRfat2(nntr){
	var rigmaxfat2=rigmaxfat+1
	if (($("#vfatdes"+rigmaxfat2).val() != '') || (($("#vfatqta"+rigmaxfat2).val() != '0') && ($("#vfatqta"+rigmaxfat2).val() != '')) || (($("#vfatimp"+rigmaxfat2).val() != '0') && ($("#vfatimp"+rigmaxfat2).val() != '')) || (($("#vfatsco"+rigmaxfat2).val() != '0') && ($("#vfatsco"+rigmaxfat2).val() != '')) || (($("#vfativa"+rigmaxfat2).val() != '0') && ($("#vfativa"+rigmaxfat2).val() != ''))) {
		$("#rigfat").val(rigmaxfat2);
		$("#fatope").val("add");
		formfat.submit();
	 } else {
		if (rigmaxfat+1 != nntr) {
 			var rigmaxfat2=rigmaxfat
 			if (($("#vfatdes"+rigmaxfat2).val() == '') && (($("#vfatqta"+rigmaxfat2).val() == '') || ($("#vfatqta"+rigmaxfat2).val() == '0')) && (($("#vfatimp"+rigmaxfat2).val() == '') || ($("#vfatimp"+rigmaxfat2).val() == '0')) && (($("#vfatsco"+rigmaxfat2).val() == '') || ($("#vfatsco"+rigmaxfat2).val() == '0')) && (($("#vfativa"+rigmaxfat2).val() == '') || ($("#vfativa"+rigmaxfat2).val() == '0'))) {
		 		$("#rigfat").val(rigmaxfat-1);
		 		$("#fatope").val("del");
				formfat.submit();
		 	};
 		};
	};
};
function insTRfat(nntr,ido){
	var rigmaxfat2=rigmaxfat+1
	if (($("#vfatdes"+rigmaxfat2).val() != '') || (($("#vfatqta"+rigmaxfat2).val() != '0') && ($("#vfatqta"+rigmaxfat2).val() != '')) || (($("#vfatimp"+rigmaxfat2).val() != '0') && ($("#vfatimp"+rigmaxfat2).val() != '')) || (($("#vfatsco"+rigmaxfat2).val() != '0') && ($("#vfatsco"+rigmaxfat2).val() != '')) || (($("#vfativa"+rigmaxfat2).val() != '0') && ($("#vfativa"+rigmaxfat2).val() != ''))) {
		$("#rigfat").val(rigmaxfat2);
		$("#fatope").val("add");
		$("#fatido").val(ido);
		formfat.submit();
	} else {
		if (rigmaxfat+1 != nntr) {
 			var rigmaxfat2=rigmaxfat
 			if (($("#vfatdes"+rigmaxfat2).val() == '') && (($("#vfatqta"+rigmaxfat2).val() == '') || ($("#vfatqta"+rigmaxfat2).val() == '0')) && (($("#vfatimp"+rigmaxfat2).val() == '') || ($("#vfatimp"+rigmaxfat2).val() == '0')) && (($("#vfatsco"+rigmaxfat2).val() == '') || ($("#vfatsco"+rigmaxfat2).val() == '0')) && (($("#vfativa"+rigmaxfat2).val() == '') || ($("#vfativa"+rigmaxfat2).val() == '0'))) {
		 		$("#rigfat").val(rigmaxfat-1);
		 		$("#fatope").val("del");
				$("#fatido").val(ido);
				formfat.submit();
		 	};
 		};
	};
};

























