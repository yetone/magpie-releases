class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5773/magpie-cli-darwin-arm64"
      sha256 "8fe6ba194ce41dbbabde4ab02c6842c802d7f203a81e209d3c839abc140b257f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5773/magpie-cli-darwin-amd64"
      sha256 "e8b1a82fb3fb8e9ccd2ce0323477e2da13c0d1b1b1be0103af7a0567a8895e7e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5773/magpie-cli-linux-arm64"
      sha256 "4fa2bbbbde0110b010ab50d487065e84d182b9fb442ae02c9c50fb04a3dfd015"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5773/magpie-cli-linux-amd64"
      sha256 "84fde064986b6f7714ebd1ea358d7d6d8ca218dd340f3a9627541030d09c7767"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
