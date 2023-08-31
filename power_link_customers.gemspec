# frozen_string_literal: true

require_relative "lib/power_link_customers/version"

Gem::Specification.new do |spec|
  spec.name = "power_link_customers"
  spec.version = PowerLinkCustomers::VERSION
  spec.authors = ["Caio Lopes"]
  spec.email = ["caio.lopes@dimensa.com.br"]

  spec.summary = "Adiq API Gem - #{spec.version}"
  spec.description = "Adiq API Gem"
  spec.homepage = 'http://www.dimensa.com.br'
  spec.license = "MIT"

  spec.files = Dir['lib/**/*']
  spec.bindir = "exe"
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  spec.add_development_dependency 'bundler', '~> 2.0'
  spec.add_development_dependency 'minitest', '~> 5.0'
  spec.add_development_dependency 'rake', '~> 10.0'
  spec.add_runtime_dependency 'httparty'

end
