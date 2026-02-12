<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd"><html xmlns="http://www.w3.org/1999/xhtml">

<html class= homepage>


<head>
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta http-equiv="content-type" content="text/html; charset=UTF-8">
    <meta name="description" content="SAG WEB - Oltre 20 anni di esperienza. Scopri le nostre soluzioni.">
    
    
    <meta property="og:title" content="Creazione Software Gestionali">
    <meta property="og:type" content="article">
    <meta property="og:url" content="http://www.sagweb.it">
    <meta property="og:description" content="SAG WEB - Oltre 20 anni di esperienza. Scopri le nostre soluzioni.">
    
    <script src="sagjs/jquery.js" type="text/javascript"></script>
    
    <link href="sagcss/static.css" rel="stylesheet" type="text/css" />

    <title>SAGWEB - Software</title>

</head>


	<!--[if IE 7]><body class="ie7 it_it"><![endif]-->
<!--[if IE 8]><body class="ie8 it_it"><![endif]-->
<!--[if IE 9]><body class="ie9 it_it"><![endif]-->
<!--[if IE 10]><body class="ie10 it_it"><![endif]-->
<!--[if gt IE 10]><!--><body class="it_it"><!--<![endif]-->






<div id="wrapper">
<div class="header">
    <header>
        <span id="header-wrapper">
            <script type="text/javascript">
                var SASHeader = {
                    addEventListener: function (eventName, functn, elemID) {
                        if (elemID === undefined || elemID === null) {
                            return;
                        }
                        var elem = document.getElementById(elemID);
                        if (elem) {
                            if (elem.addEventListener) {
                                elem.addEventListener(eventName, functn, false);
                            } else if (elem.attachEvent) {
                                elem.attachEvent("on" + eventName, functn);
                            } else {
                                elem[eventName] = functn;
                            }
                        }
                    }
                }
                var SASDropdownDisplay = {
                    lastDiv: null,
                    lastLi: null,
                    toggleNavPanel: function (divid, liid) {
                        if (divid === undefined || divid === null) {
                            return;
                        }
                        var elem = document.getElementById(divid),
                        lielem = document.getElementById(liid);
                        if (elem) {
                            if (this.lastDiv == null) {
                                this.addClass(elem, 'is-active');
                                this.addClass(lielem, 'is-active');
                                this.lastDiv = elem;
                                this.lastLi = lielem;
                            } else if (this.lastDiv === elem) {
                                this.removeClass(elem, 'is-active');
                                this.removeClass(lielem, 'is-active');
                                this.lastDiv = null;
                                this.lastLi = null;
                            } else if (!(this.lastDiv === elem)) {
                                this.removeClass(this.lastDiv, 'is-active');
                                this.removeClass(this.lastLi, 'is-active');
                                this.addClass(elem, 'is-active');
                                this.addClass(lielem, 'is-active');
                                this.lastDiv = elem;
                                this.lastLi = lielem;
                            }
                            elem.style.display = '';
				        }
                    },
                    hasClass: function (elem, clazz) {
                        if (typeof (elem.className) === "undefined") {
                            return false;
                        }
                        var regex = new RegExp('.* ?' + clazz + ' ?.*');
                        return elem.className.match(regex);
                    },
                    addClass: function (elem, clazz) {
                        if (!this.hasClass(elem, clazz)) {
                            elem.className += " " + clazz;
                        }
                    },
                    removeClass: function (elem, clazz) {
                        if (this.hasClass(elem, clazz)) {
                            var regex = new RegExp('(.* ?)' + clazz + '( ?.*)');
                            elem.className = elem.className.replace(regex, '$1 $2');
                        }
                    }
                };
            </script>
            <div class="mod mod-header">
            <div id="logo"><a href="./" class="header-branding">SagWeb | Software & Solution</a></div>
         	<nav id="utility-nav">
                <ul>
                    <li class="utility-nav-profile">
                    <div class="profile_login profilelogin">
                        <div id="login">
                            <p class="profileLogin">
                                <button class="profhref" id="loginButton" onclick="handleLogin('it');">Accedi</button>
                            </p>
                        </div>
                        <div style="display:none" id="logout" class="first">
                            <p class="profileLogin">Benvenuto <span id="loginDisplayName"> </span>
                                <span class="profileMgt">
                                    <a class="edit" id="editProfileButton" href="contact.html">
                                        <span>Modifica il profilo</span>
                                    </a>
                                    <button class="profhref" id="logoutButton" onclick="processLogoutRequest()">
                                        <span>Esci</span>
                                    </button>
                                </span>
                            </p>
                        </div>
                    </div>
                    </li>
                    <li class="utility-nav-contact" id="li-utility-nav-contact">
                        <a href="contact.html"><span>Contattaci</span></a>
	                </li>
                </ul>
            </nav>
            </div>
        </span>





    <div class="mdd">
        <nav id="nav-main">
        <ul>
            <li id="mddli-home">
                <a href="./" id="mdd-home" name="mdd-home" class="nav-cat" tabindex="0">Home</a>
            </li>
            <li id="mddli-software">
                    <a href="#" id="mdd-software" name="mdd-software" class="nav-cat" tabindex="0">Prodotti e Soluzioni</a>
                    <div class="ddpanel-wrapper">
                        <div id="mddnav-software" class="ddpanel" style="display: none;">
                            <a href="#" id="close-dd-software" class="close"></a>
                       	    <div class="par parsys">
                            <div class="parsys_column cq-colctrl-lt3">
                            <div class="parsys_column cq-colctrl-lt3-c0">
                            <div class="text parbase section">
                                <p xmlns="http://www.w3.org/1999/xhtml"><span class="txt-large"><a href="enterprise-cloud.html" shape="rect">Pordotti Cloud</a></span><br clear="none"></p>
                            </div>
                            <div class="parbase listgroup section">
                                <div class="syncmode  sync"></div>
                                <div class="mcl-2 numCols-">   
                                    <ul class="listOfItems none-list list-arrow" data-group-limit="999">
                                        <li class="listItem cbo731 countryit  childpageanalytics">
                                            <a target='_self' href='/software/prese-condosag.html'>
                                                <span class='navigation-title'>CondoSag</span>
                                            </a>
                                        </li>
                                        <li class="listItem cbo733 cbo731  childpagebusiness-intelligence">
                                            <a target='_self' href='#'>
                                                <span class='navigation-title'></span>
                                            </a>
                                        </li>
                                    </ul>
                                    <ul class="listOfItems none-list list-arrow" data-group-limit="999">
                                        <li class="listItem countryit cbo596  childpagefraud-security-intelligence">
                                            <a target='_self' href='/software/prese-gestsag.html'>
                                                <span class='navigation-title'>Gestisag</span>
                                            </a>
                                        </li>
  
                                    </ul>
                                </div>
                            </div>
                            <div class="ghost section"></div>
                        </div>
                        <div class="parsys_column cq-colctrl-lt3-c1">   
                            <div class="text parbase section">
                                <p xmlns="http://www.w3.org/1999/xhtml"><span class="txt-large"><a href="#" shape="rect">Prodotti</a></span><br clear="none"></p>
                            </div>
                            <div class="parbase listgroup section">
                            <div class="syncmode  sync"></div>
                            <div class="mcl-2 numCols-">   
                                <ul class="listOfItems none-list list-arrow" data-group-limit="999">
                                    <li class="listItem  childpagesas9">
                                        <a target='_self' href='#'>
                                            <span class='navigation-title'> </span>
                                        </a>
                                    </li>

                                </ul>
                            </div>
                            </div>
                            <div class="ghost section"></div>
                            <div class="ghost section"></div>
                        </div>
                        </div>
                        <div style="clear:both"></div>
                        <div class="parbase section horizontalline"><hr/></div>
                        <div style="clear:both"></div>
                        </div>
                    </div>
                </div>
            </li>   
            <li id="mddli-partners">
                <a href="#" id="mdd-partners" name="mdd-partners" class="nav-cat" tabindex="0">Contatti</a>
                <div class="ddpanel-wrapper">
                <div id="mddnav-partners" class="ddpanel" style="display: none;">
                    <a href="#" id="close-dd-partners" class="close"></a>
               	    <div class="par parsys">
                        <div class="text parbase section"></div>
                        <div class="parsys_column cq-colctrl-lt2">
                            <div class="parsys_column cq-colctrl-lt2-c0">
                                <div class="text parbase section">
                                    <p xmlns="http://www.w3.org/1999/xhtml"><span class="txt-large"><a href="/it_it/partners/find-a-partner.html#alliance-partners" shape="rect">Informazioni</a></span></p>
                                </div>
                                <div class="parbase styledcontainer">
                                    <div class="container compact  nopad "  >
                                        <div class="bg bg-op-full bg-pos-full" style=" "></div>
                                        <div class="par parsys">
                                            <div class="parsys_column cq-colctrl-lt7">
                                                
                                                
                                                
                                            </div>
                                            <div style="clear:both"></div>
                                            <div class="text parbase section"></div>
                                        </div>
                                    </div>
                                </div>
                                <div class="parbase styledcontainer">
                                    <div class="container compact  "  >
                                        <div class="bg bg-op-full bg-pos-full" style=" "></div>
                                        <div class="par parsys">
                                            <div class="text parbase section">
                                                <p xmlns="http://www.w3.org/1999/xhtml"><span class="txt-large"><a href="/it_it/partners/find-a-partner.html" shape="rect">contatti</a></span></p>
                                                <p></p>
                                            </div>
                                            <div class="text parbase section">
                                                <p xmlns="http://www.w3.org/1999/xhtml">info@worklinecomputer</p>
                                                <p>&nbsp;</p>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div style="clear:both"></div>
                        <div class="ghost section"></div>
                        <div class="ghost section"></div>
                        <div class="ghost section"></div>
                        <div class="ghost section"></div>
                    </div>
                </div>
            </div>
        </li>
        <li id="mddli-about-sas">
            <a href="#" id="mdd-about-sas" name="mdd-about-sas" class="nav-cat" tabindex="0">Chi siamo</a>
            <div class="ddpanel-wrapper">
                <div id="mddnav-about-sas" class="ddpanel" style="display: none;">
                <a href="#" id="close-dd-about-sas" class="close"></a>
                <div class="par parsys">
                    <div class="parsys_column cq-colctrl-lt3">
                        <div class="parsys_column cq-colctrl-lt3-c0">
                            <div class="text parbase section">
                                <p xmlns="http://www.w3.org/1999/xhtml"><span class="txt-large"><a href="#" shape="rect">SAG WEB</a></span><br clear="none"></p>
                            </div>
                            <div class="parbase listgroup section">
                                <div class="syncmode  sync"></div>
                                <div class="mcl-2 numCols-">   
                                    <ul class="listOfItems none-list list-arrow" data-group-limit="999">
                                        <li class="listItem  childpagecompany-statistics">
                                            <a target='_self' href='#'><span class='title'></span></a>
                                        </li>

                                    </ul>
                                    <ul class="listOfItems none-list list-arrow" data-group-limit="999">
                                        <li class="listItem  childpagecorporate-social-responsibility">
                                            <a target='_self' href='#'><span class='title'></span></a>
                                        </li>
                                    </ul>
                                </div>
                            </div>
                            <div class="parbase section horizontalline"><hr/></div>
                            
                            
                        </div>
                        
                    </div>
                    <div style="clear:both"></div>
                    <div class="parbase section horizontalline"><hr/></div>
                    <div style="clear:both"></div>
                </div>
                </div>
            </div>
        </li>

