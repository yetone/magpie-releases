class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7250/magpie-cli-darwin-arm64"
      sha256 "674d0ff9f09c5e76487e23edb89d5eaf2f527f5c3d4ea8fb535bdc75c4a9aabe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7250/magpie-cli-darwin-amd64"
      sha256 "5dc6e5047b69598df2bfda020cb01b33a156d37e8b5f8cd1505aa3b1d527a4c1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7250/magpie-cli-linux-arm64"
      sha256 "e076550241f29b728220026fd8f2d2d4f91b50a6bc237a8c25421a42abc166d7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7250/magpie-cli-linux-amd64"
      sha256 "01e0d0e46a2d5b75e9f4151c27a95e7a33be750d1c277e24a333e78ab609c008"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
