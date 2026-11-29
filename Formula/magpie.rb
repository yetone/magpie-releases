class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5106/magpie-cli-darwin-arm64"
      sha256 "13921a255be371a601f724352ceceaa61448778e406c016dbaf0134cb58214fe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5106/magpie-cli-darwin-amd64"
      sha256 "615bc70c048bc7020080d181eea08b17e5fd94e1d1052023ccae373dec1b5407"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5106/magpie-cli-linux-arm64"
      sha256 "5247872a15fb95c998f13b8814d2dc2afe065185b3369927b8620b2642d7a8b5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5106/magpie-cli-linux-amd64"
      sha256 "49163bd348d62aaacad2a9a173d311b39e06e9fd359f694756b64c2dd8066ed5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
