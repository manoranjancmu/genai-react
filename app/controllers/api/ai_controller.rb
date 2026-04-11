class Api::AiController < ApplicationController
  def create
    prompt = params[:prompt].to_s[0..500]
    type   = params[:type]

    return render json: { error: "Prompt required" } if prompt.blank?

    #client = OpenAI::Client.new(
    #  access_token: ENV["OPENAI_API_KEY"]
    #)
    
    client = OpenAI::Client.new(api_key: ENV["OPENAI_API_KEY"])

    if type == "form"
      input = "Generate a student name and email"
    elsif type == "summary"
      input = "Summarize this in 2 lines: #{prompt}"
    else
      input = prompt
    end

    response = client.responses.create(
      model: "gpt-4.1-mini",
      input: input
    )

    #text = response.dig("output", 0, "content", 0, "text")
    result = response.output[0].content[0].text

    render json: { result: result }
  end
end

