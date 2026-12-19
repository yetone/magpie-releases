class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6740/magpie-cli-darwin-arm64"
      sha256 "c80eb90cd517b232bc05413fe15cf120d617ee864e34f0b5c0d2b3181485e8e2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6740/magpie-cli-darwin-amd64"
      sha256 "5e2be2929ed6500513bc682b3a233a0c1964c4286a1bd054d37f21439b69e2ff"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6740/magpie-cli-linux-arm64"
      sha256 "058caee2d52467e4414f83b8360ea4c3265d83dadd2faab70475ea24729d0f67"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6740/magpie-cli-linux-amd64"
      sha256 "1bd72a39fea94ec05d3881fd8336a8284bdc4e00397137d3e21570877bdf56a7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
