class Taskfleet < Formula
  desc "Taskfleet CLI for orchestrating AI-agent workflows on a developer's machine."
  homepage "https://github.com/Open-Habitat/taskfleet"
  version "0.23.1"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/Open-Habitat/taskfleet/releases/download/v0.23.1/taskfleet-aarch64-apple-darwin.tar.xz"
    sha256 "3657564efc84d8619760f52f031033aecd38a14538b570ba70548609e80a9cb5"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Open-Habitat/taskfleet/releases/download/v0.23.1/taskfleet-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "07cd9ca9243f6e7bbda1b093049a234edf2a94c321e58f38993f32de51d01cff"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Open-Habitat/taskfleet/releases/download/v0.23.1/taskfleet-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5a7ec9b84d3a10710bb17015f953a8b1325b57f999038f23a50ce572f7775092"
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
