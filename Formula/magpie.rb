class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5272/magpie-cli-darwin-arm64"
      sha256 "70869cb43b27a1408de59faae7f30e7d969a3c8210f8b93e7a3daaad190242b6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5272/magpie-cli-darwin-amd64"
      sha256 "03461bb2a7a95d359f589dd6c55ef929639fae7a605b7b77e160ff7017f4b323"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5272/magpie-cli-linux-arm64"
      sha256 "58b6d1e423831b5d6e9f1d436b2378d50740eea540c13cabfb46cd65c8c9b96e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5272/magpie-cli-linux-amd64"
      sha256 "a006a4361f5f64b91ab3c4cd8a2e78e74fd83a24273f216229006dd5d48661dc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
