class Tzap < Formula
  desc "A super fast, Rust-based optimizer for large Clifford+T circuits"
  homepage "https://github.com/qqq-wisc/tzap"
  version "0.8.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/qqq-wisc/tzap/releases/download/v0.8.1/tzap-opt-aarch64-apple-darwin.tar.xz"
      sha256 "c6c4f3583fba7752b4db907b63bc5b03950ffca49442f079eaafbae996414e52"
    end
    if Hardware::CPU.intel?
      url "https://github.com/qqq-wisc/tzap/releases/download/v0.8.1/tzap-opt-x86_64-apple-darwin.tar.xz"
      sha256 "8a80843f02408c068b2788ae6d5f376c43c570b0938a51c4dab5e487dc088300"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/qqq-wisc/tzap/releases/download/v0.8.1/tzap-opt-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e87cf2c4492e00acb3af4b268102c0ef818867911048afb1a3504d000a0e52e1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/qqq-wisc/tzap/releases/download/v0.8.1/tzap-opt-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9e34259a6820bc0da9c60b7c2cf1f3ac9e1ad0cda70998031dbab3cee345a1bd"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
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
      bin.install "gen_hwb_like", "tzap"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "gen_hwb_like", "tzap"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "gen_hwb_like", "tzap"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "gen_hwb_like", "tzap"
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
