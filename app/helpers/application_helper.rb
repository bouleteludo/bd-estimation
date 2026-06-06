module ApplicationHelper
  def cover_url(bd)
    return "" if bd.nil?
    bd.cover_url.presence || ""
  end
  
  def cover_color(bd)
    return "#7c3aed" if bd.nil?
    colors = {
      "Tintin" => "#1e40af", "Asterix" => "#dc2626", "Lucky Luke" => "#d97706",
      "Blake et Mortimer" => "#7c3aed", "Gaston Lagaffe" => "#059669",
      "Spirou et Fantasio" => "#2563eb", "Blueberry" => "#0891b2",
      "Thorgal" => "#4f46e5", "XIII" => "#db2777", "Largo Winch" => "#ea580c",
      "Lanfeust de Troy" => "#9333ea", "Johan et Pirlouit" => "#65a30d",
      "Bob et Bobette" => "#c026d3", "Les Schtroumpfs" => "#0d9488",
      "Michel Vaillant" => "#b45309", "Alix" => "#be123c",
      "Valerian" => "#0891b2", "Les Tuniques Bleues" => "#2563eb",
      "Achille Talon" => "#d97706", "Boule et Bill" => "#e11d48"
    }
    colors[bd.series] || "#7c3aed"
  end
end
