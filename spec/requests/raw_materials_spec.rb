require 'rails_helper'

RSpec.describe "RawMaterials", type: :request do
  describe "GET /index" do
    it "returns http success" do
      get "/raw_materials/index"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /new" do
    it "returns http success" do
      get "/raw_materials/new"
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /create" do
    it "returns http success" do
      get "/raw_materials/create"
      expect(response).to have_http_status(:success)
    end
  end

end
