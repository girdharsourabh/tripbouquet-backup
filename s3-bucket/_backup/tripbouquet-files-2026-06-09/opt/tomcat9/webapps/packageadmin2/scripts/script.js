(function(jq){jq.extend(jq.fn,{livequery:function(type,fn,fn2){var self=this,q;if(jq.isFunction(type))fn2=fn,fn=type,type=undefined;jq.each(jq.livequery.queries,function(i,query){if(self.selector==query.selector&&self.context==query.context&&type==query.type&&(!fn||fn.$lqguid==query.fn.$lqguid)&&(!fn2||fn2.$lqguid==query.fn2.$lqguid))return(q=query)&&false});q=q||new jq.livequery(this.selector,this.context,type,fn,fn2);q.stopped=false;q.run();return this},expire:function(type,fn,fn2){var self=this;if(jq.isFunction(type))fn2=fn,fn=type,type=undefined;jq.each(jq.livequery.queries,function(i,query){if(self.selector==query.selector&&self.context==query.context&&(!type||type==query.type)&&(!fn||fn.$lqguid==query.fn.$lqguid)&&(!fn2||fn2.$lqguid==query.fn2.$lqguid)&&!this.stopped)jq.livequery.stop(query.id)});return this}});jq.livequery=function(selector,context,type,fn,fn2){this.selector=selector;this.context=context;this.type=type;this.fn=fn;this.fn2=fn2;this.elements=[];this.stopped=false;this.id=jq.livequery.queries.push(this)-1;fn.$lqguid=fn.$lqguid||jq.livequery.guid++;if(fn2)fn2.$lqguid=fn2.$lqguid||jq.livequery.guid++;return this};jq.livequery.prototype={stop:function(){var query=this;if(this.type)this.elements.unbind(this.type,this.fn);else if(this.fn2)this.elements.each(function(i,el){query.fn2.apply(el)});this.elements=[];this.stopped=true},run:function(){if(this.stopped)return;var query=this;var oEls=this.elements,els=jq(this.selector,this.context),nEls=els.not(oEls);this.elements=els;if(this.type){nEls.bind(this.type,this.fn);if(oEls.length>0)jq.each(oEls,function(i,el){if(jq.inArray(el,els)<0)jq.event.remove(el,query.type,query.fn)})}else{nEls.each(function(){query.fn.apply(this)});if(this.fn2&&oEls.length>0)jq.each(oEls,function(i,el){if(jq.inArray(el,els)<0)query.fn2.apply(el)})}}};jq.extend(jq.livequery,{guid:0,queries:[],queue:[],running:false,timeout:null,checkQueue:function(){if(jq.livequery.running&&jq.livequery.queue.length){var length=jq.livequery.queue.length;while(length--)jq.livequery.queries[jq.livequery.queue.shift()].run()}},pause:function(){jq.livequery.running=false},play:function(){jq.livequery.running=true;jq.livequery.run()},registerPlugin:function(){jq.each(arguments,function(i,n){if(!jq.fn[n])return;var old=jq.fn[n];jq.fn[n]=function(){var r=old.apply(this,arguments);jq.livequery.run();return r}})},run:function(id){if(id!=undefined){if(jq.inArray(id,jq.livequery.queue)<0)jq.livequery.queue.push(id)}else jq.each(jq.livequery.queries,function(id){if(jq.inArray(id,jq.livequery.queue)<0)jq.livequery.queue.push(id)});if(jq.livequery.timeout)clearTimeout(jq.livequery.timeout);jq.livequery.timeout=setTimeout(jq.livequery.checkQueue,20)},stop:function(id){if(id!=undefined)jq.livequery.queries[id].stop();else jq.each(jq.livequery.queries,function(id){jq.livequery.queries[id].stop()})}});jq.livequery.registerPlugin("append","prepend","after","before","wrap","attr","removeAttr","addClass","removeClass","toggleClass","empty","remove","html","click");jq(function(){jq.livequery.play()})})(jQuery);

