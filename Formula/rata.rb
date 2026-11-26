class Rata < Formula
  desc "Start, stop, and monitor long-running services"
  homepage "https://github.com/markuskimius/rata"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/markuskimius/rata/releases/download/v0.1.1/rata-aarch64-apple-darwin.tar.xz"
      sha256 "e14b983388c8a3abb0321f7a76bf200fcefd4aa865db10f2d1baea2d4e7391d8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/markuskimius/rata/releases/download/v0.1.1/rata-x86_64-apple-darwin.tar.xz"
      sha256 "6acd62569d882bde73d7e3419dba46f019b366186fbdc6791e972c0a50f3c2ef"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/markuskimius/rata/releases/download/v0.1.1/rata-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2d22e4e587bc95671fa2aa9bda4b541fb9334eca96c55bf2d7b4acf345b0d8a8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/markuskimius/rata/releases/download/v0.1.1/rata-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b0bc93ec68f66191b01b315951eea9f01b676c43ed16cc850f1f4e8425d648ef"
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
      bin.install "rata"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "rata"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "rata"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "rata"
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
