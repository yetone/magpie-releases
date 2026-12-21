class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7000/magpie-cli-darwin-arm64"
      sha256 "18ffa456dd7ad4f66d3df74401d57379e8e43c6268a41a87435d6d5759c1e998"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7000/magpie-cli-darwin-amd64"
      sha256 "0138cd2ff68e1162bda6f3e6e6a2b12ea2e0eafa68f4702725d7994ecb756d3e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7000/magpie-cli-linux-arm64"
      sha256 "543dcec65e5eb1922768e18c194becd0a7235dce8c37ae2e5c1a59c402aec052"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7000/magpie-cli-linux-amd64"
      sha256 "ae26eff5607661cc90452c6375802da7bc363e1b7e14b7ccf82cd37bb0a73ccb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
