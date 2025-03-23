# Fichero del modelo de la tabla
class Payment < ApplicationRecord
    # Se le debe indicar al modelo el campo con texto enriquecido
    has_rich_text :content
end
