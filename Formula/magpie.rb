class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5502/magpie-cli-darwin-arm64"
      sha256 "29f9dd107c0f337df3e7110cc1d9e7e50e9ffaef4fed3e214bf30916ad20d2df"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5502/magpie-cli-darwin-amd64"
      sha256 "37010838c27cbc8fb2367a5feabe17f0c7681105b15de6dc90a0e3d0ae7c78ea"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5502/magpie-cli-linux-arm64"
      sha256 "50849c8f2b9962c616d34d0f5d2cad800dc2aa5ee5370297f0c36effbfa42fb7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5502/magpie-cli-linux-amd64"
      sha256 "857f199e4e0d9fdac76fa7ebe4d28d150355d963cfff4e198588e63085e161cc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
