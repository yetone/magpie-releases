class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7465/magpie-cli-darwin-arm64"
      sha256 "dd8f3084de8f83c6e82f6b519a06b4997b73438755784200e62708692b339ef6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7465/magpie-cli-darwin-amd64"
      sha256 "9829682c9a937e472a4005877f8baccb12f0d783c2a4438eca0c8c2856296d8f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7465/magpie-cli-linux-arm64"
      sha256 "08d1ca4f4b125dd2960d32414807be9d86cd31f9531004d58e6f9e772b793c9f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7465/magpie-cli-linux-amd64"
      sha256 "55414becc7f45a48c42f0feb773eef94c4bfbb11425fe76ce580a2d0203035c5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
