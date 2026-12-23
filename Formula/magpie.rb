class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7283/magpie-cli-darwin-arm64"
      sha256 "bb02882d1245628de41c8da1e5bb7d9ce261ec2dbcdbde401a68f09bb5c8c642"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7283/magpie-cli-darwin-amd64"
      sha256 "90bf00a2c7256e3f1542360e0df683de25f0095930149ee24c0ad87fa58deeb8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7283/magpie-cli-linux-arm64"
      sha256 "8e41354bb7abb3e00f8e70609fc2b5ca322a423f0a30ba78ee1a7db781b1bfe4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7283/magpie-cli-linux-amd64"
      sha256 "a022e7e8070a42e41f3a3d64599b006e0299345358e87896ccc5c7f3edc016b7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
