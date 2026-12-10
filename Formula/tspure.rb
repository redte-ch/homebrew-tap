class Tspure < Formula
  desc "TypeScript minus minus: a pure subset of TypeScript for typed data and functions"
  homepage "https://github.com/redte-ch/tspure#readme"
  version "0.2.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/redte-ch/tspure/releases/download/v0.2.1/tspure-aarch64-apple-darwin.tar.xz"
      sha256 "80ae14ddbb2d5b0908d69e80ec4a459104eb8f2b674e7eb58d2754a361c197d9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/redte-ch/tspure/releases/download/v0.2.1/tspure-x86_64-apple-darwin.tar.xz"
      sha256 "ba727c8e96d96b278a62a1a3f572a942e421bf0047d72052e210a9bec019d1e6"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/redte-ch/tspure/releases/download/v0.2.1/tspure-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "549056dc6c432edec8d1cde5c0e3e9cec2d7e0ebfb9500ddec650a41e641aa5f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/redte-ch/tspure/releases/download/v0.2.1/tspure-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ce3d8970b791140defaa7e52ce5b0eac892a98308cc102a2a779bb00bdbcf897"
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
