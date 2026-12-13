class Taskfleet < Formula
  desc "Taskfleet CLI for orchestrating AI-agent workflows on a developer's machine."
  homepage "https://github.com/Open-Habitat/taskfleet"
  version "0.28.0"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/Open-Habitat/taskfleet/releases/download/v0.28.0/taskfleet-aarch64-apple-darwin.tar.xz"
    sha256 "2c674c214dc856d5ec3dbf2cf58cafb276b69975be594e3b6ea5bea4bda9127a"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Open-Habitat/taskfleet/releases/download/v0.28.0/taskfleet-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "64a084695feb1945c978bc19d13787b5ddd30b2bc79ee99da00df7c1a45321a2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Open-Habitat/taskfleet/releases/download/v0.28.0/taskfleet-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c0d5eeb09139d2b38a9cfb4d15a3eb18b7c521495e8bc72075f7e1e873fedf6d"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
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
      bin.install "taskfleet"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "taskfleet"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "taskfleet"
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
