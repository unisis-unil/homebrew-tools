class Cube < Formula
  desc "CLI pour interroger les cubes du lac UNISIS S3 (Statistiques en Self-Service)"
  homepage "https://github.com/unisis-unil/cube-cli"
  version "2.1.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/unisis-unil/cube-cli/releases/download/v2.1.0/cube-x86_64-apple-darwin.tar.gz"
      sha256 "45411718c44b4c8c43dfe9f9432a0ac1733c6fd14fe25c8f0db72f2fa90bef96"
    end

    on_arm do
      url "https://github.com/unisis-unil/cube-cli/releases/download/v2.1.0/cube-aarch64-apple-darwin.tar.gz"
      sha256 "504aa4f0ac353c6762f8b0cb41edd4d08b529136c20495c11b3409c1c3340490"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/unisis-unil/cube-cli/releases/download/v2.1.0/cube-x86_64-unknown-linux-musl.tar.gz"
      sha256 "13860fe9af4ab339fcfcdbf198c5d270c85256a3a063b95450c4a1b1786d9bd8"
    end
  end

  def install
    bin.install "cube"
  end

  test do
    assert_match "cube", shell_output("#{bin}/cube --version")
  end
end
