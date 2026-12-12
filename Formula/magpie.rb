class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6277/magpie-cli-darwin-arm64"
      sha256 "fa1509148fa466356bc04e25adece7106d5db373f8dc6066208c29d7e6c7eba1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6277/magpie-cli-darwin-amd64"
      sha256 "500237a9360e88feb535250f5e0f537df2fc1498681d4cf7ddb8f7e34454f086"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6277/magpie-cli-linux-arm64"
      sha256 "4e89cc8860c9de20e3d2b8a7ad09a329b4f9ef7d38bd95c0cd0219a830e40b28"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6277/magpie-cli-linux-amd64"
      sha256 "431687a24111b9da990e4aacde8cd8a0eaa07d1832de6b75a67759857384e16d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
