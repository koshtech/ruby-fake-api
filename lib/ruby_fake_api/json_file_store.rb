# frozen_string_literal: true

require "json"
require "fileutils"

module RubyFakeApi
  class JsonFileStore
    attr_reader :path

    def initialize(path:)
      @path = path
      FileUtils.mkdir_p(File.dirname(path))
      File.write(path, "{}") unless File.exist?(path)
    end

    def read
      JSON.parse(File.read(path))
    rescue JSON::ParserError
      raise RubyFakeApi::InvalidFormat, "Invalid JSON file at #{path}"
    end

    def write(data)
      File.write(path, JSON.pretty_generate(data))
    end
  end
end
