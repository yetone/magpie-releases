class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5491/magpie-cli-darwin-arm64"
      sha256 "3392647cba35a29e58c97d891bbcd2d7008eb1045b68ae2fa19f9a00ac9b8346"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5491/magpie-cli-darwin-amd64"
      sha256 "b6108439c31f07a1757d3d04261617149c5ef80da0a193ee03eaec5e0db439f4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5491/magpie-cli-linux-arm64"
      sha256 "5bdabca4dfdcc352e4a76b6ac6f865c9d04e0b0149ef8dcb26e5b50e61c5d3ca"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5491/magpie-cli-linux-amd64"
      sha256 "d4714d67917905a2ef2f419eecfc8eb7b93802fd29e078adc3b6574431886f24"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
