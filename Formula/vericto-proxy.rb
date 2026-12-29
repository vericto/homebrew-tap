class VerictoProxy < Formula
  desc "Database guardrails for AI agents: TCP proxy and MCP server that check SQL"
  homepage "https://vericto.com"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vericto/proxy/releases/download/v5.3.0/vericto-proxy-aarch64-apple-darwin.tar.xz"
      sha256 "6008ae32781f5b813088bd35ac311497d95816de7c987bd677b757b929ad3a05"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vericto/proxy/releases/download/v5.3.0/vericto-proxy-x86_64-apple-darwin.tar.xz"
      sha256 "287724ee6c52d4f062a764b1a5e4f08c09b5fe25fd0f9fe82576d7de835be0af"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vericto/proxy/releases/download/v5.3.0/vericto-proxy-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "29644c82e2dc05fe7327026fae57d4ef202782665849e58940579944307dbb72"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vericto/proxy/releases/download/v5.3.0/vericto-proxy-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a160ec8c298db02c55ed1e441a6693093cee92c0de58970f64de6240fe2cb815"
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
