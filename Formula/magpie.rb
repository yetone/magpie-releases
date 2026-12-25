class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7610/magpie-cli-darwin-arm64"
      sha256 "fb912b655ee03dfd430a436ba8c08bb355749c2d4ada6944b2937ec2558d632d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7610/magpie-cli-darwin-amd64"
      sha256 "ad2de3896b57e39099650f895a09c2b33f9b4615b8cfe3da397a0b9830fdbf3c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7610/magpie-cli-linux-arm64"
      sha256 "a8288a51bd56365b081281a4f8f831e2806e71b98692fa5f612c59c9692099a8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7610/magpie-cli-linux-amd64"
      sha256 "63ece6aa91c6242e06bd7c7b6826999544fc74d16ecdb7d63ba9a2bf6a05c798"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
