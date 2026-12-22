class Cube < Formula
  desc "CLI pour interroger les cubes du lac UNISIS S3 (Statistiques en Self-Service)"
  homepage "https://github.com/unisis-unil/cube-cli"
  version "2.2.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/unisis-unil/cube-cli/releases/download/v2.2.1/cube-x86_64-apple-darwin.tar.gz"
      sha256 "e6f20a32691ff7bd84f9ecb7e5e350ac22e2ccbae6418da7cac76206f4786b44"
    end

    on_arm do
      url "https://github.com/unisis-unil/cube-cli/releases/download/v2.2.1/cube-aarch64-apple-darwin.tar.gz"
      sha256 "e033f999d6b372e6900837fc23bdbb4b0dccaf864c0361fa5665ca34e3960995"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/unisis-unil/cube-cli/releases/download/v2.2.1/cube-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e8564b772017b7dcfb63e920169675ea361d48e35375cb61716e211a32cbd99d"
    end
  end

  def install
    bin.install "cube"
  end

  test do
    assert_match "cube", shell_output("#{bin}/cube --version")
  end
end
