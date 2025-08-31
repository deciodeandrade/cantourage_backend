RSpec.describe Canuk::Operations::Prescription::Issue do
  subject(:operation) { described_class.new }

  let(:prescriptions) { Canuk::Repositories[:prescriptions] }
  let(:orders) { Canuk::Repositories[:orders] }

  before do
    prescriptions.clear
    orders.clear
  end

  it "creates rx for given patient" do
    operation.(patient_id: 1, items: [{ medication_id: 1, quantity: 1 }])

    expect(prescriptions.count).to eq(1)
  end

  it "creates orders for rx" do
    operation.(patient_id: 1, items: [{ medication_id: 1, quantity: 1 }])

    expect(orders.count).to eq(1)
  end
end
