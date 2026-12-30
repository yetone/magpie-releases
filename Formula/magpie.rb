class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8063/magpie-cli-darwin-arm64"
      sha256 "dceaaf0cb9ea4107ba2b9056b6a0f69765bb100cdddcb61105e9220f0eaad27e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8063/magpie-cli-darwin-amd64"
      sha256 "610bd2629fc417182b1e7a945ced4b8b99b3782610d2c09982460b663e5fc19a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8063/magpie-cli-linux-arm64"
      sha256 "4d3a1cd14e5a5adfc2f6fefab5978c1092d6e564a8ade4dab1c2cfeaa0562038"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8063/magpie-cli-linux-amd64"
      sha256 "3c0dcbe671b8183826aead0356016ec218b324a5809b38692c9a4fff02de0f18"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
