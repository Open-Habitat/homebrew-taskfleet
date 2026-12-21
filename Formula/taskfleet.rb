class Taskfleet < Formula
  desc "Taskfleet CLI for orchestrating AI-agent workflows on a developer's machine."
  homepage "https://github.com/Open-Habitat/taskfleet"
  version "0.32.0"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/Open-Habitat/taskfleet/releases/download/v0.32.0/taskfleet-aarch64-apple-darwin.tar.xz"
    sha256 "47309748174f0244314336018a76261fc819eadacebb4e6f9b65703a4ea6b953"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Open-Habitat/taskfleet/releases/download/v0.32.0/taskfleet-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "cd7caf0ec10affd4187b877e50ede6d95659cd99dfe8296432b77e3c4b19e86c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Open-Habitat/taskfleet/releases/download/v0.32.0/taskfleet-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "61981421fc3cd96db6e48409b783bc82ca1b56526952b7d918c4f573d3508454"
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
