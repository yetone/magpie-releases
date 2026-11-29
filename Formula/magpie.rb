class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5091/magpie-cli-darwin-arm64"
      sha256 "f78503f2432b6d0254f6d45cccfde7e9ff2d6f731d2e07fd61af2edb9f078ac1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5091/magpie-cli-darwin-amd64"
      sha256 "036e3412096618c7b554a5866d559802e9bc22158faed0b65b2f96db63d7bb02"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5091/magpie-cli-linux-arm64"
      sha256 "84f4338bbed1578195161bf6479f268e798addf9d5033e8c89bdc85eafe54ce9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5091/magpie-cli-linux-amd64"
      sha256 "b1a534f0af538972e9c377d45915c90dc4ece7ec65e37282eff995157d302ee5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
