class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6446/magpie-cli-darwin-arm64"
      sha256 "7e4344fe1278b6c5673a1930efebfe748afe4e873f3a6b30f6583f46941a7517"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6446/magpie-cli-darwin-amd64"
      sha256 "723c93503d86b7589d13e609dace9799fe69ecbec68f72528f619f9cf0cd609a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6446/magpie-cli-linux-arm64"
      sha256 "81a49b648e9b8fd39e40f9733874e0c7f3fd362c98e0cb935b8ee718be53c079"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6446/magpie-cli-linux-amd64"
      sha256 "14a4d8e522f35d5f6d7558902046b441f91ce9977c354f6cbc35d5e973d61799"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
