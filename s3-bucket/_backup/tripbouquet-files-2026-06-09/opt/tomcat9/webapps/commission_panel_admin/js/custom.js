// JavaScript Document
// Outside Jquery Scripts  //
function hidedispBox()
{
	if(document.getElementById("disbox") != null)
	{				
		document.getElementById("disbox").style.visibility = "hidden";
		document.getElementById("disbutton").style.display = "none";
	}
}

var serverDate = $('#curDT').val();
var serverDateNextDay = $('#nextDT').val();

$('#preferred-airlines').multiselect();

$("#search-from-date").datepicker({
	minDate: "-25y",
	maxDate: "+1y",
	numberOfMonths: 2,
	yearRange: "-25Y:+1Y",
	changeMonth: true,
	changeYear: true,
	 autoclose: true,
	format: "yyyy-mm-dd",
    onSelect: function(selectedDate){
    	var selectedDate = $(this).datepicker('getDate');
        $("#search-to-date").datepicker("option", "minDate", selectedDate);
    }
});

$("#search-to-date").datepicker({
	minDate: "-25y",
	maxDate: "+1y",
	numberOfMonths: 2,
	yearRange: "-25Y:+1Y",
	changeMonth: true,
	changeYear: true,
	autoclose: true,
    dateFormat: "yyyy-mm-dd",
    onSelect: function(selectedDate){
        $("#search-from-date").datepicker("option", "maxDate", selectedDate);
    }
});

$("#from-date").datepicker({
	startDate: serverDate,
	endDate: '+12m',
	dateFormat: 'yyyy-mm-dd',
	todayHighlight: true,
	autoclose: true
});

$("#to-date").datepicker({
	startDate: serverDate,
	endDate: '+12m',
	dateFormat: 'yyyy-mm-dd',
	todayHighlight: true,
	autoclose: true,
	onSelect: function(selectedDate)
	{
		var minDate = $(this).datepicker('getDate');
		if (minDate) 
		{
			minDate.setDate(minDate.getDate());
		}
		$("#from-date").datepicker("option", "minDate", minDate || 1);
	}
});




$(".dob-child").datepicker({
	minDate: "-12y",
	maxDate: "-2y",
	numberOfMonths: 2,
	yearRange: "-12Y:-2Y",
	changeMonth: true,
	changeYear: true,
    dateFormat: "dd-M-yy",
    onSelect: function(selectedDate){
        $("#search-from-date").datepicker("option", "maxDate", selectedDate);
    }
});



$(".dob-infant").datepicker({
	minDate: "-2y",
	maxDate: "+0y",
	numberOfMonths: 2,
	yearRange: "-2Y:+0Y",
	changeMonth: true,
	changeYear: true,
    dateFormat: "dd-M-yy",
    onSelect: function(selectedDate){
        $("#search-from-date").datepicker("option", "maxDate", selectedDate);
    }
});

//Outside Jquery Scripts  //

