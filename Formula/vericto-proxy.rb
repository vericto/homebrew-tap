class VerictoProxy < Formula
  desc "Database guardrails for AI agents: TCP proxy and MCP server that check SQL"
  homepage "https://vericto.com"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vericto/proxy/releases/download/v5.4.0/vericto-proxy-aarch64-apple-darwin.tar.xz"
      sha256 "744efe702248eb117c2cd2d64de32405ffac7aaa5a911f6ce4e0ed1db5a14b29"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vericto/proxy/releases/download/v5.4.0/vericto-proxy-x86_64-apple-darwin.tar.xz"
      sha256 "e291710b93bf7046f5fbdc8f27a323e7f3025d1895ecdecf1f4345d9775300f1"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vericto/proxy/releases/download/v5.4.0/vericto-proxy-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "02fc8dc9c1f7a5a60d8276c7eba7091508643a6e4cdb43e7cf731e6bbbd33675"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vericto/proxy/releases/download/v5.4.0/vericto-proxy-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "cdbf42602c5723fb85c43c8c152b8dfeb6a0ce418aa623dce9e7ae13fe27d07c"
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
