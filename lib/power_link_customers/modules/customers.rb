module PowerLinkCustomers
  class Customers < Base

    def self.check_document(document)
      document = document.gsub(/[^0-9]/, '')
      response = get(PowerLinkCustomers.configuration.main_url + CUSTOMERS_PATH + document)
      parse_response(response)
    end


    def self.register(document, name, phone, email)
      body = {
        name: name,
        phone: phone,
        email: email,
        document: document
      }
      response = post(PowerLinkCustomers.configuration.main_url + CUSTOMERS_PATH, body)
      parse_response(response)
    end

    def self.parse_response(response)
      if response.code == 400
        {url: response.parsed_response[:message], status: "register"}
      else
        status = "active"
        puts response.parsed_response
        if response.parsed_response["blocked"]
          status = "blocked"
        elsif response.parsed_response["pending"]
          status = "pending"
        end
        {url: nil, status: status}
      end
    end

  end
end
