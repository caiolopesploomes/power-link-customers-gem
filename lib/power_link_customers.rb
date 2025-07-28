# frozen_string_literal: true

require 'power_link_customers/configuration/configuration'
require 'power_link_customers/constants/constants'
require 'power_link_customers/modules/base'
require 'power_link_customers/modules/customers'
require 'power_link_customers/modules/companies'
require 'power_link_customers/helpers/token_helper'
require 'power_link_customers/modules/auth'
require 'power_link_customers/modules/orders'

require_relative "power_link_customers/version"

module PowerLinkCustomers
  def self.configuration
    @configuration ||= Configuration.new
  end

  def self.configure
    config = configuration
    yield(config)
  end
end
