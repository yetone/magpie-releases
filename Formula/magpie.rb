class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7918/magpie-cli-darwin-arm64"
      sha256 "4909fda01f29ae76e6e78d719faf943149b558efaf3cabff759939f713a957ca"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7918/magpie-cli-darwin-amd64"
      sha256 "abf34183c6f96fe135af90f16e46719d659209fd5453ce580c68b534553d1961"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7918/magpie-cli-linux-arm64"
      sha256 "61ae4f4735a069b7bd2f368f51be889289541418ed4964af442b158b473f68af"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7918/magpie-cli-linux-amd64"
      sha256 "1c6c64eb65e49e0f53b02c4f7297ecf442fa427eed92ba7f876a59581fe0bbad"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
