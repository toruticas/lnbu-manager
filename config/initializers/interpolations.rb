Paperclip.interpolates :name do |attachment, style|
  attachment.instance.name
end

Paperclip.interpolates :participation_name do |attachment, style|
  attachment.instance.participant_name
end

Paperclip.interpolates :ra do |attachment, style|
  attachment.instance.ra
end