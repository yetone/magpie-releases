class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8239/magpie-cli-darwin-arm64"
      sha256 "ea7dea09764098304246a8acb5dccc2a76dd97ebc5b7525b04922fd0c3ee1b9b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8239/magpie-cli-darwin-amd64"
      sha256 "373ce0f54e87b77b9f2f5306955cc4cb2783058b8f8cc422c3e376191b071677"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8239/magpie-cli-linux-arm64"
      sha256 "0c8050aeb75a8857f5baa1b99939c8ed9db7ad25341bcd1f642b62a7b78afa4e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8239/magpie-cli-linux-amd64"
      sha256 "0eec5fc85487f1212fc01a2cad97a7065512a848478be9112b34e1302e5ca64a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
