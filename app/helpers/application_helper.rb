module ApplicationHelper
  # Normaliza números locales de Paraguay al formato internacional wa.me
  def formatear_whatsapp_py(numero)
    return "" if numero.blank?

    limpio = numero.to_s.gsub(/\D/, '')
    limpio = limpio.sub(/^09/, '9')
    limpio = "595#{limpio}" unless limpio.start_with?('595')

    limpio
  end
end