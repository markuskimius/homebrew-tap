class Rata < Formula
  desc "Start, stop, and monitor long-running services"
  homepage "https://github.com/markuskimius/rata"
  version "0.9.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/markuskimius/rata/releases/download/v0.9.1/rata-aarch64-apple-darwin.tar.xz"
      sha256 "a76b26a3632cea1377bb9001831345bcd0089e7354971ddb9276dabad19bb4ce"
    end
    if Hardware::CPU.intel?
      url "https://github.com/markuskimius/rata/releases/download/v0.9.1/rata-x86_64-apple-darwin.tar.xz"
      sha256 "735595640f251ad703665bab4ab2041b10d52892870a31b3710b93245bc83e75"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/markuskimius/rata/releases/download/v0.9.1/rata-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "45e48dc1e808d4a1ae468e710386162cfbc0aee5852115bd243d814ea2c45629"
    end
    if Hardware::CPU.intel?
      url "https://github.com/markuskimius/rata/releases/download/v0.9.1/rata-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b600f98b650a37b74f369716ec39178ec4253a81a486c14189d42f55177eb0ce"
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
      bin.install "rata", "rata-cron", "rata-monitor", "rmp"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "rata", "rata-cron", "rata-monitor", "rmp"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "rata", "rata-cron", "rata-monitor", "rmp"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "rata", "rata-cron", "rata-monitor", "rmp"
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
