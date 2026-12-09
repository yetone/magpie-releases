class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6051/magpie-cli-darwin-arm64"
      sha256 "e4dace93237e655b0c11aaab62a3b90359d7d8ef4c6056616e1c32494e1f7bde"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6051/magpie-cli-darwin-amd64"
      sha256 "88d8b228e028619e49cad644938628e1a5efbabed055b367c90e5110700c3598"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6051/magpie-cli-linux-arm64"
      sha256 "40902ef140f8f67d45c2537e2c2e3527201e0d763fb8a976373bdf62af267dd4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6051/magpie-cli-linux-amd64"
      sha256 "85dc2a7f1c8c20f1635ee106334f9ef2074724459ffb241cae8633786bd66341"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
