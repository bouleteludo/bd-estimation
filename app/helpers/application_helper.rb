module ApplicationHelper
  def cover_url(bd)
    bd&.cover_url || ""
  end
end
