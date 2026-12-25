class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7597/magpie-cli-darwin-arm64"
      sha256 "1ea8e800a62b0220232b264e6ff96b10513140aa2b4b56bfe894bc9cb25abaab"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7597/magpie-cli-darwin-amd64"
      sha256 "7c40aa2f92476dda319ebca0b1b307951980729abe9d6bae70ad8718ca155026"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7597/magpie-cli-linux-arm64"
      sha256 "a02f5a3a01706864b69938b4578ca767730a82d8d84f76384a16d15e3913a657"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7597/magpie-cli-linux-amd64"
      sha256 "d0929f849615a7a51b94ed52b5ac1f30cf6b688b83991542dd6594a03601206e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
