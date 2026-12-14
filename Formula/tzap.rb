class Tzap < Formula
  desc "A super fast, Rust-based optimizer for large Clifford+T circuits"
  homepage "https://github.com/qqq-wisc/tzap"
  version "0.9.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/qqq-wisc/tzap/releases/download/v0.9.0/tzap-opt-aarch64-apple-darwin.tar.xz"
      sha256 "79403aee96cc9e4ff7e3c5a8e5db06f2e582846569e895ce2d0344e35a6824f9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/qqq-wisc/tzap/releases/download/v0.9.0/tzap-opt-x86_64-apple-darwin.tar.xz"
      sha256 "194467f94d7d8fbadc7e7c329ae9545f735c29ecdc4c8b86d61cc555d5d69122"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/qqq-wisc/tzap/releases/download/v0.9.0/tzap-opt-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d1f108c81a9851d78321797cffe826d518c9f2988d11b6fb470203c7c12685b1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/qqq-wisc/tzap/releases/download/v0.9.0/tzap-opt-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "abe36a958a992a19e3169f328f763f1a550d04e9d857013fa7ff4f9fc9fb98b6"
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
