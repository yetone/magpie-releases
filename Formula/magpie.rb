class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6868/magpie-cli-darwin-arm64"
      sha256 "dbce6bebb6b84b60f300dd588b64790b5e607319ff86d454885b80450532c736"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6868/magpie-cli-darwin-amd64"
      sha256 "4598cceca74534894558994c9dcd15d7b2455dc22516dc54a73e8dc7b2cebc1f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6868/magpie-cli-linux-arm64"
      sha256 "6df40fa787c5755c224a3fc0f379e9fd19b0a3239b3dfb02f38eeb112a5d4b5d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6868/magpie-cli-linux-amd64"
      sha256 "47f80606d053e2f39aaa4fa2e7c67e6a4fdbc6157aa5282255bd3274b014d852"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
