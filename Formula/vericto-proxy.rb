class VerictoProxy < Formula
  desc "Database guardrails for AI agents: TCP proxy and MCP server that check SQL"
  homepage "https://vericto.com"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vericto/proxy/releases/download/v5.2.3/vericto-proxy-aarch64-apple-darwin.tar.xz"
      sha256 "973480327abef7f468bb5bfcbbda5f6f9efa1fa2721bfa477ac0e482ee0d9019"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vericto/proxy/releases/download/v5.2.3/vericto-proxy-x86_64-apple-darwin.tar.xz"
      sha256 "6020cb4ae7a00fb64cb2ee1c086084c0912943595b87d11516d6e52112914558"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vericto/proxy/releases/download/v5.2.3/vericto-proxy-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "4834b4132121d02535fb846be015591f523e03006e00d2bf8b35b76b5a3afb31"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vericto/proxy/releases/download/v5.2.3/vericto-proxy-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "fb634322a239144ad620d1000af643085caf764dfe68c26ae35a1abaf1428ebb"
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
