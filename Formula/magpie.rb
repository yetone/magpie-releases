class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7138/magpie-cli-darwin-arm64"
      sha256 "7b2a965af274ba80a8157ad6855f03da92a906cdea8d173ddfbd5f71e82e4231"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7138/magpie-cli-darwin-amd64"
      sha256 "2d19552a16d30b74cc4439bfe5723394797aa49f4e1943c6da3b6f36fef89a29"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7138/magpie-cli-linux-arm64"
      sha256 "80074d1760e388196f52e67ab087d97559833708eeb04d9222524e389e0078a7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7138/magpie-cli-linux-amd64"
      sha256 "6283e478dea45d40af9b3853802e122ab7ceec06708051e2923875ad05f92827"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
