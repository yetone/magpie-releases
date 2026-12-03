class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5464/magpie-cli-darwin-arm64"
      sha256 "3e8a6fbf28db60d8de6c901e9530702597f7bcd1f42ce671ef6f16b45ee1c216"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5464/magpie-cli-darwin-amd64"
      sha256 "5a83100b361c21290cd95d72de6ef71020a45b6345c174a04d7b2c5af5bee720"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5464/magpie-cli-linux-arm64"
      sha256 "59d2322911a410b31a675d3d7f7b56f7733aed514d3cedbb6c46a495728f1a93"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5464/magpie-cli-linux-amd64"
      sha256 "467d6ca2469d24f6e9233f11545beb69013415f46975dd0fc0a784aab097c7f9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
