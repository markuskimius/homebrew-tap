class Rata < Formula
  desc "Start, stop, and monitor long-running services"
  homepage "https://github.com/markuskimius/rata"
  version "0.8.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/markuskimius/rata/releases/download/v0.8.0/rata-aarch64-apple-darwin.tar.xz"
      sha256 "d78b01e870c5439acd0694b323dc9e12ed50904079012b5b080b06860c3055bf"
    end
    if Hardware::CPU.intel?
      url "https://github.com/markuskimius/rata/releases/download/v0.8.0/rata-x86_64-apple-darwin.tar.xz"
      sha256 "d17e99b3a93471f87bce097b92fc7fb2c621dab68816faf1232b7540597368f5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/markuskimius/rata/releases/download/v0.8.0/rata-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5dde5dd9566a26033a424b3149dbe803644ec20ae2a47117fbae09ab23f493c3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/markuskimius/rata/releases/download/v0.8.0/rata-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e67d2432288b748da6228507c4724e82f01ba998a38ea46cbe67dd37735cb754"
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
      bin.install "rata", "rata-cron", "rata-monitor"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "rata", "rata-cron", "rata-monitor"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "rata", "rata-cron", "rata-monitor"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "rata", "rata-cron", "rata-monitor"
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
