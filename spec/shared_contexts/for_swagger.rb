RSpec.shared_examples "run test with swagger examples" do
  it "returns a valid response" do |example|
    submit_request(example.metadata)
    
    json_response = response.code != "204" ? JSON.parse(response.body, symbolize_names: true) : ""

    example.metadata[:response][:content] = {
      "application/json" => {
        example: json_response
      }
    }
  end
end
