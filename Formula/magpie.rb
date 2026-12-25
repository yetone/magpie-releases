class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7692/magpie-cli-darwin-arm64"
      sha256 "66be170760716bee67f365f84ed16272140bf7196d5fd13b43c1fcf5b809532f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7692/magpie-cli-darwin-amd64"
      sha256 "c61f32e507fea2fec51aa4a8c61ef5d7331db7773a3012a465652059fd87cd00"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7692/magpie-cli-linux-arm64"
      sha256 "02e47b6fd9386819bff142cb89bc5a9796b7ef37a3a08f948bc0f8171098331e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7692/magpie-cli-linux-amd64"
      sha256 "e4cecf694474b326de2d7b493addf116941a97196bfdec40ea46e4410f5059e2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
