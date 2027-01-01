module BRDocuments
  class CNPJ < ::DigitChecksum::BaseDocument
    set_verify_digits_weights first:  %w(5 4 3 2 9 8 7 6 5 4 3 2),
                              second: %w(6 5 4 3 2 9 8 7 6 5 4 3 2)

    # MOD 11
    set_division_modulo 11

    # remove anything that is not a digit or a letter from document number
    set_clear_number_regexp %r{[^0-9A-Za-z]}

    # match format such as: 99.999.999/9999-99 | 99-999-999/9999-99 | 99999999/999999 | 99999999999999
    # The first 12 characters can also be letters. The two verify digits are always numbers.
    set_format_regexp %r{([0-9A-Z]{2})[-.]?([0-9A-Z]{3})[-.]?([0-9A-Z]{3})[\/]?([0-9A-Z]{4})[-.]?(\d{2})}

    set_pretty_format_mask %(%s.%s.%s/%s-%s)

    # numbers sampled to generate new document numbers
    set_generator_numbers (0..9).to_a

    def valid?
      # This avoid numbers like: "00.000.000/0000-00" being calculate as valid
      return false if normalize.uniq.size == 1

      # The verify digits can't be letters
      return false unless normalize.last(verify_digits_count).all? { |digit| digit.is_a?(Integer) }

      super
    end

    private

    def stripped(number)
      super.upcase
    end

    # digits are returned as Integer, letters as String
    def normalized(number, length = nil)
      characters = stripped(number).chars.map { |char| char =~ /\d/ ? char.to_i : char }

      length.nil? ? characters : characters[0, length]
    end

    # Each character is worth its ASCII code minus 48: "0" is 0, "9" is 9, "A" is 17, "Z" is 42
    def reduce_digits_weights(number, weights)
      normalized(number).each_with_index.map { |char, index|
        (char.to_s.ord - 48) * weights[index].to_i
      }.reduce(:+).to_f
    end
  end
end
