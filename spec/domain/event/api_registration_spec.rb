# frozen_string_literal: true

#  Copyright (c) 2026, Berner Fachhochschule. This file is part of
#  hitobito_digisus_lab and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_digisus_lab.

require "spec_helper"

describe Event::ApiRegistration do
  let(:event) { Fabricate(:event, groups: [groups(:ch)]) }
  let(:person) { people(:basic_member) }

  before do
    event.update_columns(external_applications: true, application_opening_at: nil,
      application_closing_at: nil, maximum_participants: nil)
  end

  it "offers department and position as contact attributes of events" do
    expect(Event.possible_contact_attrs).to include(:department, :position)
    expect(EventRegistrationResource.attributes).to include(:department, :position)
  end

  it "overwrites organisation name and position of an existing person" do
    person.update!(company_name: "Alte Firma", position: "Mitglied", department: "Einkauf")
    registration = described_class.new(event:, email: person.email, first_name: "Anders",
      last_name: person.last_name, company_name: "Neue Firma", position: "Leiterin",
      department: "Verkauf")

    expect(registration.save).to be true
    expect(person.reload).to have_attributes(first_name: "Basic", company_name: "Neue Firma",
      position: "Leiterin", department: "Einkauf")
  end

  it "stores department and position of a new person" do
    registration = described_class.new(event:, email: "neu@example.com", first_name: "Nora",
      last_name: "Neu", department: "Verkauf", position: "Leiterin")

    expect(registration.save).to be true
    expect(Person.find_by(email: "neu@example.com"))
      .to have_attributes(department: "Verkauf", position: "Leiterin")
  end
end
