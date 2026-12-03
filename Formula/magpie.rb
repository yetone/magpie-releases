class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5539/magpie-cli-darwin-arm64"
      sha256 "0b94cd4e0698325249c71dd26b244b8d4fd9809c4ec6a553d7c779335f16fcd0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5539/magpie-cli-darwin-amd64"
      sha256 "3fd8aa84ae13d0d71dbf8826825edd88526d5b4b26608bf972f816d858a190a9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5539/magpie-cli-linux-arm64"
      sha256 "9d2b52c84864c26975c93560d5f18fe0b96ca0cf4f19ed6903479c13c99a88e2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5539/magpie-cli-linux-amd64"
      sha256 "21b00e77420648676bc16ac7a3f41c19b321898bdbad9e7d51149dd2630637bc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
