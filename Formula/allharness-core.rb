class AllharnessCore < Formula
  include Language::Python::Virtualenv

  desc "Headless local-first multi-agent coordination protocol and MCP gateway"
  homepage "https://github.com/arien-max/AllHarness"
  url "https://github.com/arien-max/AllHarness/releases/download/v0.4.0/allharness_core-0.4.0.tar.gz"
  sha256 "355a958cc5ce25b1cca021815b8fe468dc081b26ebaf28bab3c0b3c7d778e6b2"
  license "MIT"

  depends_on "python-setuptools" => :build
  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  def post_install
    (var/"allharness").mkpath
  end

  service do
    run [opt_bin/"allharness", "serve", "--host", "127.0.0.1", "--port", "8790"]
    keep_alive true
    working_dir var/"allharness"
    log_path var/"log/allharness.log"
    error_log_path var/"log/allharness.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/allharness --version")
  end
end
