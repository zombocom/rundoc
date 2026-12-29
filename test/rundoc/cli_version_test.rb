require "test_helper"
require "open3"

class CliVersionTest < Minitest::Test
  def test_version_flag_prints_version
    out, err, status = Open3.capture3({"BUNDLE_GEMFILE" => File.expand_path("../../Gemfile", __dir__)}, "bundle", "exec", "ruby", File.expand_path("../../bin/rundoc", __dir__), "--version")

    assert status.success?, "expected --version to succeed, got: #{err}"
    assert_equal "rundoc #{Rundoc::VERSION}", out.strip
  end
end
