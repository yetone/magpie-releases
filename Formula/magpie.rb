class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6689/magpie-cli-darwin-arm64"
      sha256 "48b5a4ac733cd658aa0fca1e5bbd39faac84837525d31a09d9b0058515b2cbd5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6689/magpie-cli-darwin-amd64"
      sha256 "4cc9bb6e80af2de63cac2b4d3149469481077ab5bd90537e35db099d24bc108a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6689/magpie-cli-linux-arm64"
      sha256 "0688044dfcc2afd0893490d922f44b3bdd6e28e6f027ce0cd3dd75908d705903"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6689/magpie-cli-linux-amd64"
      sha256 "9b8406b31c5f2189b13c9af6458ae585efb572b5589f38d39b3d6cbdce2ef4c4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
