class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6710/magpie-cli-darwin-arm64"
      sha256 "0193b45c00954191bc5adad53d57e826319e208add0322eb2cbc484d9a53560e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6710/magpie-cli-darwin-amd64"
      sha256 "ec193d65548223533ca92b8d80144fd48b2310513e63c734a0f6135ecff07ad6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6710/magpie-cli-linux-arm64"
      sha256 "024e3334cd1b0932087255a30a3dbe253d154c911040c6090caa1ff8f223a0bf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6710/magpie-cli-linux-amd64"
      sha256 "228c6837b64b16693a9cd939ed7bf8057bff2ee1ed674a7b713d12d08485df96"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
