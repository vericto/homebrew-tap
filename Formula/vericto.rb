class Vericto < Formula
  desc "Validate SQL against your Vericto workspace's security rules before it runs"
  homepage "https://vericto.com"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vericto/cli/releases/download/v2.4.1/vericto-cli-aarch64-apple-darwin.tar.xz"
      sha256 "6a492842352ef7044422b337a941536c1f823950652669f22abd2b58cf9d303e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vericto/cli/releases/download/v2.4.1/vericto-cli-x86_64-apple-darwin.tar.xz"
      sha256 "fd33ff1b4c16c475e1c6f41c782b9ba8af98431e2bf8f89aa1b09598e59c17a2"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vericto/cli/releases/download/v2.4.1/vericto-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "c5ab93adeab3f0bc166364db5b9614257981a85719b9995946a664fb3fc08f87"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vericto/cli/releases/download/v2.4.1/vericto-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "1787106371b82ea9e92479b0cc7eb34b28a98bd35004a3bc3e4db2f072f08fb5"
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
