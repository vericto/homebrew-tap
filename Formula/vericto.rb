class Vericto < Formula
  desc "Validate SQL against your Vericto workspace's security rules before it runs"
  homepage "https://vericto.com"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vericto/cli/releases/download/v2.4.2/vericto-cli-aarch64-apple-darwin.tar.xz"
      sha256 "91612b76bfd6d225846d4873d02129440d955f26782ade5d7e542144ef22e36b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vericto/cli/releases/download/v2.4.2/vericto-cli-x86_64-apple-darwin.tar.xz"
      sha256 "6469b34640ce2f155093dc65af008897be380fce44f2a4b7d447e55f46db6526"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vericto/cli/releases/download/v2.4.2/vericto-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "cd1686b59f677759c6ec4338d28393747f76263527b648c8ec7c2bc03ee64903"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vericto/cli/releases/download/v2.4.2/vericto-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "4ff618afe10a07552e62de151a74db47b337c49d973b15e5c69c4b71d30b2ba5"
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
