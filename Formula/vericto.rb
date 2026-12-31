class Vericto < Formula
  desc "Validate SQL against your Vericto workspace's security rules before it runs"
  homepage "https://vericto.com"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vericto/cli/releases/download/v2.5.1/vericto-cli-aarch64-apple-darwin.tar.xz"
      sha256 "eee123b67a3435f482dd751f50c826ab6c6cb227c57d7fb4e1ea527aa9aeb3b4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vericto/cli/releases/download/v2.5.1/vericto-cli-x86_64-apple-darwin.tar.xz"
      sha256 "02aeebef6db7f58ae5a12dabfc07b32cd83600454f01765d7454946d755de57c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vericto/cli/releases/download/v2.5.1/vericto-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "eba804467bb2f3ae2b723858c3ae403fb9770605b76d11f34c1d45b41d8b7b39"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vericto/cli/releases/download/v2.5.1/vericto-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "2243fd540297f001fd477dc11086ec6758a65e9588288a04ec47069e63a3e42e"
    end
  end
  license "AGPL-3.0-only"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-pc-windows-gnu":             {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
      bin.install "vericto"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "vericto"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "vericto"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "vericto"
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
    assert_match version.to_s, shell_output("#{bin}/vericto --version")
  end
end
