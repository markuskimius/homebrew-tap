class Rata < Formula
  desc "Start, stop, and monitor long-running services"
  homepage "https://github.com/markuskimius/rata"
  version "0.11.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/markuskimius/rata/releases/download/v0.11.0/rata-aarch64-apple-darwin.tar.xz"
      sha256 "36846faa46af4fc9c548f85ebdce8f1245de6f048554d44b67a7b28fb76b7782"
    end
    if Hardware::CPU.intel?
      url "https://github.com/markuskimius/rata/releases/download/v0.11.0/rata-x86_64-apple-darwin.tar.xz"
      sha256 "b10abdaf44d67d78b07a7e77b1a1fb7466400c4df5621884d2b21241a8ae5acf"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/markuskimius/rata/releases/download/v0.11.0/rata-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "975d141a26392125a15dc6a68091f15c4035f084517901dd66e1149d61320087"
    end
    if Hardware::CPU.intel?
      url "https://github.com/markuskimius/rata/releases/download/v0.11.0/rata-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5cde182053655ca80579821392f4f70411d47f70fd73f28c655b471b9f8028b6"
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
