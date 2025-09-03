require 'rails_helper'

RSpec.describe User, type: :model do
  it "returns the name and email of a user" do
    user = User.create(username: "Val", email: "val@gmail.com")

    expect(user.username).to eq "Val"
    expect(user.email).to eq "val@gmail.com"
  end
end
