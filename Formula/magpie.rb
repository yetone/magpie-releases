class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6671/magpie-cli-darwin-arm64"
      sha256 "fe9e0e2a427b8368e70c95ccd5805d6e394a44221cbe414ce19b8dc61e29f511"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6671/magpie-cli-darwin-amd64"
      sha256 "92aa5997954695f6fcd62e8dff57db5632d370df671e78a914e528389f9df7a4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6671/magpie-cli-linux-arm64"
      sha256 "fdbee6164a00235079be99a9752079e392b3011c0dc4163bbba7e6f51e91a457"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6671/magpie-cli-linux-amd64"
      sha256 "7438ee61b9ebc20bc0bd33fdf7f6b13ac314d0ac4c335a1fee5dce409c3fbd28"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
