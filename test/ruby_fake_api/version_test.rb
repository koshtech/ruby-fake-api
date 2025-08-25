# frozen_string_literal: true

require "test_helper"

class VersionTest < Minitest::Test
  def test_version_is_defined
    refute_nil RubyFakeApi::VERSION
  end
end
