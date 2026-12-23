class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7151/magpie-cli-darwin-arm64"
      sha256 "29ec1d7b4cd87ed19bc084188546387d2fd87f53f8c3d78dcca5b3238534a684"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7151/magpie-cli-darwin-amd64"
      sha256 "224ff09d4c31d4b0e6121adda5d5d9529dc21296f460cbf5689ec62d3184a300"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7151/magpie-cli-linux-arm64"
      sha256 "83bd066ec008f8d099bec0985f695045f4ea1aca893b9c0b36b0ed797d5e4786"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7151/magpie-cli-linux-amd64"
      sha256 "80b57be6e7c30842514e0e208672ce4ca1464a9c8d263f000e7b1baf3d15507a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
