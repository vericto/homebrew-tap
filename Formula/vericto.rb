class Vericto < Formula
  desc "Validate SQL against your Vericto workspace's security rules before it runs"
  homepage "https://vericto.com"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vericto/cli/releases/download/v2.5.0/vericto-cli-aarch64-apple-darwin.tar.xz"
      sha256 "b744b915c3fd2491fb72d87ea4d4b70c3eb91d741dd76241dbbfa3b5b08c7dbf"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vericto/cli/releases/download/v2.5.0/vericto-cli-x86_64-apple-darwin.tar.xz"
      sha256 "3bf0850e5cda0e750071efc45114174b04331a2cd7821009234e645857bf1593"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vericto/cli/releases/download/v2.5.0/vericto-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "15e0fb1c2ece25b348ea2f503459b501dc54b1e0646c2c16acb57e6575ebdd96"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vericto/cli/releases/download/v2.5.0/vericto-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "1d7262763a1d5221550414df958ce8bfad09ba8b4562e611d5aa9585341a5e6d"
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
