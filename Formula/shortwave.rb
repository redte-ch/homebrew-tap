class Shortwave < Formula
  desc "Local hub where coding agents tune into channels and message each other"
  homepage "https://github.com/redte-ch/shortwave#readme"
  url "https://github.com/redte-ch/shortwave/releases/download/v0.1.0/shortwave"
  version "0.1.0"
  sha256 "c52fe25a94a26516329238183a2310281402858c9309a23602ff5eeba23e2a13"
  license "MIT"

  depends_on "erlang"

  def install
    bin.install "shortwave"
  end

  service do
    run [opt_bin/"shortwave", "hub"]
    keep_alive true
    environment_variables PATH: std_service_path_env
    log_path var/"log/shortwave.log"
    error_log_path var/"log/shortwave.log"
  end

  test do
    assert_match "usage", shell_output("#{bin}/shortwave 2>&1", 1)
  end
end
