class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6566/magpie-cli-darwin-arm64"
      sha256 "a753b399ae7e7946b76cb54a9381da0677a548db95a5432e49b577294c342fd4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6566/magpie-cli-darwin-amd64"
      sha256 "4c7a9b807e8fb98a3adde617201eca1140b9b944479fce4c528b0c21aeb3bba1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6566/magpie-cli-linux-arm64"
      sha256 "55794c970b8b1e4678918970990d442de96a6e3c6bdc4887028a5cd6c4da7d80"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6566/magpie-cli-linux-amd64"
      sha256 "0554d85225daa2171ee07ab235e161ae056e1858b46903f097e1f381caf3aee4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