//Inside Jquery Scripts  //
$(document).ready(function(){
   $("#toggle-balance").click(function(){
      $(".balance-box").slideToggle();
   });
   //$("#alerts").click();
   //alerts wornings popup in header
//   var owl = $('#notice-board');
//   owl.owlCarousel({
//		animateOut:'fadeOut',
//		animateIn:'fadeIn',
//	   	loop:true,
//	   	dots:false,
//	   	autoHeight:true,
//	   	autoplay:true,
//	   	autoplayTimeout:5000,
//	   	thumbs: false,
//	    thumbImage: false,
//	   	autoplayHoverPause:true,
//		margin:30,
//		nav:true,
//		items:1
//   });
//   var owl = $('#alert-board');
//   owl.owlCarousel({
//		animateOut:'fadeOut',
//		animateIn:'fadeIn',
//	   	loop:true,
//	   	dots:false,
//	   	autoHeight:true,
//	   	autoplay:true,
//	   	autoplayTimeout:5000,
//	   	thumbs: false,
//	    thumbImage: false,
//	   	autoplayHoverPause:true,
//		margin:30,
//		nav:true,
//		items:1
//   });
   //$("#alerts").click();//To Call Popup of alerts on load
	$(".collaps").click(function(){
		if($(".nav-pills li").hasClass("active")){
			$(".tab-pane").removeClass("active in");
			$(".nav-pills li").removeClass("active");
		}
	});
	
	$(".collaps-btn-bottom").click(function(){
		$("#paxpage-flight-details>.tab-pane").removeClass("active in");
		$(".nav-tabs li").removeClass("active");
	});
	$(".collaps-filter").click(function(){
		$("#modify-filter>.tab-pane").removeClass("active in");
	});
	
	var sectorCount = 0;
	
	$('input:radio[name="one_way"]').change(function(){
	   var idcheck = $(this).attr("id");
	   //alert(idcheck);
	   sectorCount = 0
	   if(idcheck=="multi-city-radio"){
		   $("#multi-city-disable").hide();
		   $(".multi-city-enable").show();
	   }
	   else{
		   $("#multi-city-disable").show();
		   $(".multi-city-enable").hide();
		   if(idcheck=="one_way"){
			   $("#multi-city-disable").hide();
			   $(".multi-city-clone .white-hover").hide();
			   $(".add-new-sector").show();
			   $(".remove-sector").hide();
			   sectorCount = 0;
		   }
		   else
		   {
			   $("#multi-city-disable").show();
			   $(".multi-city-clone .white-hover").hide();
			   $(".add-new-sector").show();
			   $(".remove-sector").hide();
			   sectorCount = 0;
		   }
	   }
	 });
   
   $(".add-new-sector").click(function(){
	   sectorCount = sectorCount+1;
	   if(sectorCount>=3){
		   //alert("Maximun 5 Sectors can be added");
		   $(".add-new-sector").hide();
		   $("#multycity-sector-"+sectorCount).show();
		   $(".remove-sector").show();
		   sectorCount = 3;
	   }
	   else{
		   $("#multycity-sector-"+sectorCount).show();
		   $(".remove-sector").show();
	   }
   });
   $(".remove-sector").click(function(){
	   $("#multycity-sector-"+sectorCount).hide();
	   if(sectorCount==1){
		   $(".remove-sector").hide();
	   }
	   sectorCount = sectorCount-1;
	   $(".add-new-sector").show();
   });
   
   /* date pickers */
   
   /*$(".flight-search").delegate("a.new-sector", "click", function(){
	   var sectorCount = $(".new-sector").length;
	   //alert(sectorCount);
	   var currentDate;
	   if(sectorCount<5){
		   if(sectorCount==1){
			   currentDate = $("#depart_date").val();
		   }
		   else{
			   currentDate = $("#depart-date-multy-"+sectorCount).val();
			   alert($("#depart-date-multy-"+sectorCount).val());
		   }
		   $('.multi-city-clone').append(
				"<div><hr class='small hr-bg-2' /><div class='row'>"+
					"<div class='col-md-3 col-sm-6'>"+
						"<div class='form-group'>"+
			                "<label>From</label>"+
			                "<div class='input-group' id=''>"+
			                    "<input type='text' class='form-control' id='multicity-from_"+sectorCount+"' />"+
			                    "<span class='input-group-addon'>"+
			                        "<i class='fas fa-plane-departure'></i>"+
			                    "</span>"+
			                "</div>"+
			            "</div>"+
					"</div>"+
					"<div class='col-md-3 col-sm-6'>"+
						"<div class='form-group'>"+
			                "<label>To</label>"+
			                "<div class='input-group' id=''>"+
			                    "<input type='text' class='form-control' id='multicity-to_"+sectorCount+"' />"+
			                    "<span class='input-group-addon'>"+
			                        "<i class='fas fa-plane-arrival'></i>"+
			                    "</span>"+
			                "</div>"+
			            "</div>"+
					"</div>"+
					"<div class='col-md-3 col-sm-6'>"+
						"<div class='form-group'>"+
							"<label>Diparture Date</label>"+
			                "<div class='input-group' id=''>"+
			                    "<input type='text' class='form-control' placeholder='dd-mm-yy' onFocus='this.blur()' name='depart_date_intl' id='depart-date-multy-"+sectorCount+"' value='"+currentDate+"' />"+
			                    "<span class='input-group-addon'>"+
			                        "<i class='far fa-calendar-alt'></i>"+
			                    "</span>"+
			                "</div>"+
			            "</div>"+
					"</div>"+
					"<div class='col-md-3 col-sm-6'>"+
						"<br class='hidden-sm hidden-xs' /><a href='#' class='remove-sector btn btn-danger btn-xs plus-minus'>-</a> &nbsp; <a href='#' class='new-sector btn btn-primary btn-xs plus-minus'>+</a>"+
					"</div>"+
				"</div></div>"
		  );
		new actb('multicity-from_'+sectorCount,"");
		new actb('multicity-to_'+sectorCount,"");
		//new actb('textreturn0',"","");
		//new actb('textdepart1',"","");
		//new actb('textreturn1',"","");
		//new actb('textdepart2',"","");
		//new actb('textreturn2',"","");
		//new actb('textdepart3',"","");
		//new actb('textreturn3',"","");
		//new actb('textdepart4',"","");
		//new actb('textreturn4',"","");
		//new actb('textdepart5',"","");
		//new actb('textreturn5',"","");
	  }
	   else{
		   alert("Maximum 5 sectors can be added.");
		   $("button.new-sector").hide();
	   }
   });
   
   $(".flight-search").delegate("button.remove-sector", "click", function(){
	   $(this).parent().parent().parent().remove();
	   $(".flight-search").find($("button.new-sector")).show();
   });*/
   
   /* Flight-home */
   //$('#flight-from-date').datetimepicker();
   /* Flight-home */
   
   function appendRooms(appendToDiv,count){
	   appendToDiv.append("<div id='room-"+count+"'>"+
	   "<hr class='hotel hr-bg-2' />"+
	   "<div class='row'>"+
	       "<div class='col-xs-3'>"+
	           "<select class='form-control input-sm' size='1' name='strAdultsRoom"+count+"'><option value='1'> 1 </option><option value='2'> 2 </option><option value='3'> 3 </option><option value='4'> 4 </option></select>"+
	       "</div>"+
	       "<div class='col-xs-3'>"+
	           "<select class='form-control input-sm child-in-room' size='1' name='strChildrenRoom"+count+"'><option value='0'> 0 </option><option value='1'> 1 </option><option value='2'> 2 </option></select>"+
	       "</div>"+
	       "<div class='col-xs-3'>"+
	           "<select class='form-control input-sm child-age-1' size='1' disabled='disabled' name='strAgeChild1Room"+count+"'><option value='-1'> -- </option><option value='0'> <1 </option><option value='1'> 1 </option><option value='2'> 2 </option><option value='3'> 3 </option><option value='4'> 4 </option><option value='5'> 5 </option><option value='6'> 6 </option><option value='7'> 7 </option><option value='8'> 8 </option><option value='9'> 9 </option><option value='10'> 10 </option><option value='11'> 11 </option><option value='12'> 12 </option></select>"+
	       "</div>"+
	       "<div class='col-xs-3'>"+
	           "<select class='form-control input-sm child-age-2' size='1' disabled='disabled' name='strAgeChild2Room"+count+"'><option value='-1'> -- </option><option value='0'> <1 </option><option value='1'> 1 </option><option value='2'> 2 </option><option value='3'> 3 </option><option value='4'> 4 </option><option value='5'> 5 </option><option value='6'> 6 </option><option value='7'> 7 </option><option value='8'> 8 </option><option value='9'> 9 </option><option value='10'> 10 </option><option value='11'> 11 </option><option value='12'> 12 </option></select>"+
	       "</div>"+
	   "</div>"+
	   "</div>");
   }
   
   $("#select-rooms").on("change", function(e){
	    var optionSelected = $("option:selected", this);
	    var valueSelected = this.value;
	    var setDiv = $(".add-rooms")
	    alert(valueSelected);
	    $(".add-rooms").children().remove();
	    for(i=2;i<=valueSelected;i++){
	    	alert(i + "," + valueSelected);
	    	appendRooms(setDiv,i);
	    	
	    }
   });

   $(".room-wrapper").delegate(".child-in-room", "change", function(e){
	   var valSelected = $("option:selected", this);
	   var selectedVal = this.value;
	   //alert(selectedVal);
	   if(selectedVal==0){
		   $(this).parent().next().children().prop("disabled", true).val(-1);
		   $(this).parent().next().next().children().prop("disabled", true).val(-1);
	   }
	   else if(selectedVal==1){
		   $(this).parent().next().children().prop("disabled", false);
		   $(this).parent().next().next().children().prop("disabled", true).val(-1);
	   }
	   else if(selectedVal==2){
		   $(this).parent().next().children().prop("disabled", false);
		   $(this).parent().next().next().children().prop("disabled", false);
	   }
   });
   /* date pickers */
});