<script type="text/javascript">
    var mddItems = [];

        



    SASHeader.addEventListener('click', function (event) {
        (event.preventDefault) ? event.preventDefault() : event.returnValue = false;
        SASDropdownDisplay.toggleNavPanel('mddnav-software', 'mddli-software');
    }, 'mdd-software');


    SASHeader.addEventListener('click', function (event) {
        (event.preventDefault) ? event.preventDefault() : event.returnValue = false;
        SASDropdownDisplay.toggleNavPanel('mddnav-software', 'mddli-software');
    }, 'close-dd-software');

    mddItems.push('software');





    SASHeader.addEventListener('click', function (event) {
        (event.preventDefault) ? event.preventDefault() : event.returnValue = false;
        SASDropdownDisplay.toggleNavPanel('mddnav-industries', 'mddli-industries');
    }, 'mdd-industries');


    SASHeader.addEventListener('click', function (event) {
        (event.preventDefault) ? event.preventDefault() : event.returnValue = false;
        SASDropdownDisplay.toggleNavPanel('mddnav-industries', 'mddli-industries');
    }, 'close-dd-industries');

    mddItems.push('industries');





    SASHeader.addEventListener('click', function (event) {
        (event.preventDefault) ? event.preventDefault() : event.returnValue = false;
        SASDropdownDisplay.toggleNavPanel('mddnav-support-training', 'mddli-support-training');
    }, 'mdd-support-training');


    SASHeader.addEventListener('click', function (event) {
        (event.preventDefault) ? event.preventDefault() : event.returnValue = false;
        SASDropdownDisplay.toggleNavPanel('mddnav-support-training', 'mddli-support-training');
    }, 'close-dd-support-training');

    mddItems.push('support-training');





    SASHeader.addEventListener('click', function (event) {
        (event.preventDefault) ? event.preventDefault() : event.returnValue = false;
        SASDropdownDisplay.toggleNavPanel('mddnav-customer-stories', 'mddli-customer-stories');
    }, 'mdd-customer-stories');


    SASHeader.addEventListener('click', function (event) {
        (event.preventDefault) ? event.preventDefault() : event.returnValue = false;
        SASDropdownDisplay.toggleNavPanel('mddnav-customer-stories', 'mddli-customer-stories');
    }, 'close-dd-customer-stories');

    mddItems.push('customer-stories');





    SASHeader.addEventListener('click', function (event) {
        (event.preventDefault) ? event.preventDefault() : event.returnValue = false;
        SASDropdownDisplay.toggleNavPanel('mddnav-events', 'mddli-events');
    }, 'mdd-events');


    SASHeader.addEventListener('click', function (event) {
        (event.preventDefault) ? event.preventDefault() : event.returnValue = false;
        SASDropdownDisplay.toggleNavPanel('mddnav-events', 'mddli-events');
    }, 'close-dd-events');

    mddItems.push('events');





    SASHeader.addEventListener('click', function (event) {
        (event.preventDefault) ? event.preventDefault() : event.returnValue = false;
        SASDropdownDisplay.toggleNavPanel('mddnav-partners', 'mddli-partners');
    }, 'mdd-partners');


    SASHeader.addEventListener('click', function (event) {
        (event.preventDefault) ? event.preventDefault() : event.returnValue = false;
        SASDropdownDisplay.toggleNavPanel('mddnav-partners', 'mddli-partners');
    }, 'close-dd-partners');

    mddItems.push('partners');





    SASHeader.addEventListener('click', function (event) {
        (event.preventDefault) ? event.preventDefault() : event.returnValue = false;
        SASDropdownDisplay.toggleNavPanel('mddnav-about-sas', 'mddli-about-sas');
    }, 'mdd-about-sas');


    SASHeader.addEventListener('click', function (event) {
        (event.preventDefault) ? event.preventDefault() : event.returnValue = false;
        SASDropdownDisplay.toggleNavPanel('mddnav-about-sas', 'mddli-about-sas');
    }, 'close-dd-about-sas');

    mddItems.push('about-sas');


    var mddClickAwayHandler = function () {
        for (var mddItem = 0; mddItem < mddItems.length; mddItem++) {
            var currentElem = document.getElementById('mddnav-' + mddItems[mddItem]);
            if (currentElem != null) {
                if (SASDropdownDisplay.hasClass(currentElem, 'is-active')) {
                    SASDropdownDisplay.toggleNavPanel('mddnav-' + mddItems[mddItem], 'mddli-' + mddItems[mddItem]);
                }
            }
        }
    };
    window.onload = function () {
        try {
            SASHeader.addEventListener("click", mddClickAwayHandler, "content");
            SASHeader.addEventListener("click", mddClickAwayHandler, "footer-wrapper");
            SASHeader.addEventListener("click", mddClickAwayHandler, "header-wrapper");
        } catch (e) {
            console.log("Could not register listener for mdd: " + e);
        }
    };
