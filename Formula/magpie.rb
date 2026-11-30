class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5224/magpie-cli-darwin-arm64"
      sha256 "408dff777d9f5a7c41ba96ab1abce5fec88ac604a8f7b9e5cd0ef9729aabf0a3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5224/magpie-cli-darwin-amd64"
      sha256 "57d19a9772f547f8ec6da9bceff29b34244a835406befefa5182a5627f352d1e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5224/magpie-cli-linux-arm64"
      sha256 "549ac3f11b20053c17f136c38b985bdf5c73a9be6caa0b67cc9d9287c4885c19"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5224/magpie-cli-linux-amd64"
      sha256 "acd449598e0b6591fddd0b39d76e19c48d3548a475568818368d1b26aa9b82ae"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
