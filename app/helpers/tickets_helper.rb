module TicketsHelper
  def status_badge(status)
    badge_class = case status.to_sym
                  when :new_ticket
                    "bg-primary"
                  when :in_progress
                    "bg-warning text-dark"
                  when :done
                    "bg-success"
                  else
                    "bg-secondary"
                  end
    
    content_tag(:span, status.humanize, class: "badge #{badge_class}")
  end
end
