class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7676/magpie-cli-darwin-arm64"
      sha256 "870ffb611045cb629517e3e9206c8434d47649508fa73212b464a8183f1df4a7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7676/magpie-cli-darwin-amd64"
      sha256 "5a8b667a92987b8a05bfa3e7bc576e78e5cc464a77688a77fe477a4f6271e2ff"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7676/magpie-cli-linux-arm64"
      sha256 "be13b7b2fd17ad7ef5283cf8063263fcfc72c70d7427e61f5661a7a6caae8497"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7676/magpie-cli-linux-amd64"
      sha256 "f06d25cdc826cd78ed3e0593f21639cd0fdc99a8333b4771d5441b4edc188beb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
