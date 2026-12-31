class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8142/magpie-cli-darwin-arm64"
      sha256 "c8944e096fb7814d1c5da8df7928a5bc04a53b4546fe483ebd1edf6e3189ddb2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8142/magpie-cli-darwin-amd64"
      sha256 "126f85bba42650ea084bf32ebab3cf0f7ac8e6a44d5a37cdcb6ca21c6d1a77fe"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8142/magpie-cli-linux-arm64"
      sha256 "185d30dfef9e3085e0d138047be60f4b9db35f8d2b6777c764a9bdc7b994b14f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8142/magpie-cli-linux-amd64"
      sha256 "53d8745280cbeb49651abe32edac159ae32f31f432ab79ec1674fcf7f4865d8d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
