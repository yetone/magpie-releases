class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5384/magpie-cli-darwin-arm64"
      sha256 "9358cf022d7f01cd54a5e453c8e33ebfa2412d7376e3538f7992c13417cb4cdd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5384/magpie-cli-darwin-amd64"
      sha256 "f8ac7170b5d356c0e34fa5f39deb2dd9763d12ed6337d4e7919d48988aba3bfe"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5384/magpie-cli-linux-arm64"
      sha256 "040f1d00ebeaaf2fefe3a27393c2f9118bfe0378ca078b9b9d42617d22a86b94"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5384/magpie-cli-linux-amd64"
      sha256 "2b4ee5b34d0d3a744514ea9ce9d3194e2c546b7cc77e243829c16c89fd1f30ae"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
