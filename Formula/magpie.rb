class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6206/magpie-cli-darwin-arm64"
      sha256 "2fd51bb6b6f0a9016374649ca285157c516d1807e975148166e31627fb680c2f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6206/magpie-cli-darwin-amd64"
      sha256 "1e6ea84d258f4b69e164cb805fc60a327468fcca1a3019a26ad7be825ca65292"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6206/magpie-cli-linux-arm64"
      sha256 "b6faebf213de2371ef547b948504f8ff302f1c8ebec7f1f98f12623ee59a7828"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6206/magpie-cli-linux-amd64"
      sha256 "3b0521cd7ec67dc041d892a5fc7b14ea8d561048b82721d4d53e2e4b59e85e0f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
