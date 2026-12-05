class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5707/magpie-cli-darwin-arm64"
      sha256 "4cff41f62364dd34eb8f7b5001733becaa19f32a5daacdfc4cf015f2eae485f7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5707/magpie-cli-darwin-amd64"
      sha256 "de4ef5253e6d50e6de4e6499a2c9c591817489ea528aafe2b3b21866f3dc7f6a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5707/magpie-cli-linux-arm64"
      sha256 "39a7a3cd91ff58fa1a2eabaface9a7e1c15962170b3c593382c9a6f3c66e9fb0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5707/magpie-cli-linux-amd64"
      sha256 "718fd2c1ab1f880fc110421585de6e39a661971b9d6aed43730ccea3cc2009b3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
