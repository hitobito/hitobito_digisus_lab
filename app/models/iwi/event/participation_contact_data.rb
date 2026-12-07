# frozen_string_literal: true

#  Copyright (c) 2026, Berner Fachhochschule. This file is part of
#  hitobito_digisus_lab and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_digisus_lab.

module Iwi::Event::ParticipationContactData
  extend ActiveSupport::Concern

  included do
    Event.possible_contact_attrs << :department << :position
    delegate(*Event.possible_contact_attrs, to: :person)
  end
end
