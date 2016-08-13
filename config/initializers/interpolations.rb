Paperclip.interpolates :slug do |attachment, style|
  attachment.instance.slug
end

Paperclip.interpolates :participation_slug do |attachment, style|
  attachment.instance.participation_slug
end
