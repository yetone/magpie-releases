class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5689/magpie-cli-darwin-arm64"
      sha256 "3a6209ffb6250731ad5cace8af72337989e6ae7f01dc747520ef98a44dda43f7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5689/magpie-cli-darwin-amd64"
      sha256 "384867125fc11b784639d7cec450be663e3e0f67e941b72270201bf5ebfc0226"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5689/magpie-cli-linux-arm64"
      sha256 "6b728b30b3e6d5b3f51ba26bdacee3e8442334a9fac935a853777c207f8ba0a5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5689/magpie-cli-linux-amd64"
      sha256 "8cd8075edbfd0a55a7758a13b95d358f2a6c105f5c0e8a426217023ee7918c47"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
