(function() {
  $(document).ready(function() {
    $("tr[data-link]").click(function() {
      window.location = $(this).data("link")
    })

    $("#select-instrument").change(function() {
      if ($(this).val() === "Outro") {
        $(this).hide();
        $("#field-instrument").show();
        $('#percussionist_instrument').val("");
      } else {
        $("#field-instrument").hide();
        $('#percussionist_instrument').val($(this).val());
      }
    });
  });
}).call(this);
