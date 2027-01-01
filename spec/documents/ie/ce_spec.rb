require 'spec_helper'
require_relative 'shared_examples'

describe BRDocuments::IE::CE do

  before :all do

    @format_examples = {
      "060000015" => "06.000001-5"
    }

    @valid_numbers = %w(
      060000015
      06.000.001-5
      06000001-5
    )

    @invalid_numbers = %w(
      0600000151
      1060000015
      060000051
    )

    @valid_verify_digits = {
      [5] => %w(060000015 06000001 06.000.001)
    }

    @valid_existent_numbers = [
      '06.105848-3', # COMPANHIA ENERGETICA DO CEARA COELCE
      '06.102615-8', # MDIAS BRANCO S A INDUSTRIA E COMERCIO DE ALIMENTOS
      '06.845128-8', # EMPREENDIMENTOS PAGUE MENOS S/A
      '06.204166-5', # J MACEDO S/A
      '06.916113-5', # GRENDENE S A
      '06.105002-4', # VICUNHA TEXTIL S A
      '06.282598-4', # NORSA REFRIGERANTES LTDA
      '06.864509-0', # TRES CORACOES ALIMENTOS S/A
      '06.699030-0', # EIT EMPRESA INDUSTRIAL TECNICA S A EM RECUPERACAO JUDICIAL
      '06.276959-6', # ESMALTEC S A
      '06.666801-8', # CGTF CENTRAL GERADORA TERMELETRICA FORTALEZA S A
      '06.859236-1', # COMPANHIA DE AGUA E ESGOTO DO CEARA CAGECE
    ]
  end

  include_examples "IE basic specs"

  it 'must accept the other initial numbers used by the state' do
    %w(07.006651-5 07.123456-0).each do |number|
      expect(described_class.valid?(number)).to be_truthy
      expect(described_class.pretty(described_class.strip(number))).to eq(number)
    end
  end

  it 'must refuse unknown initial numbers and wrong verify digits' do
    %w(05.123456-4 08.123456-2 07.006651-6).each do |number|
      expect(described_class.valid?(number)).to be_falsey
    end
  end
end