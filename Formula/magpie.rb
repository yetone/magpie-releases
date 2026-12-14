class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6447/magpie-cli-darwin-arm64"
      sha256 "0f830cbf6413becf290af6289aa4670bf184cf7665d7472b1996b84fa5171fc5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6447/magpie-cli-darwin-amd64"
      sha256 "fdf29d4239b46468bf41c357f861c0ef46ab9c79bc342d148b5cf0226cafa59a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6447/magpie-cli-linux-arm64"
      sha256 "126e015552054d76b6b0ae7ca9bbecbb5664da90ec89932ad366a1b84991f098"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6447/magpie-cli-linux-amd64"
      sha256 "b44b08be9bfcc54276068627dd441bdcfb76adb091a79f5c4599ce6c7899907c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
