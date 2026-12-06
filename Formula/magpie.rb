class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5846/magpie-cli-darwin-arm64"
      sha256 "a12421226201a5cbb970fa1b7e95b968a5962c9d2056f052afbbe2e51d27725d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5846/magpie-cli-darwin-amd64"
      sha256 "80f48f97cd0dc598737b0f6b775ae291278631b1825080822282d7ff68ebe1a0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5846/magpie-cli-linux-arm64"
      sha256 "bf80c22412feecef25679d5c0b36ea32cb0849c0bad7d49cc432285e8048fc79"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5846/magpie-cli-linux-amd64"
      sha256 "7117bf3a8833043ea16d01e60b95cea517effc33aa5555e756234d039e75673f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
