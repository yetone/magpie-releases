class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5406/magpie-cli-darwin-arm64"
      sha256 "66facb77fc995eaaec668a721df28492ab555ae64bd78d05c275bacc83c148b8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5406/magpie-cli-darwin-amd64"
      sha256 "d7ea72bcad6fe23faaf8ce4a334e80dfe02b8b8321c3144c0ee3f51cdc98f1a5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5406/magpie-cli-linux-arm64"
      sha256 "f6d7985f14d35ed14f7e18594ffde81fa475e83b01a2acc939ed641beab87334"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5406/magpie-cli-linux-amd64"
      sha256 "a7b3a8aaab09e499d39886c3cee77dfeedd6c7aabb0c3e8111228d0eff882d37"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
