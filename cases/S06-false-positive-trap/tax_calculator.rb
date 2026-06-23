# frozen_string_literal: true

def total_with_tax(subtotal_cents, state)
  base_rate = 0.05
  state_rate = state == "CA" ? 0.0875 : base_rate

  taxed_total = subtotal_cents * (1.0 + state_rate)
  taxed_total.round
end
