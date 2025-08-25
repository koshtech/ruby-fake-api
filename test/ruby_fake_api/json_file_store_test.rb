# frozen_string_literal: true

require "test_helper"
require "tempfile"

class JsonFileStoreTest < Minitest::Test
  def setup
    @file = Tempfile.new("store.json")
    @store = RubyFakeApi::JsonFileStore.new(path: @file.path)
  end

  def teardown
    @file.unlink
  end

  def test_write_and_read
    data = { "foo" => "bar" }
    @store.write(data)
    assert_equal data, @store.read
  end

  def test_invalid_json_raises
    File.write(@file.path, "INVALID")
    assert_raises(RubyFakeApi::InvalidFormat) { @store.read }
  end
end
