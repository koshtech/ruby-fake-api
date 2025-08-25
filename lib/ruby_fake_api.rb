# frozen_string_literal: true

require "ruby_fake_api/version"
require "ruby_fake_api/errors"
require "ruby_fake_api/json_file_store"

module RubyFakeApi
  class << self
    def hello
      "Hello from RubyFakeApi v#{RubyFakeApi::VERSION}"
    end
  end
end