</script>
    </ul>
    
    </nav>
    </div>
    </header>
</div>



<div id="content">
    <div id="page-content" class="par" >
       <div id="par">
          <div class="par parsys">
            <div class="basecarousel homecarousel section">
                <script src="sagjs/swipejs.js" type="text/javascript"></script>
                <div id="homecarousel_1a6f147a46e7480eb1396a062ca711fd" style="display:none;" class="">
                    <ul class="panels">
                        <li>
                            <img alt="Scopri il Laboratorio di Innovazione SAS" src="sagimg/prese1.jpg"></img>
                            <div class="contents">
                                <div class="text">
                                    <a href='#'><h1>CondoSag software per amministratori condomini<br></h1><h2>Sfrutta tutte le potenzialità CLOUD con il massimo della semplicità<br></h2>
                                        <p><a href="condosag/" title="Scopri CondoSag"><span class="button">Scopri come<br></span></a></p>
                                    </a>
                                </div>
                            </div>
                        </li>
                        <li>
                            <img alt="SAS Visual Analytics" src="sagimg/prese2.jpg"></img>
                            <div class="contents">
                                <div class="text">
                                    <a href='#'><h1>GestiSag</h1><h2>Software CLOUD per la gestione piccole imprese<br></h2>
                                        <p><a title="Prova GestiSag" href="gestisag/"><span class="button">Provalo subito<br></span></a></p>
                                    </a>
                                </div>
                            </div>
                        </li>
                        <li>
                            <img alt="SAS per IOM" src="sagimg/prese3.jpg"></img>
                            <div class="contents">
                                <div class="text">
                                    <a href='#'><h1><b><b>WEB BUILD</b></b><br></h1><h2>Creazione Siti personalizzati statici e dinamici<br></h2></a>
                                </div>
                            </div>
                        </li>
                    </ul>
                    <div class="nav-wrapper">
                        <ul id="nav-homecarousel_1a6f147a46e7480eb1396a062ca711fd" class="nav">
                            <li>
                                <button class="slider-nav">
                                    <img src="sagimg/prese1tumb.png" alt="Scopri Condosag"></img>  
                                </button>
                            </li>
                            <li>
                                <button class="slider-nav">
                                    <img src="sagimg/prese2tumb.png" alt="Scopri Gestisag"></img>          
                                </button>
                            </li>
                            <li>
                                <button class="slider-nav">
                                    <img src="sagimg/prese3tumb.png" alt=""></img>      
                                </button>
                            </li>
                        </ul>
                    </div>
                </div>
      <script type="text/javascript">
          if (typeof CarouselLoader == "undefined") {
              var CarouselLoader = {};
          }
          CarouselLoader.createSwipe_homecarousel_1a6f147a46e7480eb1396a062ca711fd = function () {
              var cfg = {
                  startSlide: 0,
                  speed: 500,
                  auto: 5000,
                  continuous: true,
                  callback: function (index, elem) { },
                  transitionEnd: function (index, elem) { SASSwipeJS.execCallbacks('homecarousel_1a6f147a46e7480eb1396a062ca711fd', index, elem); }
              };
              SASSwipeJS.add('homecarousel_1a6f147a46e7480eb1396a062ca711fd', cfg);
              var transition = function (index, elem) {
                  var carouselNav = 'nav-homecarousel_1a6f147a46e7480eb1396a062ca711fd',
            carouselId = 'homecarousel_1a6f147a46e7480eb1396a062ca711fd';
                  SASSwipeJS.transition(index, elem, carouselNav, carouselId);
              };
              SASSwipeJS.addCallback('homecarousel_1a6f147a46e7480eb1396a062ca711fd', transition);
              SASSwipeJS.addAnchorEventListeners('homecarousel_1a6f147a46e7480eb1396a062ca711fd');
          };
          jQuery(document).ready(function () {
              if (jQuery("#homecarousel_1a6f147a46e7480eb1396a062ca711fd").parents(".mod-tabs-content").length == 0) {
                  jQuery("#homecarousel_1a6f147a46e7480eb1396a062ca711fd").removeAttr("style");
                  CarouselLoader["createSwipe_homecarousel_1a6f147a46e7480eb1396a062ca711fd"]();
                  if (jQuery("#homecarousel_1a6f147a46e7480eb1396a062ca711fd").siblings(".nav-buttons").length > 0) {
                      CarouselLoader["initPrevNext_homecarousel_1a6f147a46e7480eb1396a062ca711fd"]();
                  }
              }
          });
