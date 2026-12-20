class Cube < Formula
  desc "CLI pour interroger les cubes du lac UNISIS S3 (Statistiques en Self-Service)"
  homepage "https://github.com/unisis-unil/cube-cli"
  version "2.2.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/unisis-unil/cube-cli/releases/download/v2.2.0/cube-x86_64-apple-darwin.tar.gz"
      sha256 "08d6479d640bee3659d40e5e1da43413f6ccb1121c9fe36f08fad94351a7afce"
    end

    on_arm do
      url "https://github.com/unisis-unil/cube-cli/releases/download/v2.2.0/cube-aarch64-apple-darwin.tar.gz"
      sha256 "0b5b6dd2c22ccf719187a1ff220349ac48592a6163ac3aa8792cb22fa91eaf66"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/unisis-unil/cube-cli/releases/download/v2.2.0/cube-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2d711441cd9f674736af5c99077d67054b7241436886ed36bc72586f78d30d1a"
    end
  end

  def install
    bin.install "cube"
  end

  test do
    assert_match "cube", shell_output("#{bin}/cube --version")
  end
end
