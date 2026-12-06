class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5840/magpie-cli-darwin-arm64"
      sha256 "5d51b7abe597b3fdecd3231743736fdfa89b650f81cbf496ec7b7c1c55c71076"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5840/magpie-cli-darwin-amd64"
      sha256 "6f54b690d5e239acb9f95b52503408fcd84d029117dadba061e3a592a59b864a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5840/magpie-cli-linux-arm64"
      sha256 "2f53c553c6f545ccfc257b249ce90e97edc264df8c49d0c19686f6476d11056f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5840/magpie-cli-linux-amd64"
      sha256 "11e57e052b336b8fba7a6227c07fc4e9992dbff5276a7da5bbd197929e71cdf8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