</script>
   
            </div>
            <div class="parbase newsfeed section">
                <script src="sagjs/newsticker.js" type="text/javascript"></script>
                <div class="newsfeedcontent">
                <ul id="news-ticker-newsfeed">
                    <li><a title="Creazione siti" href="#">Crea il tuo sito personalizzato sia statico che dinamico</a></li>
                    <li><a href="#">Aggiornamenti sempre attivi su tutte le soluzioni </a></li>
                    <li><a title="Assistenza" href="#">I nostri operatori sono sempre a vostra disposizione</a></li>
                </ul>
                <script type="text/javascript">addNewsTicker('news-ticker-newsfeed', 5000);</script>
                </div>
            </div>
            
        </div>
        </div>
    </div>
</div>


<div class="footer">
	<footer id="footer-wrapper">
        <div class="par parsys">
            <div class="parsys_column cq-colctrl-lt7">
                <div class="parsys_column cq-colctrl-lt7-c0">
                    <div class="text parbase section">
                        <p xmlns="http://www.w3.org/1999/xhtml"><span class="txt-large">Entra in contatto<br clear="none"></span></p>
                    </div>
                    <div class="text parbase section">
                        <ul xmlns="http://www.w3.org/1999/xhtml">
                            <li><a href="#" shape="rect">Contattaci</a></li>
                            <li><a href="#" shape="rect">Eventi</a></li>
                            <li><a href="http://www.worklinecomputer.it" shape="rect">Collaborazione Informatica</a></li>
                        </ul>
                    </div>  
                </div>
                <div class="parsys_column cq-colctrl-lt7-c1">
                    <div class="text parbase section">
                        <p xmlns="http://www.w3.org/1999/xhtml"><span class="txt-large">Supporto e Formazione<br clear="none"></span></p>
                    </div>
                    <div class="text parbase section">
                        <ul xmlns="http://www.w3.org/1999/xhtml">   
                            <li><a href="#" shape="rect">Supporto Clienti</a></li>
                            <li><a href="#" shape="rect">Formazione</a></li>
                            <li><a href="#" shape="rect">Manuali</a><br clear="none"></li>
                        </ul>
                    </div>
                </div>
                <div class="parsys_column cq-colctrl-lt7-c2">
                    <div class="text parbase section">
                        <p xmlns="http://www.w3.org/1999/xhtml"><span class="txt-large">Progetti<br clear="none"></span></p>
                    </div>
                    <div class="text parbase section">
                        <ul xmlns="http://www.w3.org/1999/xhtml">
                            <li><a href="condosag/" shape="rect">CondoSag</a></li>
                            <li><a href="gestisag/" shape="rect">GestiSag</a></li>
                        </ul>
                    </div>
                </div>
                <div class="parsys_column cq-colctrl-lt7-c3">
                    <div class="text parbase section">
                        <p xmlns="http://www.w3.org/1999/xhtml"><span class="txt-large">Link alternativi</span></p>
                    </div>
                    <div class="text parbase section">
                        <ul xmlns="http://www.w3.org/1999/xhtml">
                            <li><a href="menusag.aspx" shape="rect">Accesso SAGWEB old</a></li>
                        </ul>
                    </div>
                </div>
            </div>
            <div style="clear:both"></div>
        </div>
        
        <div id="subfooter">
            <div class="par parsys">
                <div class="parsys_column cq-colctrl-lt0">
                    <div class="parsys_column cq-colctrl-lt0-c0">
                        <div class="parbase sociallinks section">
                            
                        </div>
                    </div>
                    <div class="parsys_column cq-colctrl-lt0-c1">
                        <div class="text parbase section">
                            <p xmlns="http://www.w3.org/1999/xhtml"><a href="privacy.html" shape="rect">Privacy Statement</a> | <a href="copyright.html" shape="rect">Terms of Use</a> | <a href="copyright.html" shape="rect">P. IVA 10780150016</a> |  <a href="copyright.html" shape="rect">&copy; workline All Rights Reserved</a><br clear="none"></p>
                        </div>
                    </div>
                </div>
                <div style="clear:both"></div>
            </div>
        </div>
    </footer>
</div>
</div>

        <p id="back-top">
            <a href="#content">Back to Top</a>
        </p>
    
        <script type="text/javascript">
            jQuery(document).ready(function () {
                jQuery(function () {
                    jQuery(window).scroll(function () {
                        if (jQuery(this).scrollTop() > 500) {
                            jQuery('#back-top').addClass('is-scrolled');
                        } else {
                            jQuery('#back-top').removeClass('is-scrolled');
                        }
                    });
                    // scroll body to 0px on click
                    jQuery('#back-top a').click(function () {
                        jQuery('body,html').animate({
                            scrollTop: 0
                        }, 1000, 'swing');
                        return false;
                    });
                });
            });
        </script>      

	<script type="text/javascript">	    _satellite.pageBottom();</script>

</body>
</html>

<%
    '    <add name="SagDBConnectionString" connectionString="Data Source=BANCONE-PC\SQLEXPRESS;Initial Catalog=SagDB;Integrated Security=True" providerName="System.Data.SqlClient" />

    %>