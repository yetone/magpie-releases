class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7759/magpie-cli-darwin-arm64"
      sha256 "a6302eb329ae7dcfd9f4e21830a764bc09d7abdd66d63fd377a649d28642f98f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7759/magpie-cli-darwin-amd64"
      sha256 "1233e49191a5a95544622ececdf13379e7426c777a6b53a2a36e866ab62adeec"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7759/magpie-cli-linux-arm64"
      sha256 "4777ff0c9654db241b6650b0274042658f8c5095de06d6eec30c4c3cdcd1b27e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7759/magpie-cli-linux-amd64"
      sha256 "57960617560c10368e64c44c446b6095291a08dcb5d922b09a4ce13097462d15"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
