# frozen_string_literal: true

module RubyFakeApi
  class Error < StandardError; end
  class NotFound < Error; end
  class InvalidFormat < Error; end
end
