class VerictoProxy < Formula
  desc "Database guardrails for AI agents: TCP proxy and MCP server that check SQL"
  homepage "https://vericto.com"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vericto/proxy/releases/download/v5.2.1/vericto-proxy-aarch64-apple-darwin.tar.xz"
      sha256 "05b5c5e4e933ab855b43620bf7c332a77f89d0a02aaf5191c874d9c60f358f72"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vericto/proxy/releases/download/v5.2.1/vericto-proxy-x86_64-apple-darwin.tar.xz"
      sha256 "cc0c2ced4fdf72b1abff27a219450d897749ebb8447193c7f5a51f32d27ed551"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vericto/proxy/releases/download/v5.2.1/vericto-proxy-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ad3a2cb0e1a2c8395510eeb032ed802e15198a8a6711a5c9adec11d67516b11a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vericto/proxy/releases/download/v5.2.1/vericto-proxy-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5fd9fe4e71160d401723c38c82f00fc31b1aacc10e3c3f79526837d5b828ea04"
    end
  end
  license "AGPL-3.0-only"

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
      bin.install "vericto-proxy"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "vericto-proxy"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "vericto-proxy"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "vericto-proxy"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vericto-proxy --version")
  end
end
