module PowerLinkCustomers
  class Configuration
    attr_writer :main_url, :client_id, :client_secret

    def initialize
      @main_url = nil
      @client_secret = nil
      @client_id = nil
    end

    def client_secret
      @client_secret
    end

    def client_id
      @client_id
    end

    def main_url
      @main_url
    end

  end
end
