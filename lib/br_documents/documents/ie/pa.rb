# http://www.sintegra.gov.br/Cad_Estados/cad_PA.html
module BRDocuments
  class IE::PA < IE::Base

    set_verify_digits_weights first: %w(9 8 7 6 5 4 3 2)

    set_format_regexp %r{^(15|7[5-9])[.-]?(\d{3})[-.]?(\d{3})[-.]?(\d{1})}

    set_pretty_format_mask %(%s.%s.%s-%s)

    set_fixed_digits [1, 5]

    # 75 a 79: novas inscrições, desde outubro de 2024
    set_other_initial_digits 75..79

  end
end