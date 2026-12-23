class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7170/magpie-cli-darwin-arm64"
      sha256 "b90b40ad085702d4597d9772623e390ea9c185a035315719ba67c30fdbb257e8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7170/magpie-cli-darwin-amd64"
      sha256 "9f40a0f879713a9387673bc895c7931f34924b8cbb977ca90d8f2c5bf6f47da9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7170/magpie-cli-linux-arm64"
      sha256 "b9ffc877bd7a2ab2aef93007b4f95e51acf311c3df1f7c35ace8392dd0d28d9b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7170/magpie-cli-linux-amd64"
      sha256 "da35d741a51f60faacd8addd7ff78f52c096a95457732cdcf2f69a969c865926"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
