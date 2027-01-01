# http://www.sintegra.gov.br/Cad_Estados/cad_CE.html
module BRDocuments
  class IE::CE < IE::Base

    set_verify_digits_weights first: %w(9 8 7 6 5 4 3 2)

    set_format_regexp %r{^(0[67])[.-]?(\d{6})[-.]?(\d{1})}

    set_pretty_format_mask %(%s.%s-%s)

    set_fixed_digits [0, 6]

    # 07: novas inscrições (IN SEFAZ 60/2021)
    set_other_initial_digits ['07']

  end
end