class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5695/magpie-cli-darwin-arm64"
      sha256 "c68f635f563c5e214b237df4d7e2fd4850d55d1592506aab3f1bf98b70353f70"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5695/magpie-cli-darwin-amd64"
      sha256 "9d3df334ee4c184cad017fc226c5e6ff35db0fa907e35ae3b12790263a6e77d9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5695/magpie-cli-linux-arm64"
      sha256 "cd67f909b6aaca4de3cd8a8e3b02ff680f8cbd2e38e0eb76a8a9a494d1b9a8c2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5695/magpie-cli-linux-amd64"
      sha256 "14308210e6ad583b9798c07f83dbfdacec15e7f8131df6e4cce24a5f431d3ab3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
