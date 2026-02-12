function contxt(ob) {
val=ob.value;
for(i=0;len(val);i++)
  {
  
  }
ob.value=val + "";

}

function connum(ob) {
val=ob.value;
val=val.replace(" ","")
val=val.replace(".",",")
//if (val.match(/^\-?(0|[1-9]d*)(.d{1,2})?$/))
if (!val.match(/^\-?\d+(\,\d{1,2})?$/)) 
 {
	alert("Inserire un valore numerico");
	ob.value=0
	return false;
	}else {
	if (ob.value==''){
		ob.value=0
	} else {
		ob.value=val; 
	}
	return true;
	}
}
function condat(ob){
	txt=ob.value
	var re = /^\d{1,2}\/\d{1,2}$/
	if(re.test(txt)) {
		var now = new Date();
		txt=txt + "/" + now.getYear();
	}	
  var re = /^\d{1,2}\/\d{1,2}\/\d{2,4}$/
  if(re.test(txt)){
    var adata = txt.split('/');
    var gg = parseInt(adata[0],10);
    var mm = parseInt(adata[1],10);
    var aaaa = parseInt(adata[2],10);
    if (aaaa<100) {
    	aaaa=aaaa + 2000
    }
    var xdata = new Date(aaaa,mm-1,gg)
    if((xdata.getFullYear()==aaaa) && (xdata.getMonth()==mm-1) && (xdata.getDate()==gg)) {
      	ob.value = ("0" + gg).substr(("" + gg).length-1,2) + "/" + ("0" + mm).substr(("" + mm).length-1,2) + "/" + aaaa;
      	return true
    } else {
    	alert("Inserire nascita in formato gg/mm/aaaa");
    	ob.value = "";
	return false
	}
  } else { 

    alert("Inserire nascita in formato gg/mm/aaaa");
    ob.value = "";
    return false
  }
}


function condat2(ob) {
if (ob.value.substring(2,3) != "/" || ob.value.substring(5,6) != "/" || isNaN(ob.value.substring(0,2)) || isNaN(ob.value.substring(3,5)) || isNaN(ob.value.substring(6,10))) {
    alert("Inserire nascita in formato gg/mm/aaaa");
    ob.value = "";
	//ob.value.focus();
    return false;
    }
else if (ob.value.substring(0,2) > 31) {
    alert("Impossibile utilizzare un valore superiore a 31 per i giorni");
    //ob.value.select();
    return false;
    }
else if (ob.value.substring(3,5) > 12) {
    alert("Impossibile utilizzare un valore superiore a 12 per i mesi");
    ob.value= "";
    //ob.value.focus();
    return false;
    }
else if (ob.value.substring(6,10) < 1900) {
    alert("Impossibile utilizzare un valore inferiore a 1900 per l'anno");
	ob.value = "";
    //ob.value.focus();
    return false;
    }
else {
	return true;
	}
}



