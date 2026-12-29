class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8002/magpie-cli-darwin-arm64"
      sha256 "953b18b866eaebcae677caf71caf98305b7dcca5d3bbba0a42d89380eda4762e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8002/magpie-cli-darwin-amd64"
      sha256 "86ecf109bde31b4621bc36a8d8547314f0f0ba3b762efa04f53fa842e6ee773b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8002/magpie-cli-linux-arm64"
      sha256 "9381b21fc5254dcc9740cc1ce102789aa1e637602561ce308f6cb6a71a0884a0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8002/magpie-cli-linux-amd64"
      sha256 "6e61666040342ce1db92cce87b99cd5c247d8f17840337e44d5ad82e167173a7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
