module PowerLinkCustomers
  class Auth < Base

    def initialize
      generate_token
    end

    private
    def generate_token

      auth = {:username => PowerLinkCustomers.configuration.client_id, :password => PowerLinkCustomers.configuration.client_secret}
      response = HTTParty.post(PowerLinkCustomers.configuration.main_url + AUTH_PATH,
                           :basic_auth => auth)

      puts response.parsed_response
      token = response.parsed_response["access_token"]

      TokenHelper.save_token(token)
      token
    end
  end
end
