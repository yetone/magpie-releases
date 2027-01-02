class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8262/magpie-cli-darwin-arm64"
      sha256 "a94e68465f6b3e6d42acb86f5b99bd568ced0e30dd2bf3c1acb68d3a44ba1bd3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8262/magpie-cli-darwin-amd64"
      sha256 "cf5bb0430489cc8a00311f403eb8c0691e19c8fcfcd2cf50f36ce82fad56f192"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8262/magpie-cli-linux-arm64"
      sha256 "f07b99ea53bcbc1df1c8113cd2590f41a4695cc8e9ac1b1111c9b564adedeca9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8262/magpie-cli-linux-amd64"
      sha256 "511b6164c6f0f3dcf543609d8907df3b4b6135f6020c012b74855364333d33bf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
