$(document).ready(function(){
	//New added 2019
	
	var serverDate = $('#curDT').val();
	var serverDateNextDay = $('#nextDT').val();
	
	
	$(".passport_issue_date").datepicker(
	{
		minDate: "-100y",
		maxDate: "-0y",
		numberOfMonths: 2,
		yearRange: "-20Y:-0Y",
		changeMonth: true,
		changeYear: true,
		dateFormat: "dd-M-yy",
		onSelect: function(selectedDate) 
		{
			var minDate = $(this).datepicker('getDate');
		},
	    onClose: function()
	    {
	      	$("#passport_exipre_date").focus();
	    }
		
	});
	
});