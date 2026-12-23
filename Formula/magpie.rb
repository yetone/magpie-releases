class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7305/magpie-cli-darwin-arm64"
      sha256 "73cd43bc1f67823f63349eefff2b9146e05efaf0ad3fc58cda212082c8bbae4c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7305/magpie-cli-darwin-amd64"
      sha256 "c69b7229b1dc7515a3e4b8de776d473dc01f0b60e74ff010da0cf6b9fb503c11"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7305/magpie-cli-linux-arm64"
      sha256 "47d131fab2397c346a55e7ad4e4fe8017b5a32c30d2e6ec3f2ecbb51971b6e89"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7305/magpie-cli-linux-amd64"
      sha256 "f5e0c5845cd31029cd7b9219caa951849900279bc47f68ec9ffb4bdc79cfa00a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
