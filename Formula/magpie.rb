class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7094/magpie-cli-darwin-arm64"
      sha256 "d59f02865e585dde0734bae68198aff8148aaebcfda5ba202a6972305ba2348b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7094/magpie-cli-darwin-amd64"
      sha256 "a4109e8c853b06f2d8a22eec5a08c36bb9add312ee9b5c0d2e060f32fa13faa4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7094/magpie-cli-linux-arm64"
      sha256 "ec9fc20f6698afda0e88f75dc5aa67939a751aa4ac034fbbda734d8ec0ad4fb4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7094/magpie-cli-linux-amd64"
      sha256 "3656cf02d5ef87d782b3d1c27d8a06244f565b4c6ff46ca2c57b6dbebdeb3f43"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
