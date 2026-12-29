require "test_helper"

class SanitizeTest < Minitest::Test
  def setup
    Rundoc.remove_instance_variable(:@sensitive) if Rundoc.instance_variable_defined?(:@sensitive)
  end

  def test_filter_sensitive_keeps_newline_before_closing_fence
    email = "dev@example.com\n"
    Rundoc.configure do |config|
      config.filter_sensitive(email => "developer@example.com")
    end

    doc = "```term\n$ heroku logs --tail\n2026-04-29 app[api]: Release v1 created by user dev@example.com\n```\n"
    result = Rundoc.sanitize!(doc.dup)

    assert_equal "```term\n$ heroku logs --tail\n2026-04-29 app[api]: Release v1 created by user developer@example.com\n```\n", result
  end

  def test_filter_sensitive_without_trailing_newline_still_replaces
    Rundoc.configure do |config|
      config.filter_sensitive("dev@example.com" => "developer@example.com")
    end

    doc = "user dev@example.com\n"
    assert_equal "user developer@example.com\n", Rundoc.sanitize!(doc.dup)
  end
end
