class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6548/magpie-cli-darwin-arm64"
      sha256 "90d294f84c83f3181cacafabe399bf6f7fbb1725d3d6e6ea64374df81a701a4c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6548/magpie-cli-darwin-amd64"
      sha256 "3cfa09b9f8af3e0e61fb40150c8402c1addadbe9b15fc3c7afeb1df3bbe0a65a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6548/magpie-cli-linux-arm64"
      sha256 "ce8610f682207cc943445ac49401572ff7192ac2a03d287456c1478d61e04f62"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6548/magpie-cli-linux-amd64"
      sha256 "b56f254fa6ce50e66770cc4c82d56e39ec9810dffd79220b76d1c731c892b110"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
