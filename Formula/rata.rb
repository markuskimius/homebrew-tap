class Rata < Formula
  desc "Start, stop, and monitor long-running services"
  homepage "https://github.com/markuskimius/rata"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/markuskimius/rata/releases/download/v0.2.0/rata-aarch64-apple-darwin.tar.xz"
      sha256 "ac2e183dbf40fc3174bedfd3b4fac208e4c6c102f014a549647bdcaa22ba94d6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/markuskimius/rata/releases/download/v0.2.0/rata-x86_64-apple-darwin.tar.xz"
      sha256 "08ceb87ddffa678519b421dbd39eec0fc35745cc08e613dff9a42b059fc5a723"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/markuskimius/rata/releases/download/v0.2.0/rata-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "cb9f2b0ea1af9aaa94305a52e76f8db60f9f55f56abe3fad3be028234c3b86ad"
    end
    if Hardware::CPU.intel?
      url "https://github.com/markuskimius/rata/releases/download/v0.2.0/rata-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9b760bb39a94da77fb5c3ec350597b5404b05a14af37dcd9d2e226bce9f33df3"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-pc-windows-gnu":    {},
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
      bin.install "rata", "rata-monitor"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "rata", "rata-monitor"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "rata", "rata-monitor"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "rata", "rata-monitor"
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
