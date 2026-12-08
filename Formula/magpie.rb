class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5921/magpie-cli-darwin-arm64"
      sha256 "3ede2588ef3e055cedb7cdb5d1fa1deaaf47fe8989c5be8bd52b09f7f06f8688"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5921/magpie-cli-darwin-amd64"
      sha256 "39e4806be6f0c0f863fb8a0aae20e22db837ed4f7fc97e1774d6e75e3dfc60e3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5921/magpie-cli-linux-arm64"
      sha256 "b6e47f580cd16bd482758896142811b53b0bbf5f9828df96632dbdbf159a7860"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5921/magpie-cli-linux-amd64"
      sha256 "7d206be5e7bc1e4f249985f846f121ef5294b2acfb48e7dc6d9e378f4aeeeb9c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
