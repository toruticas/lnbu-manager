// This is a manifest file that'll be compiled into application.js, which will include all the files
// listed below.
//
// Any JavaScript/Coffee file within this directory, lib/assets/javascripts, vendor/assets/javascripts,
// or any plugin's vendor/assets/javascripts directory can be referenced here using a relative path.
//
// It's not advisable to add code directly here, but if you do, it'll appear at the bottom of the
// compiled file.
//
// Read Sprockets README (https://github.com/rails/sprockets#sprockets-directives) for details
// about supported directives.
//
//= require sweetalert
//= require jquery
//= require jquery_ujs
//= require twitter/bootstrap
//= require bootstrap-wysihtml5
//= require highcharts/highcharts
//= require highcharts/highcharts-more
//= require highcharts/highstock
//= require_tree .
//= require_self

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
