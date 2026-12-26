class Rata < Formula
  desc "Start, stop, and monitor long-running services"
  homepage "https://github.com/markuskimius/rata"
  version "0.10.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/markuskimius/rata/releases/download/v0.10.1/rata-aarch64-apple-darwin.tar.xz"
      sha256 "9a0555de2321a4ea7222a0568c69d97b9db909e3c32ddfd63bf9d36eba0b80c4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/markuskimius/rata/releases/download/v0.10.1/rata-x86_64-apple-darwin.tar.xz"
      sha256 "25044d8f4729f58db9124f46d9e157b65984172a43e354c50e309fe34c0b11b5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/markuskimius/rata/releases/download/v0.10.1/rata-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "1811a02c62f3973178da919f3c9c787f47d322f2a33fbd00c6f12a72f6fc8713"
    end
    if Hardware::CPU.intel?
      url "https://github.com/markuskimius/rata/releases/download/v0.10.1/rata-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e86d632e0a93140f610c03aafebac003ba80d359ae21b412a2ea5558a8911523"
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
