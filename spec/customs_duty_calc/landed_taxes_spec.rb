# frozen_string_literal: true

require 'spec_helper'

RSpec.describe CustomsDutyCalc, '.landed_taxes' do
  it 'computes duty and cascading VAT on CIF plus duty' do
    taxes = described_class.landed_taxes(cif: '1200.00', duty_rate: '0.10', vat_rate: '0.16')

    expect(taxes).to eq(
      cif: BigDecimal('1200.00'), duty_amount: BigDecimal('120.00'),
      vat_amount: BigDecimal('211.20'), total_taxes: BigDecimal('331.20')
    )
  end

  it 'raises InvalidDeclarationError when CIF is zero' do
    expect { described_class.landed_taxes(cif: '0', duty_rate: '0.10', vat_rate: '0.16') }
      .to raise_error(CustomsDutyCalc::InvalidDeclarationError)
  end
end
