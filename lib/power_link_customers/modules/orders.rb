module PowerLinkCustomers
  class Orders < Base

    def self.create(document, value, expiration)
      body = {
        "document": document,
        "value": value,
        "expiration": expiration
      }
      response = post(PowerLinkCustomers.configuration.main_url + ORDERS_PATH, body)
      if response.code == 200
        {success: true, id: response.parsed_response["id"]}
      else
        {success: false, id: response.parsed_response["message"]}
      end
    end

    def self.cancel(order)
      response = put(PowerLinkCustomers.configuration.main_url + ORDERS_PATH + order + ORDERS_CANCEL_PATH)
      {success: response.code == 200}
    end

    def self.confirm(document, value)
      response = put(PowerLinkCustomers.configuration.main_url + ORDERS_PATH + order + ORDERS_CONFIRM_PATH)
      body = {
        "document": document,
        "value": value,
      }
      response = post(PowerLinkCustomers.configuration.main_url + ORDERS_PATH + ORDERS_CONFIRM_PATH, body)
      {success: response.code == 200}
    end


  end
end
