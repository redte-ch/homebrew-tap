class Tspure < Formula
  desc "TypeScript minus minus: a pure subset of TypeScript for typed data and functions"
  homepage "https://github.com/redte-ch/tspure#readme"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/redte-ch/tspure/releases/download/v0.4.0/tspure-aarch64-apple-darwin.tar.xz"
      sha256 "1025dce7cca38cad747b51a70507592e4e78daaab67c2456ea49bf0273eebe07"
    end
    if Hardware::CPU.intel?
      url "https://github.com/redte-ch/tspure/releases/download/v0.4.0/tspure-x86_64-apple-darwin.tar.xz"
      sha256 "80135de70c914f93220cc1b44532ee6255f75fbb9974b2a309629f91f7a43a16"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/redte-ch/tspure/releases/download/v0.4.0/tspure-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2f7d2201177c532dcbc69b09fc1efb75580ee6480b54555ecb2d13753b3633c9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/redte-ch/tspure/releases/download/v0.4.0/tspure-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "55dd8680e0ea560a4f5d7a0e0b6f3cbaa70e5ec9438a6ebc898e2130e9e97433"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "tspure"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "tspure"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "tspure"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "tspure"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
