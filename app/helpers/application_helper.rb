module ApplicationHelper
	def boolean_box(boolFlag=false, value, message)
		if boolFlag
			"<button class=\"btn btn-xs btn-success\" data-toggle=\"tooltip\" data-placement=\"top\" title=\"#{message}\">#{value}</button>".html_safe
		else
			"<button class=\"btn btn-xs btn-danger\" data-toggle=\"tooltip\" data-placement=\"top\" title=\"#{message}\">#{value}</button>".html_safe
		end
	end

  def pretty_text(text)
    text.length > 22 ? text[0..20] + "..." : text
  end

  def custom_bootstrap_flash
    flash_messages = []
    flash.each do |type, message|
      type = 'success' if type == 'notice'
      type = 'error'   if type == 'alert'
      text = "<script>toastr.#{type}('#{message}');</script>"
      flash_messages << text.html_safe if message
    end
    flash_messages.join("\n").html_safe
  end
end
