class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5753/magpie-cli-darwin-arm64"
      sha256 "4f4be7c0f9e5fc6936950ba8ee05a91f667ab1c7b47535d4f524eaf27a4b289e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5753/magpie-cli-darwin-amd64"
      sha256 "d0d8a4337a9ca776233ad1ab9b26133eb0abd001deffe6477b4e64db6f16b3f8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5753/magpie-cli-linux-arm64"
      sha256 "70faad0b8eeb1feb7d35e65b942824146759c71128be634f00710e02495ea6bb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5753/magpie-cli-linux-amd64"
      sha256 "fa4b4acbadb8c634b72e77cb858691bde160ed2a0ad199fe4e8b9608af8a8050"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