jq(function ()
{  
  var serverDate = jq('#curDT').val();
  
   if (typeof (TPL) === "undefined"){TPL = {};}
   if (typeof (TPL.Result) === "undefined"){TPL.Result = {};}
   TPL.Result.Filtering = function () {
	  var Res= this,
	  sortclass = jq(".sort");	
	
	  Res.Init = function() {

		  if(jq("#pricedimention").val() != undefined){
			var minPrice =Number(jq("#pricedimention").val().split(",")[0]).toFixed(2),
			maxPrice = Number(jq("#pricedimention").val().split(",")[1]).toFixed(2)
		 
			jq("#minPrice").text(priceformat(minPrice));
			jq("#maxPrice").text(priceformat(maxPrice));

			jq("#minPrice_overall").text(priceformat(minPrice));
			jq("#maxPrice_overall").text(priceformat(maxPrice));

			jq("#slider").slider({
				range:true,
				step:0.10,
				min:minPrice*100,
		        max:maxPrice*100,
				values:[minPrice,maxPrice*100],
				slide:function(event,ui) {
					jq("#minPrice").text(priceformat((ui.values[0]/100).toFixed(2)))
		            jq("#maxPrice").text(priceformat((ui.values[1]/100).toFixed(2)));
					//Res.Filter();
		        },
		        stop: function(event, ui) {
		        	Res.Filter();
		           
		        }
			});
		  }
		  if(jq("#retpricedimention").val() != undefined){
				var minPrice = Number(jq("#retpricedimention").val().split(",")[0]).toFixed(2),
				maxPrice = Number(jq("#retpricedimention").val().split(",")[1]).toFixed(2)
			
				jq("#minPrice1").text(priceformat(minPrice));
				jq("#maxPrice1").text(priceformat(maxPrice));

				jq("#minPrice_overall1").text(priceformat(minPrice));
				jq("#maxPrice_overall1").text(priceformat(maxPrice));

				jq("#slider1").slider({
					range:true,
					step:0.10,
					min:minPrice*100,
			        max:maxPrice*100,
					values:[minPrice*100,maxPrice*100],
					slide:function(event,ui) {
						jq("#minPrice1").text(priceformat((ui.values[0]/100).toFixed(2)))
			            jq("#maxPrice1").text(priceformat((ui.values[1]/100).toFixed(2)));
						//Res.Filter();
			        },
			        stop: function(event, ui) {
			        	Res.RetFilter();
			           
			        }
				});
			  }
			var minTime_1 = 0,
				maxTime_1 = 1440

			jq("#minTime_1").text("00:00");
			jq("#maxTime_1").text("24:00");

			jq("#minTime_1_overall").text("00:00");
			jq("#maxTime_1_overall").text("24:00");

			jq("#slider_up").slider({
				range:true,
				step:15,
				min:0,
		        max:1440,
		        values:[minTime_1,maxTime_1],
				slide:function(event,ui) {
					var hours1 = Math.floor(ui.values[0] / 60);
		            var minutes1 = ui.values[0] - (hours1 * 60);

		            if(hours1.length < 10) hours1= '0' + hours;
		            if(minutes1.length < 10) minutes1 = '0' + minutes;

		            if(minutes1 == 0) minutes1 = '0';

		            var hours2 = Math.floor(ui.values[1] / 60);
		            var minutes2 = ui.values[1] - (hours2 * 60);

		            if(hours2.length < 10) hours2= '0' + hours;
		            if(minutes2.length < 10) minutes2 = '0' + minutes;

		            if(minutes2 == 0) minutes2 = '0';
					
				jq('#minTime_1').text(formatTime(hours1,minutes1))
				jq('#maxTime_1').text(formatTime(hours2,minutes2))
		          
		        },
		        stop: function(event, ui) {
		        	Res.Filter();
		           
		        }
			});
			
			var minTime_2 = 0,
			maxTime_2 = 1440

		jq("#minTime_2").text("00:00");
		jq("#maxTime_2").text("24:00");

		jq("#minTime_2_overall").text("00:00");
		jq("#maxTime_2_overall").text("24:00");

		jq("#slider_up1").slider({
			range:true,
			step:15,
			min:0,
	        max:1440,
	        values:[minTime_1,maxTime_1],
			slide:function(event,ui) {
				var hours1 = Math.floor(ui.values[0] / 60);
	            var minutes1 = ui.values[0] - (hours1 * 60);

	            if(hours1.length < 10) hours1= '0' + hours;
	            if(minutes1.length < 10) minutes1 = '0' + minutes;

	            if(minutes1 == 0) minutes1 = '0';

	            var hours2 = Math.floor(ui.values[1] / 60);
	            var minutes2 = ui.values[1] - (hours2 * 60);

	            if(hours2.length < 10) hours2= '0' + hours;
	            if(minutes2.length < 10) minutes2 = '0' + minutes;

	            if(minutes2 == 0) minutes2 = '0';
				
			jq('#minTime_2').text(formatTime(hours1,minutes1))
			jq('#maxTime_2').text(formatTime(hours2,minutes2))
	          
	        },
	        stop: function(event, ui) {
	        	Res.RetFilter();
	           
	        }
		});

			
		// Slider Scripts
			jq( "#departdate" ).datepicker({
    		    minDate: serverDate,
				changeMonth: true,
				numberOfMonths: 2,
				dateFormat: "d-M-yy",
				startDate: '-0m',
				setDate :new Date(),
				 maxDate: "+1y",
				onSelect: function( selectedDate ) {
					jq( "#returndate" ).datepicker("option", "minDate", selectedDate );
				},
            	onClose: function (){
            		if(jq("#mode").val() =="R")
						jq( "#returndate" ).focus();
                }
    		});
			
    	jq( "#returndate" ).datepicker({
    		 minDate: serverDate,
				changeMonth: true,
				numberOfMonths: 2,
				dateFormat: "d-M-yy",
				startDate: '-0m',
				maxDate: "+1y",
				setDate :new Date(),
				onSelect: function( selectedDate ) {
					jq( "#departdate" ).datepicker("option", "maxDate", selectedDate );
				}
			});
    	jq( "#intl_departdate" ).datepicker({
		    minDate: serverDate,
			changeMonth: true,
			numberOfMonths: 2,
			dateFormat: "d-M-yy",
			startDate: '-0m',
			maxDate: "+1y",
			defaultDate: new Date(),
			onSelect: function( selectedDate ) {
				jq( "#intl_returndate" ).datepicker("option", "minDate", selectedDate );
			},
        	onClose : function(){
        		if(jq("#Imode").val() == "R")
        			jq( "#intl_returndate" ).focus();
        	}
		});
    	jq( "#intl_returndate" ).datepicker({
		 minDate: serverDate,
			changeMonth: true,
			numberOfMonths: 2,
			dateFormat: "d-M-yy",
			startDate: '-0m',
			maxDate: "+1y",
			defaultDate: new Date(),
			onSelect: function( selectedDate ) {
				jq( "#intl_departdate" ).datepicker("option", "maxDate", selectedDate );
			}
		});
    
    
    /* new hotel search date picker*/
    
    jq( "#checkin_date" ).datepicker({
	    minDate: serverDate,
		changeMonth: true,
		numberOfMonths: 2,
		dateFormat: "d-M-yy",
		startDate: '-0m',
		maxDate: "+1y",
		defaultDate: new Date(),
		onSelect: function( selectedDate ) {
			jq( "#checkout_date" ).datepicker("option", "minDate", selectedDate );
		},
       	onClose : function(){
       		if(jq("#Imode").val() == "R")
       			jq( "#checkout_date" ).focus();
       	}
	});
	
   	jq( "#checkout_date" ).datepicker({
	 	minDate: serverDate,
		changeMonth: true,
		numberOfMonths: 2,
		dateFormat: "d-M-yy",
		startDate: '-0m',
		maxDate: "+1y",
		defaultDate: new Date(),
		onSelect: function( selectedDate ) {
			jq( "#checkout_date" ).datepicker("option", "maxDate", selectedDate );
		}
	});
    /* new hotel search date picker*/    
    	
    	jq( "#check-in" ).datepicker({
		    minDate: serverDate,
			changeMonth: true,
			numberOfMonths: 2,
			dateFormat: "d-M-yy",
			startDate: '-0m',
			maxDate: "+1y",
			defaultDate: new Date(),
			onSelect: function( selectedDate ) {
				jq( "#check-out" ).datepicker("option", "minDate", selectedDate );
			},
        	onClose : function(){
        		if(jq("#Imode").val() == "R")
        			jq( "#check-out" ).focus();
        	}
		});
		
    	jq( "#check-out" ).datepicker({
		 minDate: serverDate,
			changeMonth: true,
			numberOfMonths: 2,
			dateFormat: "d-M-yy",
			startDate: '-0m',
			maxDate: "+1y",
			defaultDate: new Date(),
			onSelect: function( selectedDate ) {
				jq( "#check-out" ).datepicker("option", "maxDate", selectedDate );
			}
		});
    
    
    	jq( "#car_pickupdate" ).datepicker({
		    minDate: serverDate,
			changeMonth: true,
			numberOfMonths: 2,
			dateFormat: "d-M-yy",
			startDate: '-0m',
			maxDate: "+1y",
			defaultDate: new Date(),
			onSelect: function( selectedDate ) {
				jq( "#car_dropoffdate" ).datepicker("option", "minDate", selectedDate );
			},
        	onClose : function(){
        		if(jq("#Imode").val() == "R")
        			jq( "#car_dropoffdate" ).focus();
        	}
		});
		
    	jq( "#car_dropoffdate" ).datepicker({
		 minDate: serverDate,
			changeMonth: true,
			numberOfMonths: 2,
			dateFormat: "d-M-yy",
			startDate: '-0m',
			maxDate: "+1y",
			defaultDate: new Date(),
			onSelect: function( selectedDate ) {
				jq( "#car_dropoffdate" ).datepicker("option", "maxDate", selectedDate );
			}
		});
		
		jq( "#mice_pickupdate" ).datepicker({
		    minDate: serverDate,
			changeMonth: true,
			numberOfMonths: 2,
			dateFormat: "d-M-yy",
			startDate: '-0m',
			maxDate: "+1y",
			defaultDate: new Date(),
			onSelect: function( selectedDate ) {
				jq( "#mice_dropoffdate" ).datepicker("option", "minDate", selectedDate );
			},
        	onClose : function(){
        		if(jq("#Imode").val() == "R")
        			jq( "#mice_dropoffdate" ).focus();
        	}
		});
		
    	jq( "#mice_dropoffdate" ).datepicker({
		 minDate: serverDate,
			changeMonth: true,
			numberOfMonths: 2,
			dateFormat: "d-M-yy",
			startDate: '-0m',
			maxDate: "+1y",
			defaultDate: new Date(),
			onSelect: function( selectedDate ) {
				jq( "#mice_dropoffdate" ).datepicker("option", "maxDate", selectedDate );
			}
		});
		
		jq( "#crus_pickupdate" ).datepicker({
		    minDate: serverDate,
			changeMonth: true,
			numberOfMonths: 2,
			dateFormat: "d-M-yy",
			startDate: '-0m',
			maxDate: "+1y",
			defaultDate: new Date(),
			onSelect: function( selectedDate ) {
				jq( "#crus_dropoffdate" ).datepicker("option", "minDate", selectedDate );
			},
        	onClose : function(){
        		if(jq("#Imode").val() == "R")
        			jq( "#crus_dropoffdate" ).focus();
        	}
		});
		
    	jq( "#crus_dropoffdate" ).datepicker({
		 minDate: serverDate,
			changeMonth: true,
			numberOfMonths: 2,
			dateFormat: "d-M-yy",
			startDate: '-0m',
			maxDate: "+1y",
			defaultDate: new Date(),
			onSelect: function( selectedDate ) {
				jq( "#crus_dropoffdate" ).datepicker("option", "maxDate", selectedDate );
			}
		});
		
		//Insurance Date picker Start
		
		jq( "#i_departuredate" ).datepicker({
		    minDate: serverDate,
			changeMonth: true,
			numberOfMonths: 2,
			dateFormat: "d-M-yy",
			startDate: '-0m',
			maxDate: "+1y",
			defaultDate: new Date(),
			onSelect: function( selectedDate ) {
				jq( "#i_arrivaldate" ).datepicker("option", "minDate", selectedDate );
			},
        	onClose : function(){
        		if(jq("#Imode").val() == "R")
        			jq( "#i_arrivaldate" ).focus();
        	}
		});
		
    	jq( "#i_arrivaldate" ).datepicker({
		 minDate: serverDate,
			changeMonth: true,
			numberOfMonths: 2,
			dateFormat: "d-M-yy",
			startDate: '-0m',
			maxDate: "+1y",
			defaultDate: new Date(),
			onSelect: function( selectedDate ) {
				jq( "#i_arrivaldate" ).datepicker("option", "maxDate", selectedDate );
			}
		});
		
		
	jq( "#i_birthdate" ).datepicker({
		    changeMonth: true,
		    changeYear: true,
		    dateFormat: 'yy-mm-dd',
		    maxDate: '+0d',
			yearRange: '-100:+0',
		    onSelect: function (date) {
		         var dob = new Date(date);
		         var today = new Date();
				 var age = -(dob.getFullYear()-today.getFullYear());
				$('#i_age').val(age);
	            //alert(-(dob.getFullYear()-today.getFullYear()));
		    }
		  });
		
	//Insurance Date picker	 End 
    
    	jq( "#travel_date" ).datepicker({
		 minDate: serverDate,
			changeMonth: true,
			numberOfMonths: 2,
			dateFormat: "d-M-yy",
			startDate: '-0m',
			maxDate: "+1y",
			defaultDate: new Date(),
			onSelect: function( selectedDate ) {
				jq( "#travel_date" ).datepicker("option", "maxDate", selectedDate );
			}
		});
    
    
    
    	jq( "#hcheck-in" ).datepicker({
		    minDate: serverDate,
			changeMonth: true,
			numberOfMonths: 2,
			dateFormat: "d-M-yy",
			startDate: '-0m',
			maxDate: "+1y",
			defaultDate: new Date(),
			onSelect: function( selectedDate ) {
				jq( "#hcheck-out" ).datepicker("option", "minDate", selectedDate );
			},
        	onClose : function(){
        		if(jq("#Imode").val() == "R")
        			jq( "#hcheck-out" ).focus();
        	}
		});
		
    	jq( "#hcheck-out" ).datepicker({
		 	minDate: serverDate,
			changeMonth: true,
			numberOfMonths: 2,
			dateFormat: "d-M-yy",
			startDate: '-0m',
			maxDate: "+1y",
			defaultDate: new Date(),
			onSelect: function( selectedDate ) {
				jq( "#hcheck-out" ).datepicker("option", "maxDate", selectedDate );
			}
		});
    
    	jq( "#applicant_dob" ).datepicker({
		 minDate: serverDate,
			changeMonth: true,
			changeYear: true,
			/*numberOfMonths: 2,*/
			dateFormat: "d-M-yy",
			startDate: '-0m',
			maxDate: "-100y",
			defaultDate: new Date(),
			onSelect: function( selectedDate ) {
				jq( "#applicant_dob" ).datepicker("option", "maxDate", selectedDate );
			}
		});
    
    
    
    
    	jq( "#gdepartdate" ).datepicker({
		    minDate: serverDate,
			changeMonth: true,
			numberOfMonths: 2,
			dateFormat: "d-M-yy",
			startDate: '-0m',
			setDate :new Date(),
			 maxDate: "+1y",
			onSelect: function( selectedDate ) {
				jq( "#greturndate" ).datepicker("option", "minDate", selectedDate );
			}
        	
		});
    	jq( "#greturndate" ).datepicker({
   		 minDate: serverDate,
				changeMonth: true,
				numberOfMonths: 2,
				dateFormat: "d-M-yy",
				startDate: '-0m',
				maxDate: "+1y",
				setDate :new Date(),
				onSelect: function( selectedDate ) {
					jq( "#gdepartdate" ).datepicker("option", "maxDate", selectedDate );
				}
		});

		jq('#pop1').click(function(){
			jq('#popup_box').bPopup();
		});
		
		jq('#clase_popup').click(function(){
			jq('#popup_box').bPopup().close();
		});


		jq('em.ico_info').tinyTips('gray', "");
		jq('em.ico_info_disc').tinyTips('gray', "");
		jq('em.ico_info_2').tinyTips('gray', "");
		jq('span.fare_rules').tinyTips('gray', "");
			
		//Tool Tips for Farerule, Frebreakup, infopopups
			
		//Other Scripts


		//jq('#search_forms').find('div.search_box').hide().first().show();
		
		
		jq('.pop').click(function(){
			jq('#popup_box').bPopup();
		});
		
		jq('#clase_popup').click(function(){
			jq('#popup_box').bPopup().close();
		});
		jq("input:radio[name=trip]").click(function() {
		   if(jq(this).val() == "O")
			   jq("#rtn_text").hide();
		   else
			   jq("#rtn_text").show();
			  jq("#mode").val(jq(this).val()); 
		});
		jq("input:radio[name=intl_trip]").click(function() {
			   if(jq(this).val() == "O")
				   jq("#intl_rtn_txt").hide();
			   else
				   jq("#intl_rtn_txt").show();
			   jq("#Imode").val(jq(this).val()); 
			   
		});
		
		jq("input:radio[name=gtrip]").click(function() {
			   if(jq(this).val() == "O")
				   jq("#grtn_text").hide();
			   else
				   jq("#grtn_text").show();
				  jq("#gmode").val(jq(this).val()); 
		});
		
		jq("#gtype").change(function() {
			   if(jq(this).val() == "1"){
				   jq("#intl_text").hide();
				   jq("#dom_text").show();
				   jq("#dom_air").show();
				   
			   }
			   else{
				   jq("#dom_text").hide();
				   jq("#intl_text").show();
				   jq("#dom_air").hide();
			   } 
				 
				  jq("#gtr_type").val(jq(this).val()); 
		});
		//jq("#Imode").val("R"); 
		//jq("#mode").val("R"); 
		//alert(jq("#tab_index").val())
	
		jq("#tr_type").val(jq("#tab_index").val());
	
		jq('#search_forms').find('div.search_box').hide().eq(jq("#tab_index").val()).toggle();
		
		jq("#"+jq("#tab_index").val()).addClass('sel');
		//jq("."+tab_index).toggleClass('dsel sel').siblings().removeClass().addClass('dsel');
	
		jq(".searchFlt").click(function(){
			if(validateFlight())
				jq("#submitForm").submit();
		});
		jq(".groupFlt").click(function(){
			if(validateFlight())
				jq("#submitForm").submit();
		});

		jq(".Onext").click(function(){
			jq("#departdate").val(jq("#Onext").val());
			document.forms[2].submit();
		});
		
		jq(".Oprev").click(function(){
			jq("#departdate").val(jq("#Oprev").val());
			document.forms[2].submit();
		});
		
		jq(".Rnext").click(function(){
			jq("#returndate").val(jq("#Rnext").val());
			document.forms[2].submit();
		});
		
		jq(".Rprev").click(function(){
			jq("#returndate").val(jq("#Rprev").val());
			document.forms[2].submit();
		});
	
		
		jq(".modifysearch").click(function(){
			//alert(jq("#tr_type").val());
			//alert(jq("#mode").val());
			if(validateFlight())
				document.forms[2].submit();
		});
						
		jq('#side_bar').find('div#title_box_2').click(function(){
			jq(this).toggleClass('ico_minus ico_plus').next('#content_box').toggle();
		});
		
		jq('#side_content').find('div#title_box_1').click(function(){
			jq(this).toggleClass('white_arrow_t white_arrow_b').next('div').toggle();
		});
		
		if(jq("#clientType").val() == "ClientDomVersion1.0")
			jq('em#mini_maxi_mise').parent().next('div#optnl_info').hide();
		else{
			
			jq('em#mini_maxi_mise').removeClass('expand').addClass('colaps');
			jq('em#mini_maxi_mise').parent().next('div#optnl_info').show();
			
		}
		jq('em#mini_maxi_mise').click(function(){
			jq(this).toggleClass('expand colaps').parent().next('div#optnl_info').toggle();
		});
		
		jq('td#more_opts').click(function(){
			jq('table#search_opts').toggle();
		});	

		jq('table#return').hide();
		jq('#result_matrix').find('span#mini_maxi_mise').click(function(){
			jq(this).toggleClass('colaps expand');
			jq('#result_matrix').find('div#matrix_time').toggle();
			jq('#result_matrix').find('div#matrix_flight').toggle();			
		});
			
		jq('strong#onward_tab').click(function(){
			if(jq(this).hasClass('dsel_tab')){
				jq(this).toggleClass('sel_tab dsel_tab');
				jq('strong#return_tab').toggleClass('dsel_tab sel_tab');
				jq('table#onward').show();
				jq('table#return').hide();
			}
		});
		
		jq('strong#return_tab').click(function(){
			if(jq(this).hasClass('dsel_tab')){
				jq(this).toggleClass('sel_tab dsel_tab');
				jq('strong#onward_tab').toggleClass('dsel_tab sel_tab');
				jq('table#return').show();
				jq('table#onward').hide();
			}
		});
		
		// Dash Board Popup

	jq('#dash_board_popup').find('div').hide();
	
	jq('.pop').click(function(){
		jq('#popup_box').bPopup();
		jq('#dash_board_popup').find('div').hide();
		var thisId = jq(this).attr('id')+'_box';
		jq('#dash_board_popup').find('div#'+thisId).show();
	});
	
	jq('#clase_popup').click(function(){
		jq('#popup_box').bPopup().close();
	});

// Dash Board Popup	

		jq('span#netfare').hide();
		jq('span#net_fare').click(function(){
			jq(this).toggleClass('hide_net_fare_ico show_net_fare_ico');
			jq('span#netfare').toggle();
		});
		
		jq('span#netfare_2').hide();
		jq('span#net_fare_2').click(function(){
			jq(this).toggleClass('hide_net_fare_ico show_net_fare_ico');
			jq('span#netfare_2').toggle();
		});
		
		
		
	  };
	 
	Res.startFilter = function () {
		    sortclass.livequery('click', function (L) {
				  Res.FlightSort(jq(this), L);
			  });
		  	jq("input:checkbox[name=stops]").click(function() {
		  		Res.Filter();
		  		if(jq("#wayflag").val() == "twoway"){
		  			Res.RetFilter();
		  		}
			});
			jq("input:checkbox[name=farerule]").click(function() {
				Res.Filter();
				if(jq("#wayflag").val() == "twoway"){
		  			Res.RetFilter();
		  		}
			});
			jq("input:checkbox[name=carrierFare]").click(function() {
				Res.Filter();
			});
			jq("input:checkbox[name=matrixDepart]").click(function() {
				Res.Filter();
				if(jq("#wayflag").val() == "twoway"){
		  			Res.RetFilter();
		  		}
			});
			jq("input:checkbox[name=retcarrierFare]").click(function() {
				Res.RetFilter();
			});
		};
	Res.FlightSort = function(L,evt) {
		var data = this,
		tar = evt.target,
		invoke = tar.getAttribute("desc");
		Res.Sort(invoke);
		L.parent().siblings("td").removeClass("sort_down");
		L.parent().addClass("sort_down");
	};
	Res.Filter = function(){
		var divsCollection = new Array();var myarray = new Array();var retmyarray = new Array();var airline = new Array();	var stops = new Array();var farerule = new Array();	var pricerange = new Array();var departrange = new Array();
		divsCollection = document.getElementsByTagName('div');
		var j=0;
		var r =0;
		for(i=0;i<divsCollection.length;i++){
			var v = divsCollection[i].getAttribute('id');
			if(v!=null){
				if(v.indexOf("resultid_")!=-1) {
					myarray[j++]=v;
				}
			}
		}
		var a =0;
		for(i=0;i<myarray.length;i++)
		{
			var airlinecheck=myarray[i].substring(myarray[i].lastIndexOf('%')+1,myarray[i].lastIndexOf('|'));
			jq('[name=carrierFare]:checked').each(function() {
				 var data = jq(this).val();
				 if(airlinecheck.indexOf(data) >= 0)	{
					airline[a] = myarray[i];
					a++;
				}
			 });
		}
		a =0;
		for(i=0;i<myarray.length;i++)
		{
			var stopchk=myarray[i].substring(myarray[i].lastIndexOf('$&')+2,myarray[i].lastIndexOf('&%'));
			//	alert(stopchk)
			jq('[name=stops]:checked').each(function() {
				 var data = jq(this).val();
				if(stopchk == data)	{
					stops[a] = myarray[i];
					a++;
				}
			 });
		}
		var common1  = SimpleJsLoops(airline,stops);
		a =0;
		for(i=0;i<myarray.length;i++)
		{
			var farerulechk=myarray[i].substring(myarray[i].lastIndexOf('|$')+2,myarray[i].lastIndexOf('$*'));
			jq('[name=farerule]:checked').each(function() {
				 var data = jq(this).val();
				if(farerulechk == data)	{
					farerule[a] = myarray[i];
					a++;
				}
			 });
		}
		var common2  = SimpleJsLoops(common1,farerule);
		a = 0;
		for(i=0;i<myarray.length;i++)
		{
			var price=parseInt(myarray[i].substring(myarray[i].lastIndexOf('&%')+2,myarray[i].lastIndexOf('%')));
				var minprice = parseInt(remcommas(jq("#minPrice").text()));
				var maxprice = parseInt(remcommas(jq("#maxPrice").text()));
				if(minprice <= price && price  <= maxprice)	{
					pricerange[a] = myarray[i];
					a++;
				}
			 
		}
		a=0;
		var common3  = SimpleJsLoops(common2,pricerange);
		for(i=0;i<myarray.length;i++)
		{
			var departarr=myarray[i].substring(myarray[i].lastIndexOf('*@')+2,myarray[i].lastIndexOf('@$')).split(" ");
			var depart =  parseInt(departarr[2].replace(":",""));
			
			var mindepart = parseInt(jq("#minTime_1").text().replace(":",""));
			var maxdepart = parseInt(jq("#maxTime_1").text().replace(":",""));
				
				if(mindepart <= depart && depart  <= maxdepart)	{
					departrange[a] = myarray[i];
					a++;
				}
			 
		}
		
		var common4  = SimpleJsLoops(common3,departrange);
		var matrixdepart = new Array();
		a = 0;
		for(i=0;i<myarray.length;i++)
		{
			var departarr=myarray[i].substring(myarray[i].lastIndexOf('*@')+2,myarray[i].lastIndexOf('@$')).split(" ");
			var depart = parseInt(departarr[2].replace(":",""));
			jq('[name=matrixDepart]:checked').each(function() {
				 var data = jq(this).val().split("|");
				 //alert(data[0] + ":" + data[1]);
				 if(parseInt(data[0]) <= depart && depart  <= parseInt(data[1]))	{
						matrixdepart[a] = myarray[i];
						a++;
					}
			 });	
		}
		
		
		var common = SimpleJsLoops(common4, matrixdepart);
		for(i=0;i<myarray.length;i++)
		{
			document.getElementById(myarray[i]).style.visibility = "hidden";
			document.getElementById(myarray[i]).style.display = "none";
		}
		for(i=0;i<common.length;i++)
		{
			document.getElementById(common[i]).style.visibility = "visible";
			document.getElementById(common[i]).style.display = "block";
		}
		if(common.length == 0){
			jq("#noResult").show();
			jq("#flight_onway").hide();
			
		}else{
			jq("#noResult").hide();
			jq("#flight_onway").show();
			if(jq("#wayflag").val() == "twoway"){
				jq("#flight_onward").show();
				jq("#flight_return").show();
			}
		}	
	};
Res.RetFilter = function(){
		
		var divsCollection = new Array();var myarray = new Array();var retmyarray = new Array();var airline = new Array();	var stops = new Array();var farerule = new Array();	var pricerange = new Array();var departrange = new Array();
		divsCollection = document.getElementsByTagName('div');
		var j=0;
		var r =0;
		for(i=0;i<divsCollection.length;i++){
			var v = divsCollection[i].getAttribute('id');
			if(v!=null){
				if(v.indexOf("rettid_")!=-1) {
					myarray[j++]=v;
				}
			}
		}
		var a =0;
		for(i=0;i<myarray.length;i++)
		{
			var airlinecheck=myarray[i].substring(myarray[i].lastIndexOf('%')+1,myarray[i].lastIndexOf('|'));
			jq('[name=retcarrierFare]:checked').each(function() {
				 var data = jq(this).val();
				 if(airlinecheck.indexOf(data) >= 0)	{
					// alert(airlinecheck +":" +data );
					airline[a] = myarray[i];
					a++;
				}
			 });
		}
		//alert(airline.length)
		a =0;
		for(i=0;i<myarray.length;i++)
		{
			var stopchk=myarray[i].substring(myarray[i].lastIndexOf('$&')+2,myarray[i].lastIndexOf('&%'));
			//	alert(stopchk)
			jq('[name=stops]:checked').each(function() {
				 var data = jq(this).val();
				if(stopchk == data)	{
					stops[a] = myarray[i];
					a++;
				}
			 });
		}
	
		var common1  = SimpleJsLoops(airline,stops);
	
		a =0;
		for(i=0;i<myarray.length;i++)
		{
			var farerulechk=myarray[i].substring(myarray[i].lastIndexOf('|$')+2,myarray[i].lastIndexOf('$*'));
			jq('[name=farerule]:checked').each(function() {
				 var data = jq(this).val();
				if(farerulechk == data)	{
					farerule[a] = myarray[i];
					a++;
				}
			 });
		}
		var common2  = SimpleJsLoops(common1,farerule);
		
		a = 0;
		for(i=0;i<myarray.length;i++)
		{
			var price=parseInt(myarray[i].substring(myarray[i].lastIndexOf('&%')+2,myarray[i].lastIndexOf('%')));
				var minprice = parseInt(remcommas(jq("#minPrice1").text()));
				var maxprice = parseInt(remcommas(jq("#maxPrice1").text()));
				if(minprice <= price && price  <= maxprice)	{
					pricerange[a] = myarray[i];
					a++;
				}
			 
		}
		a=0;
		var common3  = SimpleJsLoops(common2,pricerange);
		
		for(i=0;i<myarray.length;i++)
		{
			var departarr=myarray[i].substring(myarray[i].lastIndexOf('*@')+2,myarray[i].lastIndexOf('@$')).split(" ");
			var depart =  parseInt(departarr[2].replace(":",""));
			
			var mindepart = parseInt(jq("#minTime_2").text().replace(":",""));
			var maxdepart = parseInt(jq("#maxTime_2").text().replace(":",""));
				
				if(mindepart <= depart && depart  <= maxdepart)	{
					departrange[a] = myarray[i];
					a++;
				}
			 
		}
		
		var common4  = SimpleJsLoops(common3,departrange);
		
		var matrixdepart = new Array();
		a = 0;
		for(i=0;i<myarray.length;i++)
		{
			var departarr=myarray[i].substring(myarray[i].lastIndexOf('*@')+2,myarray[i].lastIndexOf('@$')).split(" ");
			var depart = parseInt(departarr[2].replace(":",""));
			jq('[name=matrixDepart]:checked').each(function() {
				 var data = jq(this).val().split("|");
				 //alert(data[0] + ":" + data[1]);
				 if(parseInt(data[0]) <= depart && depart  <= parseInt(data[1]))	{
						matrixdepart[a] = myarray[i];
						a++;
					}
			 });	
		}
		
		
		var common = SimpleJsLoops(common4, matrixdepart);
		
		for(i=0;i<myarray.length;i++)
		{
			document.getElementById(myarray[i]).style.visibility = "hidden";
			document.getElementById(myarray[i]).style.display = "none";
		}
		for(i=0;i<common.length;i++)
		{
			document.getElementById(common[i]).style.visibility = "visible";
			document.getElementById(common[i]).style.display = "block";
		}
		
	};
	Res.Sort = function (sorton) {
		jq("#sortval").val(sorton);
		var myarray = new Array();
		var myarray = new Array();
		var retmyarray = new Array();
		var divsCollection = new Array();
		divsCollection = document.getElementsByTagName('div');
		var j=0;
		var r =0;
		for(i=0;i<divsCollection.length;i++){
			var v = divsCollection[i].getAttribute('id');
			if(v!=null){
				if(v.indexOf("resultid_")!=-1) {
					myarray[j++]=v;
				}else if(v.indexOf("rettid_")!=-1) {
					retmyarray[r++]=v;
				}
			}
		}
		
		if(sorton==1) {
			myarray.sort(sortcarrier);
		}else if(sorton==2){
			myarray.sort(sortdepart);
		}else if(sorton==3){
			myarray.sort(sortarrive);
		}else if(sorton==4){
			myarray.sort(sortstop);
		}else if(sorton==5){
			myarray.sort(sortfare);
		}else if(sorton == 6){
			retmyarray.sort(sortcarrier);
		}else if(sorton == 7){
			retmyarray.sort(sortdepart);
		}else if(sorton == 8){
			retmyarray.sort(sortarrive);
		}else if(sorton == 9){
			retmyarray.sort(sortfare);
		}
		
		for(i=myarray.length-1;i>0;i--){
			div1 = document.getElementById(myarray[i-1]);
			div1.parentNode.insertBefore(div1, document.getElementById(myarray[i]));
		}
	
		
		for(i=retmyarray.length-1;i>0;i--){
			div1 = document.getElementById(retmyarray[i-1]);
			div1.parentNode.insertBefore(div1,  document.getElementById(retmyarray[i]));
		}
	
		
	};
	
	Res.Sort(5);
	if(jq("#wayflag").val() == "twoway"){
		Res.Sort(9);
		select_Rounfare();
	}
	Res.startFilter();
	Res.Init();
  };

});	
function formatTime(hrs,min)
{
	if(parseInt(hrs)<10)
	 hrs="0"+hrs;
	if(parseInt(min)<10)
	 min="0"+min;
	 
	return hrs+":"+min;
}
function converttime(timeStr)
{
	alert("time : "+timeStr)
    var meridian = timeStr.substr(timeStr.length-2).toLowerCase();
    var hours    = timeStr.substring(0, timeStr.indexOf(':'));
    var minutes  = timeStr.substring(timeStr.indexOf(':')+1, timeStr.indexOf(' '));
    if (meridian=='pm')
    {
        hours = (hours=='12') ? '00' : parseInt(hours)+12 ;
    }
    else if(hours.length<2)
    {
        hours = '0' + hours;
    }
    return hours+':'+minutes;
}
function SimpleJsLoops(x, y){
    var ret = [];
    for (var i = 0; i < x.length; i++) {
        for (var z = 0; z < y.length; z++) {
            if (x[i] == y[z]) {
                ret.push(x[i]);
                break;
            }
        }
    }
    return ret;            
}
function filterairlines(airlinetype,mode)
{
		// document.getElementById("filterairlienvalue").value=airlinetype;
		 
			var divsCollection = new Array();
			var myarray = new Array();
			var retmyarray = new Array();
			divsCollection = document.getElementsByTagName('div');
			var j=0;
			var r =0;
			for(i=0;i<divsCollection.length;i++){
				var v = divsCollection[i].getAttribute('id');
				if(v!=null){
					if(v.indexOf("resultid_")!=-1) {
						myarray[j++]=v;
					}else if(v.indexOf("rettid_")!=-1) {
						retmyarray[r++]=v;
					}
				}
			}
			if(mode == "O" || mode == "OR"){
				for(i=0;i<myarray.length;i++)
				{
					var airlinecheck=myarray[i].substring(myarray[i].lastIndexOf('%')+1,myarray[i].lastIndexOf('|'));
					//alert(airlinecheck +":"+ airlinetype)
					if(airlinetype == "ALL" || airlinecheck.indexOf(airlinetype) >= 0)	{
						document.getElementById(myarray[i]).style.visibility = "visible";
						document.getElementById(myarray[i]).style.display = "block";
					}else {
						document.getElementById(myarray[i]).style.visibility = "hidden";
						document.getElementById(myarray[i]).style.display = "none";
					}
				}
			}
			if(mode == "R" || mode == "OR"){
				for(i=0;i<retmyarray.length;i++)
				{
					var airlinecheck=retmyarray[i].substring(retmyarray[i].lastIndexOf('%')+1,retmyarray[i].lastIndexOf('|'));
					//alert(airlinecheck +":"+ airlinetype)
					if(airlinetype == "ALL" || airlinecheck.indexOf(airlinetype) >= 0)	{
						document.getElementById(retmyarray[i]).style.visibility = "visible";
						document.getElementById(retmyarray[i]).style.display = "block";
					}else {
						document.getElementById(retmyarray[i]).style.visibility = "hidden";
						document.getElementById(retmyarray[i]).style.display = "none";
					}
				}
			}
		 //sortercord(document.getElementById("sortval").value);
}
function sortcarrier(a,b){
	var x = a.substring(a.indexOf('*')+1,a.lastIndexOf('*'));
	var y = b.substring(b.indexOf('*')+1,b.lastIndexOf('*'));
	return ((x < y) ? -1 : ((x > y) ? 1 : 0));
}
function sortdepart(a,b){
	var x = a.substring(a.indexOf('*@')+2,a.lastIndexOf('@$'));
	var y = b.substring(b.indexOf('*@')+2,b.lastIndexOf('@$'));
	return ((x < y) ? -1 : ((x > y) ? 1 : 0));
}
function sortarrive(a,b){
	var x = a.substring(a.indexOf('@$')+2,a.lastIndexOf('$&'));
	var y = b.substring(b.indexOf('@$')+2,b.lastIndexOf('$&'));
	return ((x < y) ? -1 : ((x > y) ? 1 : 0));
}
function sortstop(a,b){
	var x = a.substring(a.indexOf('$&')+2,a.lastIndexOf('&%'));
	var y = b.substring(b.indexOf('$&')+2,b.lastIndexOf('&%'));
	x =  parseInt(x);
	y =  parseInt(y);
	return ((x < y) ? -1 : ((x > y) ? 1 : 0));
}
function sortfare(a,b){
	var x = a.substring(a.indexOf('&%')+2,a.lastIndexOf('%'));
	var y = b.substring(b.indexOf('&%')+2,b.lastIndexOf('%'));
	x =  parseInt(x);
	y =  parseInt(y);
	return ((x < y) ? -1 : ((x > y) ? 1 : 0));
}
function DisplayFareresult(flightarray,tr_type)
{
			var flightbuffer=flightarray;
			
			var flightbufferarray =flightbuffer.split("!");
			
			var farerulesdiv="farerulesdiv";
			var event="event";
			var s="";
			var strVar="";
			for(var p=0;p<flightbufferarray.length-1;p++)
			{	
				
				var flightdetails =flightbufferarray[p].split("~");	
						
				var airlinebuffer = flightdetails[2]+"";
				var farebuffer = flightdetails[5]+"";
				var FareRules = flightdetails[4]+"";
				var discounted_totalfare = flightdetails[7]+"";
				
				var airlinedetails = airlinebuffer.split("#");	
				var faredetails = farebuffer.split(",");	
				var discounted_totalfare = flightdetails[7]+"";
				var DepartflightBufffer = airlinedetails[0]+"";
				var onewayflightarry=DepartflightBufffer.split("^");
				var ReturnflightBufffer=null;;
				var twowayflightarry=null;
				var rowspan_line=onewayflightarry.length;
				
				if(airlinedetails.length>1)
				{
					ReturnflightBufffer = airlinedetails[1]+"";
					twowayflightarry=ReturnflightBufffer.split("^");
					rowspan_line=onewayflightarry.length+twowayflightarry.length+1;
				}
			
				
				var divid=flightdetails[1];
				var flightid=flightdetails[0];
				divid=decodeURL(divid);
				//alert("1");
				
				strVar+="<div id='"+divid+"'>";
				strVar += "<table width=\"100%\" border=\"0\" cellspacing=\"0\" cellpadding=\"0\" class=\"flight_result_tbl\" >";
				strVar += "                	<tr>";
				strVar += "                    	<td class=\"border_l border_b line_20\">";
				strVar += "                        	<table width=\"100%\" border=\"0\" cellspacing=\"0\" cellpadding=\"0\">";
			
								for (var q = 0; q < onewayflightarry.length; q++) 
								{
									
									var onwardflight=onewayflightarry[q].split("|");
									//alert(onwardflight);
									//var depnoofstops = onewayflightarry.length-1;
									var depnoofstops = onwardflight[8];
									var stop = "Non-Stop";
									if(depnoofstops == 1){
										stop = "1 Stop";
									}else if(depnoofstops > 1){
										stop = depnoofstops+" Stops";
									}
									var farerules = decodeURL(onwardflight[13]).split("|")[0].split("<br>");
									var ref = "Refundable";
									if(farerules[0].indexOf("Non Refundable") > 0 || decodeURL(onwardflight[13]).split("|")[0] == "NR")
										ref = "Non Refundable";
									
									
									strVar += "                              <tr align=\"center\">";
									strVar += "                                <td width=\"16%\"><img src=\".\/airlineimg\/"+onwardflight[1]+".gif\" width=\"27\" height=\"23\" alt=\""+onwardflight[3]+"\" \/><br \/>"+onwardflight[3]+" - "+onwardflight[2]+"<\/td>";
									strVar += "                                <td width=\"16%\">"+onwardflight[5]+"<br \/><strong class=\"disp_block_inl\" title=\""+onwardflight[4]+"\">"+onwardflight[9]+"<\/strong>";
									if(onwardflight[15] != null && onwardflight[15] != "" ){ 
										strVar += "                             <\/br><span class=\"fnt_10\">"+onwardflight[15]+"<\/span>";
									}
									strVar += "                             <\/td>";
									strVar += "                                <td width=\"16%\">"+onwardflight[7]+"<br \/><strong class=\"disp_block_inl\" title=\""+onwardflight[6]+"\">"+onwardflight[10]+"<\/strong>";
									if(onwardflight[16] != null && onwardflight[16] != "" ){ 
										strVar += "                             <\/br><span class=\"fnt_10\">"+onwardflight[16]+"<\/span>";
									}
									strVar += "                             <\/td>";
									strVar += "                                <td width=\"16%\" >"+ref+"<br \/>";
									strVar += "									<em class=\"ico_info_2\" title=\"Fare Rules\">i<\/em>"+print_fareRules(onwardflight[13],tr_type);
									//strVar += '                                 <div style="display: none;" class="popup_arow farerules" ><div id="hover_popup_fare_rule" class="hover_popup"><strong class="disp_block bg_gray_midium padding">Fare Rules</strong><div class="padding"><table width="100%" border="0" cellspacing="0" cellpadding="0" class="line_20"><tr><td colspan="2" class="border_b">This fare is Non-Refundable</td></tr><tr><td class="border_b" width="30%"><strong>Booking Class</strong></td><td class="border_b" width="70%">X</tr><tr><td class="border_b"><strong>Re-Schedule Charges</strong></td><td class="border_b">Rs. 1,000 per pax per sector + Fare difference (if any) + Sen/ice fee of Rs. 250</td></tr><tr><td class="border_b"><strong>Cancellation Charges</strong></td><td class="border_b">Airline charge of Rs. 1,000 per pax per sector-"-Service charges of Rs. 250 per passenger per sector</td></tr></table></div></div></div><\/td>';
									strVar += "                                <td width=\"16%\">"+onwardflight[11]+"<br \/>"+stop+"<\/td>";
									strVar += "                              <\/tr>";
									if(onwardflight[14] != null && onwardflight[14] != "null" && onwardflight[14] != ""){
										strVar += "                              <tr>";
										strVar += "                                <td colspan=\"5\" align=\"left\">"+onwardflight[14]+"<span class=\"connect_flight_tip\">Change flight at Indore. Layover: 01 hr 10 min<\/span>&nbsp;<\/td>";
										strVar += "                           <\/tr>";
									}
									if(onwardflight[17] != undefined && onwardflight[17] != "" && onwardflight[17] != "undefined"  ){
									strVar += "                              <tr>";
									strVar += "                              <td colspan=\"5\" align=\"left\"><span class=\"fare_tip\">*"+onwardflight[17]+"</span></td>";
									strVar += "                              </tr>";
									}
								}
									strVar += "                            <\/table>";
								
				if(airlinedetails.length>1) // if mode == round 
				{
						strVar += "                            <hr \/>";
						strVar += "                        	<table width=\"100%\" border=\"0\" cellspacing=\"0\" cellpadding=\"0\">";
						for (var r = 0; r < twowayflightarry.length ; r++) 
						{
							//var retnoofstops = twowayflightarry.length-1;
							
							
							var returnflight=twowayflightarry[r].split("|");
							//alert(returnflight);
							var retnoofstops = returnflight[8];
							var stop = "Non-Stop";
							if(retnoofstops == 1){
								stop = "1 Stop";
							}else if(retnoofstops > 1){
								stop = retnoofstops+" Stops";
							}
							var farerules = decodeURL(returnflight[13]).split("|")[0].split("<br>");
							var ref = "Refundable";
							if(farerules[0].indexOf("Non Refundable") > 0 || decodeURL(returnflight[13]).split("|")[0] == "NR")
								ref = "Non Refundable";
							strVar += "                              <tr align=\"center\">";
							strVar += "                                <td width=\"16%\"><img src=\".\/airlineimg\/"+returnflight[0]+".gif\" width=\"27\" height=\"23\" alt=\""+returnflight[3]+"\" \/><br \/>"+returnflight[3]+" - "+returnflight[2]+"<\/td>";
							strVar += "                                <td width=\"16%\">"+returnflight[5]+"<br \/><strong class=\"disp_block_inl\" title=\""+returnflight[4]+"\">"+returnflight[9]+"<\/strong><\/td>";
							strVar += "                                <td width=\"16%\">"+returnflight[7]+"<br \/><strong class=\"disp_block_inl\" title=\""+returnflight[6]+"\">"+returnflight[10]+"<\/strong><\/td>";
							strVar += "                                <td width=\"16%\" >"+ref+"<br \/><em class=\"ico_info_2\" title=\"Fare Rules\">i<\/em>"+print_fareRules(returnflight[13],tr_type);;
							strVar += "                                <td width=\"16%\">"+returnflight[11]+"<br \/>"+stop+"<\/td>";
							strVar += "                              <\/tr>";
							//strVar += "                              <tr>";
							//strVar += "                                <td colspan=\"5\" align=\"left\"><span class=\"connect_flight_tip\">Change flight at Indore. Layover: 01 hr 10 min<\/span>&nbsp;<\/td>";
							//strVar += "                           <\/tr>";
							/*if(tr_type == 1 && returnflight[17] != "" ){
								strVar += "                              <tr>";
								strVar += "                              <td colspan=\"5\" align=\"left\"><span class=\"fare_tip\">*"+returnflight[17]+"</span></td>";
								strVar += "                              </tr>";
							}*/
						}
						strVar += "                            <\/table>";
				}
				strVar += "                        <\/td>";
				strVar += "                        <td width=\"20%\" align=\"center\" class=\"border_r border_b\">";
				strVar += "                            <strong class=\"fnt_18\"><span class=\"webrupee\">Rs. <\/span>"+priceformat(flightdetails[3])+"<\/strong> <em id=\"1\" class=\"ico_info\">i<\/em>"+print_fare(farebuffer,'1')+"<br \/>";
				strVar += '								<span id="netfare" class="col_gray fnt_14 fnt_bold"><span class="webrupee">Rs. </span>'+priceformat(flightdetails[6])+ "<em id=\"5\" class=\"ico_info_disc\">i<\/em>"+print_fare(farebuffer,'2')+"</span><br />";
				strVar += "                            <span class=\"button\" onclick=\"bookflight('"+flightdetails[0]+"')\">Book<\/span><br/><br/>                            ";
				strVar += "                        <\/td>";
				strVar += "                    <\/tr>";
				
				strVar += "                <\/table>";
				strVar += "                <\/div>";

			}
		
			jq("#resultdiv").html(strVar);// = strVar ; 
		 
		//sortercord(5);
		
	}

