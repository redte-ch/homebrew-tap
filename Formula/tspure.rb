class Tspure < Formula
  desc "TypeScript minus minus: a pure subset of TypeScript for typed data and functions"
  homepage "https://github.com/redte-ch/tspure#readme"
  version "0.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/redte-ch/tspure/releases/download/v0.5.0/tspure-aarch64-apple-darwin.tar.xz"
      sha256 "009cbb8f20a9cc0b7451f591d9f6c74955b8109391bd3016736fd95e1f53e043"
    end
    if Hardware::CPU.intel?
      url "https://github.com/redte-ch/tspure/releases/download/v0.5.0/tspure-x86_64-apple-darwin.tar.xz"
      sha256 "48e4537df4973dbb58a9edc422c80c10a96dc719b8fbd1cdaf1f2a16591d493c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/redte-ch/tspure/releases/download/v0.5.0/tspure-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "739808fcb60291836a180306e57d99781ea43d99967b4542b9594d131e4b992d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/redte-ch/tspure/releases/download/v0.5.0/tspure-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b1db547c9bb259ff4c2b23d371fa1268e346fb8f27ba4792857758c349e6d869"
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
