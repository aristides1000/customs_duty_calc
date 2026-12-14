# frozen_string_literal: true

require 'spec_helper'

RSpec.describe CustomsDutyCalc, '.cif_value' do
  include_context 'with standard import declaration'

  it 'sums FOB, freight, and insurance accurately' do
    expect(described_class.cif_value(**declaration)).to eq(BigDecimal('1200.00'))
  end

  it 'raises InvalidDeclarationError when any value is negative' do
    expect { described_class.cif_value(fob: '-10', freight: '20', insurance: '5') }
      .to raise_error(CustomsDutyCalc::InvalidDeclarationError)
  end
end
