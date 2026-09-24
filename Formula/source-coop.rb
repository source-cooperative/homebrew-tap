class SourceCoop < Formula
  desc "CLI for Source Cooperative — OIDC login and STS credential exchange"
  homepage "https://source.coop"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/source-cooperative/source-coop-cli/releases/download/v0.3.0/source-coop-cli-aarch64-apple-darwin.tar.xz"
      sha256 "63e31eb19743fd442e0179039d8324f2d9b5c8e85025995285086787cbafb0d0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/source-cooperative/source-coop-cli/releases/download/v0.3.0/source-coop-cli-x86_64-apple-darwin.tar.xz"
      sha256 "27c11ae03d20c2956efe33cbb9b0112fca1248a1c097f76b2e53f7af1eab3770"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/source-cooperative/source-coop-cli/releases/download/v0.3.0/source-coop-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "17f80519a7d421b197381a56251516a14a86f6a035d685c4d7d2d4b2a1e6917e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/source-cooperative/source-coop-cli/releases/download/v0.3.0/source-coop-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "213f8d0d2525d66fa8b8a022ecea397847b15c3d42c8bd87470f370b9b3236c0"
    end
  end
  license "Apache-2.0"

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
      bin.install "source-coop"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "source-coop"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "source-coop"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "source-coop"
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
