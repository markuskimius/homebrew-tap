class Rata < Formula
  desc "Start, stop, and monitor long-running services"
  homepage "https://github.com/markuskimius/rata"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/markuskimius/rata/releases/download/v0.4.0/rata-aarch64-apple-darwin.tar.xz"
      sha256 "cec3006657d40ad874ef6d3f8b1057dcfacf98bb9c8cbeba39d2d667d8ae1ca8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/markuskimius/rata/releases/download/v0.4.0/rata-x86_64-apple-darwin.tar.xz"
      sha256 "bd2c6e205a685b036c6ac2d97b7ae80120e42ed58196407a1e384ab44e328d46"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/markuskimius/rata/releases/download/v0.4.0/rata-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "85f4c064600adc81b141a6ceda37bcb02b36c26e1a01945abccb4d78fed2b115"
    end
    if Hardware::CPU.intel?
      url "https://github.com/markuskimius/rata/releases/download/v0.4.0/rata-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6c13a04015aabdf5987f05b7ef7fc64fe80d0d630ec596ac532fb6ce989de11c"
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
