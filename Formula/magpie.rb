class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5716/magpie-cli-darwin-arm64"
      sha256 "1a8c0eae5ad82b0c02bfccb2b6726aa689bef09d408a46cccd654a48ccbddea5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5716/magpie-cli-darwin-amd64"
      sha256 "35e4b7666e843270635705d263ebf43b73b30bb2d85c2e6920f86b1959305dbc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5716/magpie-cli-linux-arm64"
      sha256 "8ee68244f596e0a1200056e1c21133ce703aac2b96c874867409e079e2f9cf82"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5716/magpie-cli-linux-amd64"
      sha256 "4d4c8b2fd6bc568b9f4650d4f9064b661c3ad5cbd942c1461eb28802c4a01104"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
