# frozen_string_literal: true

require 'bigdecimal'

# Calculates CIF valuation, customs duties, and import VAT taxes.
module CustomsDutyCalc
  class InvalidDeclarationError < StandardError; end

  def self.cif_value(fob:, freight:, insurance:)
    values = [fob, freight, insurance].map { |item| BigDecimal(item.to_s) }
    raise InvalidDeclarationError, 'CIF components cannot be negative' if values.any?(&:negative?)

    values.sum.round(2)
  end

  def self.landed_taxes(cif:, duty_rate:, vat_rate:)
    cif_dec = BigDecimal(cif.to_s)
    raise InvalidDeclarationError, 'CIF must be positive' if cif_dec <= 0

    compute_tax_breakdown(cif: cif_dec, duty_rate: BigDecimal(duty_rate.to_s), vat_rate: BigDecimal(vat_rate.to_s))
  end

  def self.compute_tax_breakdown(cif:, duty_rate:, vat_rate:)
    duty = (cif * duty_rate).round(2)
    vat = ((cif + duty) * vat_rate).round(2)
    { cif: cif, duty_amount: duty, vat_amount: vat, total_taxes: (duty + vat).round(2) }
  end
  private_class_method :compute_tax_breakdown
end
