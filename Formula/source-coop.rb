class SourceCoop < Formula
  desc "CLI for Source Cooperative — OIDC login and STS credential exchange"
  homepage "https://source.coop"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/source-cooperative/source-coop-cli/releases/download/v0.2.0/source-coop-cli-aarch64-apple-darwin.tar.xz"
      sha256 "68091ba7e43e6d590733c80fcc6d24c5c22badea6a303299c40f148ad07b03c8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/source-cooperative/source-coop-cli/releases/download/v0.2.0/source-coop-cli-x86_64-apple-darwin.tar.xz"
      sha256 "1735da77db56d1195886d8498ccd7de0bc7112d94ab9e5841e1e76cb775b2f8b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/source-cooperative/source-coop-cli/releases/download/v0.2.0/source-coop-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "cce01751e6186ea5d221dcd09a4d873aeca24e51fc2adeb0e796579a73a30e4d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/source-cooperative/source-coop-cli/releases/download/v0.2.0/source-coop-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8829033cb0283f7258e29e86c8b65e466e63915991c774f9616a710d7bf02572"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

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
    bin.install "source-coop" if OS.mac? && Hardware::CPU.arm?
    bin.install "source-coop" if OS.mac? && Hardware::CPU.intel?
    bin.install "source-coop" if OS.linux? && Hardware::CPU.arm?
    bin.install "source-coop" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
