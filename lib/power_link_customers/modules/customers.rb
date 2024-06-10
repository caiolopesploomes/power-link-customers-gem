module PowerLinkCustomers
  class Customers < Base

    def self.check_document(document)
      document = document.gsub(/[^0-9]/, '')
      response = get(PowerLinkCustomers.configuration.main_url + CUSTOMERS_PATH + document)
      parse_response(response)
    end

    def self.document_details(document)
      document = document.gsub(/[^0-9]/, '')
      response = get(PowerLinkCustomers.configuration.main_url + CUSTOMERS_PATH + document + DETAILS_PATH)
      response.parsed_response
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
      if response.code == 401
        {url: "customers auth error", status: "error"}
      elsif response.code == 400
        {url: response.parsed_response[:message], status: "register"}
      elsif response.code >= 400
        {url: "customers configuration error", status: "error"}
      else
        status = "active"
        puts response.parsed_response
        if response.parsed_response["blocked"]
          status = "blocked"
        elsif response.parsed_response["pending"]
          status = "pending"
        end
        {url: response.parsed_response["url"], status: status}
      end
    end

  end
end
