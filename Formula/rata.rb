class Rata < Formula
  desc "Start, stop, and monitor long-running services"
  homepage "https://github.com/markuskimius/rata"
  version "0.12.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/markuskimius/rata/releases/download/v0.12.0/rata-aarch64-apple-darwin.tar.xz"
      sha256 "85e8ea3d540774054042cbc6b88301fb99083ef15778d4ccf4bca4f412025d9d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/markuskimius/rata/releases/download/v0.12.0/rata-x86_64-apple-darwin.tar.xz"
      sha256 "31f20809faf876276b878324dc4c6f8d9681f57906328a4d02df18e250093c40"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/markuskimius/rata/releases/download/v0.12.0/rata-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "50b46cac780ded91370aeaa2eccf12fca8b54e037b8f40b8b612b6b47ff049d5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/markuskimius/rata/releases/download/v0.12.0/rata-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d168ab6ef5883dd29d5bd0c708ca8d9740a0c4f936d27395c638e4f7ef89b891"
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
