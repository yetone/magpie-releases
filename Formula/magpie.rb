class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6851/magpie-cli-darwin-arm64"
      sha256 "40e6ebcb013d9245e74e10fc9f1b777856e0bce04a894256d0e3365a72678403"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6851/magpie-cli-darwin-amd64"
      sha256 "37c320c51443d5b016f82809d1b8c0ca784db4005b9f53ec4b11c87463d0bdd7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6851/magpie-cli-linux-arm64"
      sha256 "3d939e84a715da91d787877e884e9a112fb5749643c0a2761b60904f11bb2538"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6851/magpie-cli-linux-amd64"
      sha256 "3d70b02c6ce251dbb343c21d04dc3427bb1a5f49c5046da447540b6460cb4261"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
