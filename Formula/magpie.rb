class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7906/magpie-cli-darwin-arm64"
      sha256 "9930f9ee288412b875a6ed58371ede713f94bb2a7c1e730f0bef1f1b1cc7dfd5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7906/magpie-cli-darwin-amd64"
      sha256 "d20cc54412c8e9e639107e53f24cca81abf872e68e0065335cc27b3e3b42f7c1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7906/magpie-cli-linux-arm64"
      sha256 "176f5e1b8b5178f4ce443db6257f452f0aa13a0b2042f4debdddb1e27cb52432"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7906/magpie-cli-linux-amd64"
      sha256 "cd0e0c2a74d435b50e69a71bdbe9004abc05925dd9b508f4ea8b16d40c59ec25"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
