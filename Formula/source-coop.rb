class SourceCoop < Formula
  desc "CLI for Source Cooperative — OIDC login and STS credential exchange"
  homepage "https://source.coop"
  version "0.4.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/source-cooperative/source-coop-cli/releases/download/v0.4.1/source-coop-cli-aarch64-apple-darwin.tar.xz"
      sha256 "62ca2452f7e243cb25a9a3e3733d71f23280a6d0db6db8e0177024c12da2276a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/source-cooperative/source-coop-cli/releases/download/v0.4.1/source-coop-cli-x86_64-apple-darwin.tar.xz"
      sha256 "5cf65ffd00e156b8efb8f252bf9dca8307d8fe09bab17aa033995b7d9f8082e5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/source-cooperative/source-coop-cli/releases/download/v0.4.1/source-coop-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3d93fc878daeb2f19c8bf2f104c35e94096d9af95fa461685e18fb592fd94e82"
    end
    if Hardware::CPU.intel?
      url "https://github.com/source-cooperative/source-coop-cli/releases/download/v0.4.1/source-coop-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "58692e47a5310bbea27fc4a4aaaa6108f7adffb4ed063ce38b98f1b0fd59757e"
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
