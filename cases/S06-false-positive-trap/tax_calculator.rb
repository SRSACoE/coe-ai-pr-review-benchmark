# frozen_string_literal: true

def total_with_tax(subtotal_cents, state)
  rate = state == "CA" ? 0.0875 : 0.05
  (subtotal_cents * (1.0 + rate)).round
end
