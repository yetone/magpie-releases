class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7994/magpie-cli-darwin-arm64"
      sha256 "0de2c452a95c974575e36b92bcd19e7a2187ac0cf3907a1d567a768e4f704cfd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7994/magpie-cli-darwin-amd64"
      sha256 "9dacca304fe871b66b3b4d881adbc28ab3b84f89897a8b1111da71604c5e4c04"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7994/magpie-cli-linux-arm64"
      sha256 "291e82890857d8f9a650d21f3062e8921746fa055492f0c65363a66cf45a7ccc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7994/magpie-cli-linux-amd64"
      sha256 "74e40264ec4eedfd2161622ba2c05d62a1bbe17cea40c697727c9fdabb0ba43f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
