class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6880/magpie-cli-darwin-arm64"
      sha256 "50535d965c9d9a36f043970151e15f97fbcd2e0b672d43fcffacee1db963832c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6880/magpie-cli-darwin-amd64"
      sha256 "f1300c6e3f2b8e80dc6308c94d31147d469a7892ea23a3dcd9e7214d85808211"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6880/magpie-cli-linux-arm64"
      sha256 "94b55999b6ed1f32ab00c8a2049c7c90f053615ef231f2efba97528cc6c87dea"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6880/magpie-cli-linux-amd64"
      sha256 "0d641ec5f1e5c80da12aa448ce1d5c7341c8d36eb1a4a36d9ba4c9b61a9f2e84"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
