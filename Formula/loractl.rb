class Loractl < Formula
  desc "loractl — a terminal-native LoRA trainer CLI (CLI-first; a GUI can be layered on the same core later)."
  homepage "https://github.com/laurigates/loractl"
  version "1.1.0"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/laurigates/loractl/releases/download/v1.1.0/loractl-cli-aarch64-apple-darwin.tar.xz"
    sha256 "a1d63141a2a0ebe5c3d0f9abd9770f05c251d83139084476047fa9d932e5ebbe"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/laurigates/loractl/releases/download/v1.1.0/loractl-cli-x86_64-unknown-linux-gnu.tar.xz"
    sha256 "56f3f9e0964a74e23af461ddec55ce5406c8be6ce61e308fcfaae525dee2a78d"
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":     {},
    "x86_64-unknown-linux-gnu": {},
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
      bin.install "loractl"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "loractl"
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
