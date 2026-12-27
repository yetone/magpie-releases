class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7822/magpie-cli-darwin-arm64"
      sha256 "d232389435d9a84c13e9f5b9617404e40faf7b2ece143becf6ef43854bc16031"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7822/magpie-cli-darwin-amd64"
      sha256 "2f2a60acf98f1dd7fa96251eaf01a79a8441b364f45a36f71120b9783e3e1903"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7822/magpie-cli-linux-arm64"
      sha256 "85c9431685b0e9cba4b6691dc623c18082e24414ca7b94479ea961e3d4e65a67"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7822/magpie-cli-linux-amd64"
      sha256 "718926a9b4d0a643a18e72e1b8db72aaff91aa929b3845c6727145e8544bb678"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
