class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8276/magpie-cli-darwin-arm64"
      sha256 "a55ff78b06ff08be26f548fbd74452a0718c888dcef0801df3eb50dea1c68004"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8276/magpie-cli-darwin-amd64"
      sha256 "1c3ed66f740cc6418febd11f5c6b02e859d92f7836868af742e4de36f77726a1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8276/magpie-cli-linux-arm64"
      sha256 "59ec16de6be07ca2967265c5bd2d5daf76612bea342fc842fcc676126d44a74b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8276/magpie-cli-linux-amd64"
      sha256 "8d93d4b3b12f982031fb62ee9ae47e2dd63d5046fbbbc1313210a897c5e7e632"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
