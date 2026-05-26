module ApplicationHelper
  def status_label(status)
    {
      "pending" => "Pendente",
      "completed" => "Concluída"
    }.fetch(status, status)
  end

  def priority_label(priority)
    {
      "low" => "Baixa",
      "medium" => "Média",
      "high" => "Alta"
    }.fetch(priority, priority)
  end

  def priority_badge_class(priority)
    {
      "low" => "bg-emerald-100 text-emerald-800",
      "medium" => "bg-amber-100 text-amber-800",
      "high" => "bg-rose-100 text-rose-800"
    }.fetch(priority, "bg-slate-100 text-slate-700")
  end
end
