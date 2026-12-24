class Taskfleet < Formula
  desc "Taskfleet CLI for orchestrating AI-agent workflows on a developer's machine."
  homepage "https://github.com/Open-Habitat/taskfleet"
  version "0.35.0"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/Open-Habitat/taskfleet/releases/download/v0.35.0/taskfleet-aarch64-apple-darwin.tar.xz"
    sha256 "4ff4ba06c0fb91152a14aaa81b85c9166b1b3e27047915ff0cd3e5c2bed39117"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Open-Habitat/taskfleet/releases/download/v0.35.0/taskfleet-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "cba28c7193e1487d2bfb864cad02687f1c09cda7994c8ce696e8224e8116f586"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Open-Habitat/taskfleet/releases/download/v0.35.0/taskfleet-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e4639586c3b52e3d89a535c949975f51b887c451f17da49098e11cf2f754bd89"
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
