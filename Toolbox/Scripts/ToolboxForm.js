$(document).ready(function () {

    // LIVE DATE

    const today = new Date();

    const day = String(today.getDate()).padStart(2, '0');
    const month = String(today.getMonth() + 1).padStart(2, '0');
    const year = today.getFullYear();

    const formattedDate = day + "/" + month + "/" + year;

    $("#txtDate").val(formattedDate);


    // FIELD 3 EXPAND INPUT

    $(".expandable-radio input[type='radio']").on("change", function () {

        $(".expand-input").removeClass("active");

        $(this)
            .closest(".expandable-radio")
            .find(".expand-input")
            .addClass("active");

    });

});