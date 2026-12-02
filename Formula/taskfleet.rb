class Taskfleet < Formula
  desc "Taskfleet CLI for orchestrating AI-agent workflows on a developer's machine."
  homepage "https://github.com/Open-Habitat/taskfleet"
  version "0.23.4"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/Open-Habitat/taskfleet/releases/download/v0.23.4/taskfleet-aarch64-apple-darwin.tar.xz"
    sha256 "7e9ca4ed04d85c3bcafc28d0ee3a5eef5548df4cb6458869fa41197152b11b1b"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Open-Habitat/taskfleet/releases/download/v0.23.4/taskfleet-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "eb7dcea6ef8c873a7d6c00edd2ea0ffbdd5606a55506d090220856b286201240"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Open-Habitat/taskfleet/releases/download/v0.23.4/taskfleet-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "635590dba5ae07f1800b61d40e3bcd5d807fe969e8e031a6f1a0a5ca1aaf627f"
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
