class VerictoProxy < Formula
  desc "Database guardrails for AI agents: TCP proxy and MCP server that check SQL"
  homepage "https://vericto.com"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vericto/proxy/releases/download/v5.2.2/vericto-proxy-aarch64-apple-darwin.tar.xz"
      sha256 "abf5d75b4bbd986419f174cf7af57e392e2042247504214a93e55b39e298524d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vericto/proxy/releases/download/v5.2.2/vericto-proxy-x86_64-apple-darwin.tar.xz"
      sha256 "a5fb14d87714b2bfd97250f8eafd714d771c7a072e87879e48ff9a01821ac820"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vericto/proxy/releases/download/v5.2.2/vericto-proxy-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5553c976f9a9eeee7e10c2a6c70a89f057c93f745958557d2ed749cd9bed404c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vericto/proxy/releases/download/v5.2.2/vericto-proxy-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "29c57906a28e7a4216b62c5b9aad3a7425b5184f7be1965a5bcf6e4aa915860e"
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
