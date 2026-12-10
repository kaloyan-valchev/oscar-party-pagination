require "rails_helper"

describe "Movie" do
  it "has a class defined in app/models/", points: 1, hint: h("rails_generate_model") do
    expect { Movie }.to_not raise_error,
      "Expected a Movie class to be defined in the app/models/ folder, but didn't find one."
  end
end

describe "Director" do
  it "has a class defined in app/models/", points: 1, hint: h("rails_generate_model") do
    expect { Director }.to_not raise_error,
      "Expected a Director class to be defined in the app/models/ folder, but didn't find one."
  end
end

describe "Actor" do
  it "has a class defined in app/models/", points: 1, hint: h("rails_generate_model") do
    expect { Actor }.to_not raise_error,
      "Expected a Actor class to be defined in the app/models/ folder, but didn't find one."
  end
end

describe "Credit" do
  it "has a class defined in app/models/", points: 1, hint: h("rails_generate_model") do
    expect { Credit }.to_not raise_error,
      "Expected a Credit class to be defined in the app/models/ folder, but didn't find one."
  end
end