function print_fareRules(farerules,tr_type){
	var rules = decodeURL(farerules);
	
	
	var strVar = '<div style="display: none;" class="popup_arow farerules" >';
	strVar += '<div id="hover_popup_fare_rule" class="hover_popup"><strong class="disp_block bg_gray_midium padding">Fare Rules</strong>';
	strVar += '<div class="padding"><table width="100%" border="0" cellspacing="0" cellpadding="0" class="line_20">';
	if(farerules != "" && tr_type == 1){
		var rules_str = rules.split("|");	
		for(var i=0;i< rules_str.length ;i++){
			
			strVar += '<tr><td colspan="2" class="border_b">'+rules_str[i]+'</td></tr>';
		}
		/*var cancellation ="";
		var datechange = "";
		var RF = "";
		var bagage = "";
		var bookingCls = "";
			//alert(rules_str[0].indexOf("<br>"))
		
		if(rules_str[0].indexOf("<br>") > 0){
			 cancellation = rules_str[2].split(":")[1];
			 datechange = rules_str[1].split(":")[1];
			 var common = rules_str[0].split("<br>");
			 RF = common[0];
			 bagage = common[1];
			 if(common.length > 2)
			bookingCls = common[2].split(":")[1];
		}else{
			if(rules_str.length > 3){
				 cancellation = rules_str[1].split(":")[1];
				 datechange = rules_str[2].split(":")[1];
				 var common = rules_str[0].split("<br>");
				 RF = rules_str[0].substring(0,rules_str[0].indexOf("Booking"));
				 bookingCls = rules_str[0].split(":")[1];//.substring(rules_str[0].indexOf(":"),rules.indexOf("|"));
			}else{
				cancellation = rules_str[1].split(":")[1];
				 datechange = rules_str[2].split(":")[1];
				 var common = rules_str[0].split("<br>");
				 RF = rules_str[0];
				 bookingCls = rules_str[0].split(":")[1];
			}
		}
		
		strVar += '<tr><td colspan="2" class="border_b">'+RF+'<br>'+bagage+'</td></tr>';
		
		strVar += '<tr><td class="border_b" width="30%"><strong>Booking Class</strong></td><td class="border_b" width="70%">'+bookingCls+'</tr>';
		strVar += '<tr><td class="border_b"><strong>Re-Schedule Charges</strong></td>';
		
		strVar += '<td class="border_b">'+datechange+'</td></tr>';
		
		strVar += '<tr><td class="border_b"><strong>Cancellation Charges</strong></td>';
	
		strVar += '<td class="border_b">'+cancellation+'</td>';
		*/
		
	}
	else if(farerules != "" && tr_type == 5){
		var rules_str = rules.split("|");	
		var cancellation = rules_str[0];
		var datechange = rules_str[1];
	
		
		for(var i=0;i< rules_str.length ;i++){
			
			strVar += '<tr><td class="border_b">'+rules_str[i]+'</td></tr>';
		}
		//strVar += '<tr><td colspan="2" class="border_b">This fare is Non-Refundable</td></tr>';
		
		//strVar += '<tr><td class="border_b" width="30%"><strong>Booking Class</strong></td><td class="border_b" width="70%">X</tr>';
		/*strVar += '<tr><td class="border_b"><strong>Re-Schedule Charges</strong></td>';
		
		strVar += '<td class="border_b">'+datechange+'</td></tr>';
		
		strVar += '<tr><td class="border_b"><strong>Cancellation Charges</strong></td>';
	
		strVar += '<td class="border_b">'+cancellation+'</td>';
		*/
		
	}
	return strVar += '</tr></table></div></div></div><\/td>';
}
function print_fare(farebreakup,type){
	var faredetails = farebreakup.split(",");
	var actbasefare = parseFloat(faredetails[0]).toFixed(2);
	var psa = faredetails[7];
	
	 var Tax = parseFloat(faredetails[1]).toFixed(2);  
	 var Stax = parseFloat(faredetails[2]).toFixed(2);  
	 var TCharge = parseFloat(faredetails[3]).toFixed(2);  
	 var discount = parseFloat(faredetails[5]).toFixed(2);
	 var Scharge = parseFloat(faredetails[4]).toFixed(2);
	 var servicetax = parseFloat(Stax).toFixed(2);
	var Tmarkup = parseFloat(faredetails[6]).toFixed(2);

	var actualtotalfare = parseFloat(actbasefare*1.00+Tax*1.00+Stax*1.00+TCharge*1.00+Tmarkup*1.00).toFixed(2);

	var agentfare=parseFloat((actualtotalfare*1.00+Scharge*1.00)-(discount*1.00+Tmarkup*1.00+TCharge*1.00)).toFixed(2);
	var less = parseFloat(discount*1.00+Tmarkup*1.00).toFixed(2);
	
	var strVar = '<div style="display: none;" class="popup_arow"><div id="hover_popup_fare" class="hover_popup">';
	strVar += '<strong class="disp_block bg_gray_midium padding">Fare Breakup</strong>';
	strVar += '<div class="padding"><table width="100%" border="0" cellspacing="0" cellpadding="0" class="line_25"><tr>';
	strVar += '<tr><td width="72%" class="border_b">Base Fare</td><td width="28%" class="border_b" align="right"><span class="webrupee">Rs</span> '+priceformat(actbasefare)+'</td></tr>';
	strVar += '<tr><td class="border_b">Airport Tax</td><td class="border_b" align="right"><span class="webrupee">Rs</span> '+priceformat(Tax)+'</td></tr>';
	strVar += '<tr><td class="border_b">ServiceTax</td><td class="border_b" align="right"><span class="webrupee">Rs</span> '+priceformat(servicetax)+'</td></tr>';
	if(TCharge != '0.00')
		strVar += '<tr><td class="border_b">Transaction Charges/Fees</td><td class="border_b" align="right"><span class="webrupee">Rs</span> '+priceformat(TCharge)+'</td></tr>';
	
	//Written by Ravi
	//strVar += '<tr><td class="border_b">Discount</td><td class="border_b" align="right"><span class="webrupee">Rs</span> '+priceformat(discount)+'</td></tr>';
	strVar += '<tr><td class="border_b">Markup</td><td class="border_b" align="right"><span class="webrupee">Rs</span> '+priceformat(faredetails[6])+'</td></tr>';
	//strVar += '<tr><td class="border_b">Commission</td><td class="border_b" align="right"><span class="webrupee">Rs</span> '+priceformat(faredetails[8])+'</td></tr>';
	//Written by Ravi End
	
	strVar += '<tr class="bg_gray_midium"><td><strong>Gross Fare</strong></td><td align="right"><strong><span class="webrupee">Rs</span> '+priceformat(actualtotalfare)+'</td></strong></tr>';
	//if(type == 2){
	strVar += '<tr><td class="border_b">Discount/Markup</td><td class="border_b" align="right">-<span class="webrupee">Rs</span> '+priceformat(less)+'</td></tr>';
	strVar += '<tr class="bg_gray_midium"><td><strong>Net Fare</strong></td><td align="right"><strong><span class="webrupee">Rs</span> '+priceformat(agentfare)+'</td></strong></tr>';
	//}
	strVar += '</table></div></div></div>';
		
	return strVar;
}
function print_fare_select(onwBreakup,retBreakup){
	var faredetails = onwBreakup.split(",");
	var retfaredetails = retBreakup.split(",");
	var actbasefare = parseFloat((faredetails[0]*1.00) + (retfaredetails[0]*1.00)).toFixed(2);
	var psa = faredetails[7];
	
	 var Tax = parseFloat((faredetails[1]*1.00) + (retfaredetails[1]*1.00)).toFixed(2) ;  
	 var Stax = parseFloat(faredetails[2]*1.00 + (retfaredetails[2]*1.00)).toFixed(2);  
	 var TCharge = parseFloat(faredetails[3]*1.00 + (retfaredetails[3]*1.00)).toFixed(2);  
	 var discount = parseFloat((faredetails[5]*1.00) + (retfaredetails[5]*1.00)).toFixed(2);
	 var Scharge = parseFloat((faredetails[4]*1.00) + (retfaredetails[4]*1.00)).toFixed(2);
	 var servicetax = parseFloat((Stax*1.00)).toFixed(2);
	var Tmarkup = parseFloat(faredetails[6]*1.00 + (retfaredetails[6]*1.00)).toFixed(2);
	 
	var actualtotalfare = parseFloat((actbasefare*1.00+Tax*1.00+Stax*1.00+TCharge*1.00+Tmarkup*1.00)).toFixed(2);
	var agentfare=parseFloat((actualtotalfare*1.00+Scharge*1.00)-(discount*1.00+Tmarkup*1.00+TCharge*1.00)).toFixed(2);
	
	var strVar = '<div style="display: none;" class="popup_arow"><div id="hover_popup_fare" class="hover_popup">';
	strVar += '<strong class="disp_block bg_gray_midium padding">Fare Breakup</strong>';
	strVar += '<div class="padding"><table width="100%" border="0" cellspacing="0" cellpadding="0" class="line_25"><tr>';
	strVar += '<tr><td width="72%" class="border_b">Base Fare</td><td width="28%" class="border_b" align="right"><span class="webrupee">Rs</span> '+priceformat(actbasefare)+'</td></tr>';
	strVar += '<tr><td class="border_b">Airport Tax</td><td class="border_b" align="right"><span class="webrupee">Rs</span> '+priceformat(Tax)+'</td></tr>';
	strVar += '<tr><td class="border_b">ServiceTax</td><td class="border_b" align="right"><span class="webrupee">Rs</span> '+priceformat(servicetax)+'</td></tr>';
	if(TCharge != '0.00')
	strVar += '<tr><td class="border_b">Transaction Charges/Fees</td><td class="border_b" align="right"><span class="webrupee">Rs</span> '+priceformat(TCharge)+'</td></tr>';
	
	//Written by Ravi
	//strVar += '<tr><td class="border_b">Discount</td><td class="border_b" align="right"><span class="webrupee">Rs</span> '+priceformat(discount)+'</td></tr>';
	strVar += '<tr><td class="border_b">Markup</td><td class="border_b" align="right"><span class="webrupee">Rs</span> '+priceformat(faredetails[6]*1 + (retfaredetails[6]*1))+'</td></tr>';
	//strVar += '<tr><td class="border_b">Commission</td><td class="border_b" align="right"><span class="webrupee">Rs</span> '+priceformat(faredetails[8]*1 + (retfaredetails[8]*1) )+'</td></tr>';
	//Written by Ravi End
	
	strVar += '<tr class="bg_gray_midium"><td><strong>Gross Fare</strong></td><td align="right"><strong><span class="webrupee">Rs</span> '+priceformat(actualtotalfare)+'</td></strong></tr>';
	strVar += '<tr><td class="border_b">Discount/Markup</td><td class="border_b" align="right">-<span class="webrupee">Rs</span> '+priceformat(parseFloat((discount*1+Tmarkup*1+TCharge*1)))+'</td></tr>';
	strVar += '<tr class="bg_gray_midium"><td><strong>Net Fare</strong></td><td align="right"><strong><span class="webrupee">Rs</span> '+priceformat(agentfare)+'</td></strong></tr>';
	strVar += '</table></div></div></div>';
		
	return strVar;
}
function DisplayFareresultRet(flightarray,type)
{
		var flightbuffer=flightarray;
		
		var flightbufferarray =flightbuffer.split("!");
		
		
		var strVar="";
		var initial = 0;
		for(var p=0;p<flightbufferarray.length-1;p++)
		{	
			//var toalfare = flightdetails[3]*1;
			var flightdetails =flightbufferarray[p].split("~");	
			// 0, Id
			// 1, DivID
			// 2, AirlineDtlsBufffer
			// 3, TotaFare
			// 4, Fare Rules
			// 5, FareDtlsBuffer
			// 6, Color
			
			//var noofstops = getFlightSegments().length-1;
			//rowspan_line=flight_lenm+flight_len_ret+1;
			
			var airlinebuffer = flightdetails[2]+"";
			var farebuffer = flightdetails[5]+"";
			var FareRules = flightdetails[4]+"";
			var discounted_totalfare = flightdetails[7]+"";
			
			var airlinedetails = airlinebuffer.split("#");	
			var faredetails = farebuffer.split(",");	
			
			var DepartflightBufffer = airlinedetails[0]+"";
			var onewayflightarry=DepartflightBufffer.split("^");
			var ReturnflightBufffer=null;;
			var twowayflightarry=null;
			var rowspan_line=onewayflightarry.length;
			
			if(airlinedetails.length>1)
			{
				ReturnflightBufffer = airlinedetails[1]+"";
				twowayflightarry=ReturnflightBufffer.split("^");
				rowspan_line=onewayflightarry.length+twowayflightarry.length+1;
			}
		
			
			var divid=flightdetails[1];
			var flightid=flightdetails[0];
			divid=decodeURL(divid);
			//alert("1");
			
			strVar+="<div id='"+divid+"'>";
			strVar += "<table width=\"100%\" border=\"0\" cellspacing=\"0\" cellpadding=\"0\" class=\"line_20 border_b flight_result_tbl\">";
			strVar += "                      <tr align=\"center\">";
       		strVar += "                        <td width=\"75%\">";
       		
		
							for (var q = 0; q < onewayflightarry.length; q++) 
							{
								
								var onwardflight=onewayflightarry[q].split("|");
								//alert(onwardflight);
								//var depnoofstops = onewayflightarry.length-1;
								var depnoofstops = onwardflight[8];
								var stop = "Non-Stop";
								if(depnoofstops == 1){
									stop = "1 Stop";
								}else if(depnoofstops > 1){
									stop = depnoofstops+" Stops";
								}
								/*var ref = "Refundable";
								if(farerules.indexOf("Non-Refundable") > 0 || decodeURL(onwardflight[13]).split("|")[0] == "NR")
									ref = "Non Refundable";*/
								strVar += "                            <table width=\"100%\" border=\"0\" cellspacing=\"0\" cellpadding=\"0\">";
								strVar += "                              <tr align=\"center\">";
					       		strVar += "                                <td width=\"25%\">";
					       		if(q == 0){
					       			if(type == 1){
					       				if(p==0)
					       					strVar += "                                    <input type=\"radio\"  name=\"onward\" value=\""+divid+"\" onclick=\"select_Rounfare()\"\  /><br \/>";
					       				else
					       					strVar += "                                    <input type=\"radio\"  name=\"onward\" value=\""+divid+"\" onclick=\"select_Rounfare()\"\/><br \/>";
					       			}else{
					       				if(p==flightbufferarray.length-2)
					       					strVar += "                                    <input type=\"radio\" name=\"return\" value=\""+divid+"\" onclick=\"select_Rounfare()\" \ /><br \/>";
					       				else
					       					strVar += "                                    <input type=\"radio\" name=\"return\" value=\""+divid+"\" onclick=\"select_Rounfare()\" \/><br \/>";
					       			}
					       		}
					       		strVar += "                                    <img src=\".\/airlineimg\/" + onwardflight[0] + ".gif\" width=\"27\" height=\"23\" alt=\""+onwardflight[3]+"\" \/>";
					       		strVar += "                                <\/td>";
					       		strVar += "                                <td width=\"16%\">"+onwardflight[5]+"<br \/><strong class=\"disp_block_inl\" title=\""+onwardflight[4]+"\">"+onwardflight[9]+"<\/strong>";
								if(onwardflight[15] != null && onwardflight[15] != "" ){ 
									strVar += "                             <\/br><span class=\"fnt_10\">"+onwardflight[15]+"<\/span>";
								}
								strVar += "                             <\/td>";
					       		strVar += "                                <td width=\"25%\">"+onwardflight[7]+"<br \/><strong class=\"disp_block_inl\" title=\""+onwardflight[6]+"\">"+onwardflight[10]+"<\/strong>";
					       		if(onwardflight[16] != null && onwardflight[16] != "" ){ 
									strVar += "                             <\/br><span class=\"fnt_10\">"+onwardflight[16]+"<\/span>";
								}
								strVar += "                             <\/td>";
					       		strVar += "                              <\/tr>";
					       		if(onwardflight[14] != null && onwardflight[14] != "null" && onwardflight[14] != ""){
									strVar += "                              <tr>";
									strVar += "                                <td colspan=\"5\" align=\"left\"><span class=\"connect_flight_tip\">Change flight at Indore. Layover: 01 hr 10 min<\/span>&nbsp;<\/td>";
									strVar += "                           <\/tr>";
								}
					       		strVar += "                              <tr align=\"center\">";
					       		strVar += "                                <td>" + onwardflight[3] + " - " + onwardflight[2] + "<\/td>";
					       		strVar += "                                <td colspan=\"2\" class=\"fnt_11 col_gray_dark\">"+onwardflight[11]+" - "+stop+" &nbsp; <em class=\"ico_info_2\" title=\"Fare Rules\">i<\/em>"+print_fareRules(onwardflight[13],1);
					       		strVar += "                              <\/tr>";
					       		strVar += "                            <\/table>";
					       		
					       		
					       	
							}
							strVar += "                        <\/td>";
							strVar += "                        <td width=\"25%\">";
				       		strVar += "                            <strong class=\"fnt_14\"><span class=\"webrupee\">Rs. <\/span>" +priceformat( flightdetails[3]) + "<\/strong> <em class=\"ico_info\">i<\/em>"+print_fare(farebuffer,'1')+"<br \/>";
				       		if(type == 1){
				       			strVar += '								<span id="netfare" class="col_gray fnt_14 fnt_bold"><span class="webrupee">Rs. </span>'+priceformat(flightdetails[6])+ "<em id=\"5\" class=\"ico_info_disc\">i<\/em>"+print_fare(farebuffer,'2')+"</span><br />";
				       		}else{
				       			strVar += '								<span id="netfare_2" class="col_gray fnt_14 fnt_bold"><span class="webrupee">Rs. </span>'+priceformat(flightdetails[6])+ "<em id=\"5\" class=\"ico_info_disc\">i<\/em>"+print_fare(farebuffer,'2')+"</span><br />";
				       		}
				       		strVar += "                        <\/td>";
				       		strVar += "                      <\/tr>";
				       		if(onwardflight[17] != "" ){
								strVar += "                              <tr>";
								strVar += "                              <td colspan=\"5\" align=\"left\"><span class=\"fare_tip\">*"+onwardflight[17]+"</span></td>";
								strVar += "                              </tr>";
							}
								strVar += "                            <\/table>";
							
								
		
			strVar += "                <\/div>";
			
		}
		
			
		
	if(type == 1)
		jq("#resultdiv").html(strVar);// = strVar ; 
	else{
		jq("#Retresultdiv").html(strVar);// = strVar ;
		//select_Rounfare();
	}
	//sortercord(5);
	
}
 function am_pm_to_hours(time) {
        console.log(time);
        var hours = Number(time.match(/^(\d+)/)[1]);
        var minutes = Number(time.match(/:(\d+)/)[1]);
        var AMPM = time.match(/\s(.*)$/)[1];
        if (AMPM == "pm" && hours < 12) hours = hours + 12;
        if (AMPM == "am" && hours == 12) hours = hours - 12;
        var sHours = hours.toString();
        var sMinutes = minutes.toString();
        if (hours < 10) sHours = "0" + sHours;
        if (minutes < 10) sMinutes = "0" + sMinutes;
        return (sHours +':'+sMinutes);
    }
 
 function decodeURL(str){
	    var s0, i, j, s, ss, u, n, f;
	    s0 = "";                // decoded str
	    for (i = 0; i < str.length; i++){   // scan the source str
	        s = str.charAt(i);
	        if (s == "+"){s0 += " ";}       // "+" should be changed to SP
	        else {
	            if (s != "%"){s0 += s;}     // add an unescaped char
	            else{               // escape sequence decoding
	                u = 0;          // unicode of the character
	                f = 1;          // escape flag, zero means end of this sequence
	                while (true) {
	                    ss = "";        // local str to parse as int
	                        for (j = 0; j < 2; j++ ) {  // get two maximum hex characters for parse
	                            sss = str.charAt(++i);
	                            if (((sss >= "0") && (sss <= "9")) || ((sss >= "a") && (sss <= "f"))  || ((sss >= "A") && (sss <= "F"))) {
	                                ss += sss;      // if hex, add the hex character
	                            } else {--i; break;}    // not a hex char., exit the loop
	                        }
	                    n = parseInt(ss, 16);           // parse the hex str as byte
	                    if (n <= 0x7f){u = n; f = 1;}   // single byte format
	                    if ((n >= 0xc0) && (n <= 0xdf)){u = n & 0x1f; f = 2;}   // double byte format
	                    if ((n >= 0xe0) && (n <= 0xef)){u = n & 0x0f; f = 3;}   // triple byte format
	                    if ((n >= 0xf0) && (n <= 0xf7)){u = n & 0x07; f = 4;}   // quaternary byte format (extended)
	                    if ((n >= 0x80) && (n <= 0xbf)){u = (u << 6) + (n & 0x3f); --f;}         // not a first, shift and add 6 lower bits
	                    if (f <= 1){break;}         // end of the utf byte sequence
	                    if (str.charAt(i + 1) == "%"){ i++ ;}                   // test for the next shift byte
	                    else {break;}                   // abnormal, format error
	                }
	            s0 += String.fromCharCode(u);           // add the escaped character
	            }
	        }
	    }
	    return s0;
	}
 
 function bookflight(flightid)
 {
 	document.getElementById("SelectedFlight").value=flightid;
 	document.resultForm.action="bookprogress.do";
 	document.resultForm.submit();
 }
 function continueflight()
 {
 	document.farediffForm.action="fareDiffCont.do";
 	document.farediffForm.submit();
 }
 function backflight(val)
 {
	 var isChrome = navigator.userAgent;
	//alert(document.referrer)
	 if(val == "0"){
		 if(isChrome.indexOf("Chrome")> 0 )
			 history.go(-1);
		 else if(isChrome.indexOf("Firefox")> 0)
			 history.go(-2);
	 }else{
		 if(isChrome.indexOf("Chrome")> 0 )
			 history.go(-2);
		 else if(isChrome.indexOf("Firefox")> 0)
			 history.go(-3);
	 }
 }

 function PsngrValidationcheck()
 {

	 	var acount=document.getElementById("adultcount").value;
	 	var ccount=document.getElementById("childcount").value;
	 	var icount=document.getElementById("infantcount").value;
	 	var user_mobile=document.getElementById("user_phno").value;
	 	var corporatetype=document.getElementById("corporatetype").value;
	 	var clttype = document.getElementById("clientType").value;
	 	var str=document.getElementById("user_email").value;
	 	var SR = document.getElementById("SR").value;
	 	var at="@";
	 	var dot=".";
	 	var lat=str.indexOf(at);
	 	var lstr=str.length;
	 	var ldot=str.indexOf(dot);
	 		
	 		
	 		for(var count=0;count<acount;count++)
	 		{
	 			var adulttype = "adulttype"+count;
	 			var afname="adultfname"+count;
	 			var alname="adultlname"+count;
	 		    var adob="adultdob"+count;
	 		    if(document.getElementById(adulttype).value=="")
				 {
				 	alert("Please enter Appropriate Title for Adult "+(count+1));
				 	document.getElementById(adulttype).focus();
				 	return false;
				 }
	 			 if(document.getElementById(afname).value=="")
	 			 {
	 			 	alert("Please enter First Name for Adult "+(count+1));
	 			 	document.getElementById(afname).focus();
	 			 	return false;
	 			 }
	 			 if(document.getElementById(alname).value=="")
	 			 {
	 			 	alert("Please enter Last Name for Adult "+(count+1));
	 			 	document.getElementById(alname).focus();
	 			 	return false;
	 			 }
	 			 if (document.getElementById(alname).value.length < 2)
                {
                    alert("LastName Should be Atleast 2 Characters for Adult "+(count+1));
                    document.getElementById(alname).focus();
                    return false;
                }
	 			 if(!(/^[a-zA-Z ]*$/.test(document.getElementById(afname).value) && /^[a-zA-Z ]*$/.test(document.getElementById(alname).value)))
	 			 {
	  			 	alert("Please enter Alphabetic name for Adult "+(count+1));
	  			 	document.getElementById(afname).focus();
	  			 	return false;
	  			 }
	  			 if(SR == "")
	 			 {
		 			 if(clttype != "ClientDomVersion1.0" && document.getElementById(adob).value=="")
		 			 {
		 			 	alert("Please selelct birthdate of Adult "+(count+1));
		 			 	return false;
		 			 }
		 			 
		 			 if(clttype != "ClientDomVersion1.0" ){
		 				if(document.getElementById("adultvisatype"+count).value==""){
		 					alert("Please enter Visa Type for Adult "+(count+1));
		 			 		document.getElementById("adultvisatype"+count).focus();
		 			 		return false;
		 				}
		 				if(document.getElementById("adulatpassportissue"+count).value==""){
		 					alert("Please enter Passport Issuing Place for Adult "+(count+1));
		 			 		document.getElementById("adulatpassportissue"+count).focus();
		 			 		return false;
		 				}
		 				if(document.getElementById("adulatpassport"+count).value==""){
		 					alert("Please enter Passport Number for Adult "+(count+1));
		 			 		document.getElementById("adulatpassport"+count).focus();
		 			 		return false;
		 				}
		 				if(document.getElementById("adulatpassportidate"+count).value==""){
		 					alert("Please enter Passport Issuing Date for Adult "+(count+1));
		 			 		document.getElementById("adulatpassportidate"+count).focus();
		 			 		return false;
		 				}
		 				if(document.getElementById("adulatpassportexpire"+count).value==""){
		 					alert("Please enter Passport Expiry Date for Adult "+(count+1));
		 			 		document.getElementById("adulatpassportexpire"+count).focus();
		 			 		return false;
		 				}
		 			 }
		 		}
	 		}
	 		for(var countc=0;countc<ccount;countc++)
	 		{
	 			 var cfname="childfname"+countc;
	 			 var clname="childlname"+countc;
	 			 var cdob="childdob"+countc;
	 			 var childtype = "childtype"+countc;
	 			if(document.getElementById(childtype).value=="")
				 {
				 	alert("Please enter Appropriate Title of Child "+(countc+1));
				 	document.getElementById(childtype).focus();
				 	return false;
				 }
	 			 if(document.getElementById(cfname).value=="")
	 			 {
	 			 	alert("Please enter First Name of Child "+(countc+1));
	 			 	document.getElementById(cfname).focus();
	 			 	return false;
	 			 }
	 			 if(document.getElementById(clname).value=="")
	 			 {
	 			 	alert("Please enter Last Name of Child "+(countc+1));
	 			 	document.getElementById(clname).focus();
	 			 	return false;
	 			 }
	 			 if (document.getElementById(clname).value.length < 2)
                {
                    alert("LastName Should be Atleast 2 Characters for Child "+(countc+1));
                    document.getElementById(clname).focus();
                    return false;
                }
	 			if(!(/^[a-zA-Z ]*$/.test(document.getElementById(cfname).value) && /^[a-zA-Z ]*$/.test(document.getElementById(clname).value)))
				 {
	 			 	alert("Please enter Alphabetic name for Child "+(countc+1));
	 			 	document.getElementById(cfname).focus();
	 			 	return false;
	 			 }
	 			 if(document.getElementById(cdob).value=="")
	 			 {
	 			 	alert("Please selelct birthdate of Child "+(countc+1));
	 			 	return false;
	 			 }
	 			 if(SR == "")
	 			 {
		 			if(clttype != "ClientDomVersion1.0" ){
		 				if(document.getElementById("childvisatype"+countc).value=="")
			 			{	
		 					alert("Please enter Visa Type for Child "+(countc+1));
			 			 	document.getElementById("childvisatype"+countc).focus();
			 			 	return false;
			 			}
		 				if(document.getElementById("childpassportissue"+countc).value=="")
			 			{	
		 					alert("Please enter Passport Issuing Place for Child "+(countc+1));
			 			 	document.getElementById("childpassportissue"+countc).focus();
			 			 	return false;
			 			}
		 				if(document.getElementById("childpassport"+countc).value=="")
			 			{	
		 					alert("Please enter Passport Number for Child "+(countc+1));
			 			 	document.getElementById("childpassport"+countc).focus();
			 			 	return false;
			 			}
		 				if(document.getElementById("childpassportidate"+countc).value=="")
			 			{	
		 					alert("Please enter Passport Issuing Date for Child "+(countc+1));
			 			 	document.getElementById("childpassportidate"+countc).focus();
			 			 	return false;
			 			}
		 				if(document.getElementById("childpassportexpire"+countc).value=="")
			 			{	
		 					alert("Please enter Passport Expiry Date for Child "+(countc+1));
			 			 	document.getElementById("childpassportexpire"+countc).focus();
			 			 	return false;
			 			}
		 				
		 			 }
	 			 }
	 			  
	 		}
	 		for(var counti=0;counti<icount;counti++)
	 		{
	 			 var ifname="infantfname"+counti;
	 			 var ilname="infantlname"+counti;
	 			 var idob="infantdob"+counti;
	 			var infanttype="infanttype"+counti;
	 			 if(document.getElementById(infanttype).value=="")
	 			 {
	 			 	alert("Please enter Appropriate Title of Infant "+(counti+1));
	 			 	document.getElementById(infanttype).focus();
	 			 	return false;
	 			 }
	 			 if(document.getElementById(ifname).value=="")
	 			 {
	 			 	alert("Please enter First Name of Infant "+(counti+1));
	 			 	document.getElementById(ifname).focus();
	 			 	return false;
	 			 }
	 			 if(document.getElementById(ilname).value=="")
	 			 {
	 			 	alert("Please enter Last Name Infant "+(counti+1));
	 			 	document.getElementById(ilname).focus();
	 			 	return false;
	 			 }
	 			if (document.getElementById(ilname).value.length < 2)
                {
                    alert("LastName Should be Atleast 2 Characters for Infant "+(counti+1));
                    document.getElementById(ilname).focus();
                    return false;
                }
	 			 if(!(/^[a-zA-Z ]*$/.test(document.getElementById(ifname).value) && /^[a-zA-Z ]*$/.test(document.getElementById(ilname).value)))
				 {
				 	alert("Please enter Alphabetic name for Adult "+(counti+1));
				 	document.getElementById(ifname).focus();
				 	return false;
				 }			 
	 			 if(document.getElementById(idob).value=="")
	 			 {
	 			 	alert("Please selelct birthdate of Infant "+(counti+1));
	 			 	return false;
	 			 }
	 			 if(SR == ""){
	 				 if(clttype != "ClientDomVersion1.0" ){
	 					 if(document.getElementById("infantvisatype"+counti).value=="")
	 					 {
	 						alert("Please enter Visa Type for Infant "+(counti+1));
		 			 		document.getElementById("infantvisatype"+counti).focus();
		 			 		return false;
	 					 }
	 					if(document.getElementById("infantpassportissue"+counti).value=="")
	 					 {
	 						alert("Please enter Passport Issuing Place for Infant "+(counti+1));
		 			 		document.getElementById("infantpassportissue"+counti).focus();
		 			 		return false;
	 					 }
	 					if(document.getElementById("infantpassport"+counti).value=="")
	 					 {
	 						alert("Please enter Passport Number for Infant "+(counti+1));
		 			 		document.getElementById("infantpassport"+counti).focus();
		 			 		return false;
	 					 }
	 					if(document.getElementById("infantpassportidate"+counti).value=="")
	 					 {
	 						alert("Please enter Passport Issuing Date for Infant "+(counti+1));
		 			 		document.getElementById("infantpassportidate"+counti).focus();
		 			 		return false;
	 					 }
	 					if(document.getElementById("infantpassportexpire"+counti).value=="")
	 					 {
	 						alert("Please enter Passport Expiry Date for Infant "+(counti+1));
		 			 		document.getElementById("infantpassportexpire"+counti).focus();
		 			 		return false;
	 					 }
		 			 }
	 			 }
	 		}
	 		//alert(user_mobile)
	 		if(user_mobile =="")
	 		{
	 			alert('Please enter a vaild Mobile Number!');
	 			document.getElementById("user_phno").focus();
	 			return false;
	 		}  
	 		if( isNaN(user_mobile) )
	 		{
	 			alert('Please enter a vaild Mobile Number!');
	             document.getElementById("user_phno").focus();
	             return false;
	 		}
	 		 else  if(user_mobile.length>12)
	 		{
	 		    alert("Mobile should not be more than 12 characters long");
	 		   document.getElementById("user_phno").focus();
	 		    return false;
	 		}
	/*
	 		if (document.getElementById("phoneno").value == "") 
	 		{
	 			alert("Please enter Contact Number");
	 			document.getElementById("phoneno").focus();
	 			return false;
	 		} 
	 		if( isNaN(document.getElementById("phoneno").value) )
	 		{
	 			alert('Please enter a vaild Contact Number!');
	 			document.getElementById("phoneno").focus();
	 			return false;
	 		}
	 	
	 		*/
	        /* if(document.getElementById("user_fname").value =="")
	 		{
	 			alert('Please enter First Name !');
	 			document.getElementById("user_fname").focus();
	 			return false;
	 		}
	 		if(document.getElementById("user_lname").value =="")
	 		{
	 			alert('Please enter Last Name!');
	 			document.getElementById("user_lname").focus();
	 			return false;
	 		}
	         
	         if(document.getElementById("user_phno").value =="")
	 		{
	 			alert('Please enter a vaild Phone Number!');
	 			document.getElementById("user_phno").focus();
	 			return false;
	 		}

	 		if(user_mobile =="")
	 		{
	 			alert('Please enter a vaild Mobile Number!');
	 			document.getElementById("user_mobile").focus();
	 			return false;
	 		}  
	 		if( isNaN(user_mobile) )
	 		{
	 			alert('Please enter a vaild Mobile Number!');
	             document.getElementById("user_mobile").focus();
	             return false;
	 		}
	 		
	 		if(corporatetype=="G")
	 		{ 
	 			if(user_mobile.substring(0,2)!="91")
	 			{
	 				alert('Mobile Number should begin with 91!');
	 				document.getElementById("user_mobile").focus();
	 	            return false;
	 			}
	 			
	 			if(user_mobile.length != 12 )
	 			{
	 				alert('Please enter a vaild Mobile Number!');
	 				document.getElementById("user_mobile").focus();
	 				return false;
	 			}   
	 		}
	 		
	 		        
	         if(document.getElementById("user_email").value =="")
	 		{
	 			alert('Please enter Email Id!');
	 			document.getElementById("user_email").focus();
	 			return false;
	 		}
	 		
	 		if (str.indexOf(at)==-1){
	 		   alert("Invalid Email Id");
	 		   document.getElementById("user_email").focus();
	 		   return false;
	 		}

	 		if (str.indexOf(at)==-1 || str.indexOf(at)==0 || str.indexOf(at)==lstr){
	 		   alert("Invalid Email Id");
	 		   document.getElementById("user_email").focus();
	 		   return false;
	 		}

	 		if (str.indexOf(dot)==-1 || str.indexOf(dot)==0 || str.indexOf(dot)==lstr){
	 		    alert("Invalid Email Id");
	 		    document.getElementById("user_email").focus();
	 		    return false;
	 		}

	 		 if (str.indexOf(at,(lat+1))!=-1){
	 		    alert("Invalid Email Id");
	 		    document.getElementById("user_email").focus();
	 		    return false;
	 		 }

	 		 if (str.substring(lat-1,lat)==dot || str.substring(lat+1,lat+2)==dot){
	 		    alert("Invalid Email Id");
	 		    document.getElementById("user_email").focus();
	 		    return false;
	 		 }

	 		 if (str.indexOf(dot,(lat+2))==-1){
	 		    alert("Invalid Email Id");
	 		    document.getElementById("user_email").focus();
	 		    return false;
	 		 }
	 		
	 		 if (str.indexOf(" ")!=-1){
	 		    alert("Invalid Email Id");
	 		    document.getElementById("user_email").focus();
	 		    return false;
	 		 }
	 		
	 		if(document.getElementById("user_email").value !=document.getElementById("user_cemail").value)
	 		{
	 			alert('Email Id and Confirm Email Id should be same ');
	 			document.getElementById("user_email").focus();
	 			return false;
	 		}
	 		
	 		
	         if(document.getElementById("user_address").value =="")
	 		{
	 			alert('Please enter Address!');
	 			document.getElementById("user_address").focus();
	 			return false;
	 		}
	 		if(document.getElementById("user_city").value =="")
	 		{
	 			alert('Please enter City!');
	 			document.getElementById("user_city").focus();
	 			return false;
	 		}
	 		if(document.getElementById("user_state").value =="")
	 		{
	 			alert('Please enter State!');
	 			document.getElementById("user_state").focus();
	 			return false;
	 		}
	 		if(document.getElementById("user_pcode").value =="")
	 		{
	 			alert('Please enter Pincode !');
	 			document.getElementById("user_pcode").focus();
	 			return false;
	 		}
	 		*/
	 		/*if(netbankoption==0){
	 		if(document.forms[0].netbankcombo.options[document.forms[0].netbankcombo.selectedIndex].value=="----")
	 		{
	 		alert("Please select the Credit Card Issuing Bank");
	 		return false;
	 		}
	 		}
	 		*/
	 		if(document.psngrForm.checkbox.checked==false)
	 		{
	 			alert("Check the Terms and Conditions..");
	 			return false;
	 		}
	 		 
	 		
	 		
	 	document.psngrForm.submit();
	 }
 function select_Rounfare(){
	 	var onward_selected = jq('input:radio[name="onward"]:checked').val(); 
	 	var return_selected = jq('input:radio[name="return"]:checked').val();
	 
	 	if(onward_selected == "" || onward_selected == undefined){
	 		
	 		var o =0;
	 		jq('[name=onward]:not(:checked)').each(function() {
				var data = jq(this).val();
				if(o ==0){
					jq(this).attr('checked', true);
					onward_selected = jq(this).val()
				}
				o++;
			 });
	 		var r =0;
	 		jq('[name=return]:not(:checked)').each(function() {
				var data = jq(this).val();
				if(r ==0){
					jq(this).attr('checked', true);
					return_selected = jq(this).val()
				}
				r++;
			 });
	 		
	 	}
	 	var flightbuffer=jq("#FlightDtlsBuffer").val();
	 	var retflightbuffer=jq("#RetFlightDtlsBuffer").val();
		var flightbufferarray =flightbuffer.split("!");
		var retflightbufferarray =retflightbuffer.split("!");
		var departdate = jq("#departdate1").val();
		var returndate = jq("#returndate1").val();
		var src = jq("#src").val();
		var dest = jq("#dest").val();
		var totalfare =0;
		var strVar="";
		var OnwardstrVar="";
		var ReturnstrVar="";
		var farebuffer = "";
		var retfarebuffer = "";
		var bookid ="";
		 strVar += "<table width=\"100%\" border=\"0\" cellspacing=\"0\" cellpadding=\"0\" class=\"margin_b\">";
		 strVar += "                      <tr class=\"bg_blue line_30 col_white\">";
		 strVar += "                        <td align=\"left\" colspan=\"2\" class=\"padding_l\"><strong class=\"fnt_14\">"+src+" - "+dest+" - "+src+"<\/strong><\/td>";
		 strVar += "                        <td colspan=\"2\"><\/td>";
		 strVar += "                        <td><span class=\"\"><\/span><\/td>";
		 strVar += "                      <\/tr>";
		 strVar += "                      <tr align=\"center\" class=\"line_20\">";
		for(var p=0;p<flightbufferarray.length-1;p++)
		{	
			
			var flightdetails =flightbufferarray[p].split("~");	
			
			
			var airlinebuffer = flightdetails[2]+"";
			
			var FareRules = flightdetails[4]+"";
			var discounted_totalfare = flightdetails[7]+"";
			
			var airlinedetails = airlinebuffer.split("#");	
			var faredetails = farebuffer.split(",");	
			
			var DepartflightBufffer = airlinedetails[0]+"";
			var onewayflightarry=DepartflightBufffer.split("^");
			var airlinedetails = airlinebuffer.split("#");	
			
			var divid=flightdetails[1];
			var flightid=flightdetails[0];
			divid=decodeURL(divid);
			
			if(divid == onward_selected){
				
					farebuffer = flightdetails[5]+"";
					var onwardflight=onewayflightarry[0].split("|");
					var onwardFl_last = onewayflightarry[onewayflightarry.length-1].split("|");
					var fare = flightdetails[3]*1.00;
					totalfare += fare;
					bookid = flightid;
					strVar += "                        <td width=\"5%\" align=\"right\" class=\"border_b\">";
					strVar += "                        	<img src=\".\/airlineimg\/"+onwardflight[1]+".gif\" width=\"27\" height=\"23\" \/><br \/>";
					strVar += "                        <\/td>";
					strVar += "                        <td width=\"30%\" class=\"border_b padding\" >";
					strVar += "                            <strong>"+onwardflight[3]+" - "+onwardflight[2]+"<\/strong><br \/>";
					strVar += "                            "+onwardflight[5].split(" ")[2]+" "+departdate+" | "+onwardflight[5].split(" ")[2]+" - "+onwardFl_last[7].split(" ")[2]+"<br \/>";
					strVar += "                            <strong><span class=\"webrupee\">Rs. <\/span>"+priceformat(fare)+"<\/strong>";
					strVar += "	                        "+src+" - "+dest+"";
					strVar += "                        <\/td>";
				
			}
			 
		}
		for(var p=0;p<retflightbufferarray.length-1;p++)
		{	
			
			var flightdetails =retflightbufferarray[p].split("~");	
			
			
			var airlinebuffer = flightdetails[2]+"";
			
			var FareRules = flightdetails[4]+"";
			var discounted_totalfare = flightdetails[7]+"";
			var airlinedetails = airlinebuffer.split("#");	
			var faredetails = farebuffer.split(",");	
			
			var DepartflightBufffer = airlinedetails[0]+"";
			var onewayflightarry=DepartflightBufffer.split("^");
			var airlinedetails = airlinebuffer.split("#");	
		
			
			var divid=flightdetails[1];
			var flightid=flightdetails[0];
			
			divid=decodeURL(divid);
			if(divid == return_selected){
				retfarebuffer = flightdetails[5]+"";
				bookid = bookid+","+flightid;
				//var onwardflight=onewayflightarry[q].split("|");
				var onwardflight=onewayflightarry[0].split("|");
				var onwardFl_last = onewayflightarry[onewayflightarry.length-1].split("|");
				var fare = flightdetails[3]*1.00;
				totalfare += fare;
				strVar += "                        <td width=\"5%\" align=\"right\" class=\"border_b\">";
				strVar += "                        	<img src=\".\/airlineimg\/"+onwardflight[1]+".gif\" width=\"27\" height=\"23\" \/><br \/>";
				strVar += "                        <\/td>";
				strVar += "                        <td width=\"30%\" class=\"border_b padding\" >";
				strVar += "                            <strong>"+onwardflight[3]+" - "+onwardflight[2]+"<\/strong><br \/>";
				strVar += "                            "+onwardflight[5].split(" ")[2]+" "+returndate+" | "+onwardflight[5].split(" ")[2]+" - "+onwardFl_last[7].split(" ")[2]+"<br \/>";
				strVar += "                            <strong><span class=\"webrupee\">Rs. <\/span>"+priceformat(parseFloat(fare).toFixed(2))+"<\/strong>";
				strVar += "	                        "+dest+" - "+src+"";
				strVar += "                        <\/td>";
			}
			 
		}
	
	 
	
	 strVar += "                        <td width=\"30%\" class=\"border_l border_b padding\">";
	 strVar += "                        	<strong class=\"fnt_20 line_30\"><span class=\"webrupee\">Rs. <\/span>"+priceformat(parseFloat(totalfare).toFixed(2))+"<\/strong><br \/>";
	 strVar += "							<span class=\"fnt_11\">All charges included  <em class=\"ico_info\">i<\/em>"+print_fare_select(farebuffer,retfarebuffer)+"<\/span><br \/>";
	 strVar += "                            <span class=\"button\" onclick=\"bookflight('"+bookid+"')\">Book Now<\/span><br/><br/>";
	 strVar += "                        <\/td>";
	 strVar += "                      <\/tr>";""
	 strVar += "                    <\/table>";
	 jq("#flight_round_sel").html(strVar);
	 jq('em.ico_info').tinyTips('gray', "");
 }

 function validateSourceDestination(city)
	{
	
		if(city.indexOf(",") >0)
		{
			var city_element = city.split(",");
			if(city_element[1].indexOf("(") > 0 && city_element[1].indexOf(")") > 0 )
				return true;
			else
				return false;
		}
		else
			return false;
		
		return true;
	}
	
	function validateFlight(){
			//alert("function validateFlight");
			//var From = $('#from').val();
		var tr_type = jq("#tr_type").val();
		 var fromid = "from";
		 var toid = "to";
		 var departid = "departdate";
		 var returnid = "returndate";
		 var adultid = "adt";
		 var childid = "chd";
		 var infantid = "inf";
		 var modeid = "mode";
		if(tr_type == 1){
			fromid = "intl_"+fromid;
			toid = "intl_"+toid;
			departid = "intl_"+departid;
			returnid = "intl_"+returnid;
			adultid = "intl_"+adultid;
			childid = "intl_"+childid;
			infantid = "intl_"+infantid;
			modeid = "I"+modeid;
		}
		else if(tr_type == 2 ){
			fromid = "g"+fromid;
			toid = "g"+toid;
			departid = "g"+departid;
			returnid = "g"+returnid;
			adultid = "g"+adultid;
			childid = "g"+childid;
			infantid = "g"+infantid;
			modeid = "g"+modeid;
		}
		var From = jq("#"+fromid).val();
		var To = jq("#"+toid).val();
		var DepartDate = jq("#"+departid).val();
		var ReturnDate = jq("#"+returnid).val();
		var mode = jq("#"+modeid).val();	
			
			
			if(From === "" || From.length<3 || From === "place or airport")
			{
				alert("Please select departure city.");
				jq("#"+fromid).focus();
				return false;
			}
			if(tr_type == 1 && !validateSourceDestination(From))
			{
				alert("Please select departure city.");
				jq("#"+fromid).focus();
				return false;
			}
			if(To === "" || To.length<3 || To === "place or airport")
			{
				alert("Please select arrival city.");
				jq("#"+toid).focus();
				return false;
			}
			if(tr_type == 1 && !validateSourceDestination(To))
			{
				alert("Please select arrival city.");
				jq("#"+toid).focus();
				return false;
			}
			if(To == From){
				alert("Departure city  and arrival city can not be same.");
				jq("#"+toid).focus();
				return false;
			}
			
			
			//alert(" DepartDate:"+DepartDate+" ReturnDate:"+ReturnDate);
			
			var months =new Array("Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec");   
			var DepartDateArr = DepartDate.split("-");
			var ddIn = DepartDateArr[0];
			var yyIn = DepartDateArr[2];
			var mmIn = "";
			for(i=0; i<months.length; i++){
				if(DepartDateArr[1] == months[i]){
					mmIn = i;
					break;
				}
			}
			
			var DateIn = new Date(yyIn,mmIn,ddIn,"00","00","00");//tmpDate = new Date(yy,mm,dd,h,m,s);
			if(DepartDate === "" || DepartDate === "dd-MMM-yyyy")
			{
				alert("Please enter the depart date.");
				jq("#"+departid).focus();
				return false;
			}
			if(mode == "R") {
				if(ReturnDate == "" || ReturnDate == "dd-MMM-yyyy"){
					alert("Please enter the return date.");
					jq("#"+returnid).focus();
					return false;
				}
				else{
					var ReturnDateArr = ReturnDate.split("-");
					var ddOut = ReturnDateArr[0];
					var yyOut = ReturnDateArr[2];
					var mmOut = "";
					for(i=0; i<months.length; i++){
						if(ReturnDateArr[1] == months[i]){
							mmOut = i;
							break;
						}
					}
					
					var DateOut = new Date(yyOut,mmOut,ddOut,"00","00","00");
				
					var diffr = DateOut.getTime()-DateIn.getTime();
					if(diffr<0)
					{
						alert("Please note that return date should be later than depart date.");
						return false;
					}
				}
			}
			
			
			
			var noOfAdult = jq("#"+adultid).val();
			var noOfChild = jq("#"+childid).val();
			var noOfInfant = jq("#"+infantid).val();
			if(tr_type == 0 && tr_type == 1){
				if((Number(noOfAdult) + Number(noOfChild) + Number(noOfInfant)) >9){
					alert("Total no of passengers can not be more than 9");
					jq("#"+adultid).focus();
					return false;
				}
				
				if(parseInt(noOfInfant) >  parseInt(noOfAdult)){
					alert("Total no of Infant can not be more than Adult");
					jq("#"+adultid).focus();
					return false;
				}
			}
			else if(tr_type == 2){
				var gnoOfAdult = jq("#"+adultid).val();
				var gnoOfChild = jq("#"+childid).val();
				var gnoOfInfant = jq("#"+infantid).val();
				var gair="";
				if(parseInt(gnoOfInfant) >  parseInt(gnoOfAdult)){
					alert("Total no of Infant can not be more than Adult");
					jq("#"+adultid).focus();
					return false;
				}
				jq('[name=prefair]:checked').each(function() {
					gair += jq(this).val()+",";
				});
				jq("#gairline").val(gair);
				
				if(jq("#remarks").val() == ""){
					alert("Please enter remarks !!");
					jq("#remarks").focus();
					return false;
				}
			}
			return true;
	}
	function priceformat(nStr){
		
		
        /*nStr += '';
	    x = nStr.split('.');
	    x1 = x[0];
	    x2 = x.length > 1 ? '.' + x[1] : '';
	    var rgx = /(\d+)(\d{3})/;
	    while (rgx.test(x1)) {
	        x1 = x1.replace(rgx, '$1' + ',' + '$2');
	    }
	    var val = x1 + x2;
	    return val;        */
        nStr += '';
        x = nStr.split('.');
        x1 = x[0];
        x2 = x.length > 1 ? '.' + x[1] : '';
        var rgx = /(\d+)(\d{3})/;
        var z = 0;
        var len = String(x1).length;
        var num = parseInt((len/2)-1);
   
         while (rgx.test(x1))
         {
           if(z > 0)
           {
             x1 = x1.replace(rgx, '$1' + ',' + '$2');
           }
           else
           {
             x1 = x1.replace(rgx, '$1' + ',' + '$2');
             rgx = /(\d+)(\d{2})/;
           }
           z++;
           num--;
           if(num == 0)
           {
             break;
           }
         }
        return x1 + x2;
    }
	
	function remcommas(val){
		  return val.replace(/,/g,"");
	}
	
	
	function forgotPassword()
	{
		var username= document.getElementById("txt_login_username").value;
		
		if(document.getElementById("txt_login_username")=="")
		{
			alert("Please Enter an Email-ID");
			document.getElementById("txt_login_username").focus();
			return false;
		}
		var returnFlag = "false";
		var w_url = document.getElementById("urlName").value;
		var xmlhttp;
		var url = w_url+"/forgotPassword.do?username="+username;
		//alert(url);
		if (window.XMLHttpRequest){// code for IE7+, Firefox, Chrome, Opera, Safari
			xmlhttp = new XMLHttpRequest();
		} else {// code for IE6, IE5
			xmlhttp = new ActiveXObject("Microsoft.XMLHTTP");
		}
		xmlhttp.open("POST", url, true);
		xmlhttp.setRequestHeader("Content-type", "application/x-www-form-urlencoded");
		xmlhttp.send(null);
		xmlhttp.onreadystatechange = function ()
		{
			if (xmlhttp.readyState == 4 && xmlhttp.status == 200)
			{
				var respXX = xmlhttp.responseText;
				if(respXX == "success")
				{
					alert("The new password has sent to "+ username + ".");
				}
				else
				{
					alert("Invalid Cradentials ");
					document.getElementById("txt_login_username").focus();
				}
			}
		};
	}
	
	function validateB2CUser(){
		
		var username= document.getElementById("txt_login_username").value;
		var password =document.getElementById("txt_login_password").value;
		
		if(document.getElementById("txt_login_username")=="")
		{
			alert("Please Enter an Email-ID");
			document.getElementById("txt_login_username").focus();
			return false;
		}
		if(document.getElementById("txt_login_password")=="")
		{
			alert("Please Enter the Password");
			document.getElementById("txt_login_password").focus();
			return false;
		}
		var returnFlag = "false";
		var w_url = document.getElementById("urlName").value;
		var xmlhttp;
		var url = w_url+"/ValidateB2CLogin.do?txt_login_username="+username+"&txt_login_password="+password;
		if (window.XMLHttpRequest){// code for IE7+, Firefox, Chrome, Opera, Safari
			xmlhttp = new XMLHttpRequest();
		} else {// code for IE6, IE5
			xmlhttp = new ActiveXObject("Microsoft.XMLHTTP");
		}
		xmlhttp.open("POST", url, true);
		xmlhttp.setRequestHeader("Content-type", "application/x-www-form-urlencoded");
		xmlhttp.send(null);
		xmlhttp.onreadystatechange = function ()
		{
			if (xmlhttp.readyState == 4 && xmlhttp.status == 200)
			{
				var respXX = xmlhttp.responseText;
				if(respXX == "success")
				{
					document.getElementById("loginstatus").value = "success";
					document.loginpage.action="SignInAction.do";
					document.loginpage.submit();
				}
				else
				{
					alert("Invalid Cradentials ");
					document.getElementById("txt_login_username").focus();
				}
			}
		};
	}
	
	
	
	
	function validateB2CUserRegister(){
		
		var username= document.getElementById("txt_login_username").value;
		var password =document.getElementById("txt_login_password").value;
		
		
		
		if(document.getElementById("txt_login_username")=="")
		{
			alert("Please Enter an Email-ID");
			document.getElementById("txt_login_username").focus();
			return false;
		}
		else if(document.getElementById("txt_login_password")=="")
		{
			alert("Please Enter the Password");
			document.getElementById("txt_login_password").focus();
			return false;
		}
		else if(document.getElementById("txt_firstname")=="")
		{
			alert("Please Enter the First Name");
			document.getElementById("txt_firstname").focus();
			return false;
		}
		else if(document.getElementById("txt_lastname")=="")
		{
			alert("Please Enter the Last Name");
			document.getElementById("txt_lastname").focus();
			return false;
		}
		else if(document.getElementById("txt_contactNumber")=="")
		{
			alert("Please Enter the Contact Number");
			document.getElementById("txt_contactNumber").focus();
			return false;
		}
		
		
		
		var returnFlag = "false";
		var w_url = document.getElementById("urlName").value;
		var xmlhttp;
		var url = w_url+"/ValidateB2CLogin.do?txt_login_username="+username+"&txt_login_password="+password;
		if (window.XMLHttpRequest){// code for IE7+, Firefox, Chrome, Opera, Safari
			xmlhttp = new XMLHttpRequest();
		} else {// code for IE6, IE5
			xmlhttp = new ActiveXObject("Microsoft.XMLHTTP");
		}
		xmlhttp.open("POST", url, true);
		xmlhttp.setRequestHeader("Content-type", "application/x-www-form-urlencoded");
		xmlhttp.send(null);
		xmlhttp.onreadystatechange = function ()
		{
			if (xmlhttp.readyState == 4 && xmlhttp.status == 200)
			{
				var respXX = xmlhttp.responseText;
				if(respXX == "Failure")
				{
					document.getElementById("loginstatus").value = "success";
					document.loginpage.action="SignUpAction.do";
					document.loginpage.submit();
				}
				else
				{
					alert("User Already Exist!!!");
					document.getElementById("txt_login_username").focus();
				}
			}
		};
	}
	