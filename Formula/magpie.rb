class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7495/magpie-cli-darwin-arm64"
      sha256 "0f485bdaf861386718c39c0f9cd26b24ca3289a35e5ca266585a53e6d8ec3e94"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7495/magpie-cli-darwin-amd64"
      sha256 "acd9075bc0d2eebdc77b7f1f57e1671a8e50c23121ca4d4d9e464a156cce0d20"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7495/magpie-cli-linux-arm64"
      sha256 "3b699f9a8498020c985ef7bb4898cc6e7c50c3216725e2cf5165c51647cedf36"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7495/magpie-cli-linux-amd64"
      sha256 "88daf6f9602f88815cf31e28d498662e5ae84cc90335cb5266398d8ef4c9bebd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
