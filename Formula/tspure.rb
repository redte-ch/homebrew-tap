class Tspure < Formula
  desc "TypeScript minus minus: a pure subset of TypeScript for typed data and functions"
  homepage "https://github.com/redte-ch/tspure#readme"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/redte-ch/tspure/releases/download/v0.1.0/tspure-aarch64-apple-darwin.tar.xz"
      sha256 "5a0b1f72d29e5b472b30e8c460c9a1a709dfb58413e24d2b786be67d9b3693ee"
    end
    if Hardware::CPU.intel?
      url "https://github.com/redte-ch/tspure/releases/download/v0.1.0/tspure-x86_64-apple-darwin.tar.xz"
      sha256 "731ed3d20ffa1b9eb2dacb5ab1f8ddcd72f3b04ee3147d97b3ff1b2efcd9f47b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/redte-ch/tspure/releases/download/v0.1.0/tspure-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ec6dee650f6b3991cf9a329dfca7aa43ece8890553415fc9b989e4973e5bae0a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/redte-ch/tspure/releases/download/v0.1.0/tspure-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "7f143c595d21422a506b1b84c5ba46ac3c8ad16b40ee9fc41809ba018232bbf8"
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
