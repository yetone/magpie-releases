class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6299/magpie-cli-darwin-arm64"
      sha256 "8edcc7ea20ddc5b230acc2c845f081effdbb2ea1c23ddfbee1ec848eb1f55275"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6299/magpie-cli-darwin-amd64"
      sha256 "2626cd5f5dd2bd555e1c03511bed3a6ba33ccfc467a810e71d98334dca203bd9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6299/magpie-cli-linux-arm64"
      sha256 "c48f6091ce87655377a50784157459fbdd6452d91294f4327e35271becf7fc8c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6299/magpie-cli-linux-amd64"
      sha256 "efd9d440b750649fa32bbedb5846146a82e19f556bae747f232e74caa87904b8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
