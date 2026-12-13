class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6425/magpie-cli-darwin-arm64"
      sha256 "eaebe36094c2afa2845a08912890bfff0da24eedb027b97df56d8c68e681e2cd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6425/magpie-cli-darwin-amd64"
      sha256 "c8034c570a401c088d271f0f6f72c3d4d84b6a9b07d1dded2172d96ea8e18637"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6425/magpie-cli-linux-arm64"
      sha256 "b8e9a94697c880b09d20acd7a14d17412b32564e470ee656f6abe3d2a3f48d96"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6425/magpie-cli-linux-amd64"
      sha256 "449b403736d568b44b1ae04887fc27e402dfee1209f9e3e0e5cd022c1aebde5f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
