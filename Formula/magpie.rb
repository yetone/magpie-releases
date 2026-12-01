class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5241/magpie-cli-darwin-arm64"
      sha256 "f7e82a2ec2f7b7b06c6bb6372f182d238755959617321cc72b5a5df5ac748ab6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5241/magpie-cli-darwin-amd64"
      sha256 "6d6887e5c5d214b7d0a68e94196752247f2ecb4e30495fa52e60378583eab769"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5241/magpie-cli-linux-arm64"
      sha256 "f675cae54a6e7025af7b5309cf92d2959a2d673167ee4c9bfffafb2e700ff7e3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5241/magpie-cli-linux-amd64"
      sha256 "f8f139b8362c5690986d6dd4bf23f9e356869a4ba1f108feadea3588f007ef89"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
