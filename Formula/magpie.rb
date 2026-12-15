class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6533/magpie-cli-darwin-arm64"
      sha256 "6a16094129904126d580b21e2000772cc378b2e24baaaafd8a374eba9683a8be"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6533/magpie-cli-darwin-amd64"
      sha256 "2e7f6f7f20027f706547d1bef1a6bdd78053f4ef5db830511b320e962848fa4a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6533/magpie-cli-linux-arm64"
      sha256 "55467c0ab58ea50d1dbe5bef02b92bae52398fda564a9c352cab445733c4dafd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6533/magpie-cli-linux-amd64"
      sha256 "d9a14ce4b7467be57afc13dd70661f3567e1536cb9d1b8e47024eec6d8e3cd87"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
