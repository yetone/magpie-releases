class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7403/magpie-cli-darwin-arm64"
      sha256 "bdc6a29b50c062052e273b6ef5dfce183a487549ba92c5768841ff57f54e3a09"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7403/magpie-cli-darwin-amd64"
      sha256 "410744c05647ec5ed5197a3d39a5aaffb46749c862adf290afbae49569f49188"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7403/magpie-cli-linux-arm64"
      sha256 "57be200a0e1174c2c97eff12eef352df095e574e614eebca02b822db58d1c4d2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7403/magpie-cli-linux-amd64"
      sha256 "4c2ab2064140bd191e3083ef5385545fef3751006e486791114e36d4b60b8f0b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
