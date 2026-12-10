class Tspure < Formula
  desc "TypeScript minus minus: a pure subset of TypeScript for typed data and functions"
  homepage "https://github.com/redte-ch/tspure#readme"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/redte-ch/tspure/releases/download/v0.2.0/tspure-aarch64-apple-darwin.tar.xz"
      sha256 "5c541e690f908907e11529ec3e42a3cb3feb8b04c78c3012cfebdffe97c7b8fa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/redte-ch/tspure/releases/download/v0.2.0/tspure-x86_64-apple-darwin.tar.xz"
      sha256 "56aa545bed8f590ac6621bd9786f917bb992182f5bd5caae6a0f8619c1c93f52"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/redte-ch/tspure/releases/download/v0.2.0/tspure-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8f7f17cefc902e2f9f75eec2499ed41fa3aa58d33071f954886b4db8a9502c15"
    end
    if Hardware::CPU.intel?
      url "https://github.com/redte-ch/tspure/releases/download/v0.2.0/tspure-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c6b42815fa20b4efbc3c552796644dc22d6f10b44d8ba6a2c8ae0175523bc9ae"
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
