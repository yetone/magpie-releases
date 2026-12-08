class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5940/magpie-cli-darwin-arm64"
      sha256 "3e6dd08c9073099ad6882734ea8b0d14158635016467c00590047806aa180fc1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5940/magpie-cli-darwin-amd64"
      sha256 "2ea52eff46d651228a64bfcb94d06a39f889a81c7419b2befef803e2b69820dc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5940/magpie-cli-linux-arm64"
      sha256 "d5af91dfd0431ddb9e03e1a92dd44f959de9d26d094842903cd815c44fb7b2d4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5940/magpie-cli-linux-amd64"
      sha256 "fabe0c73111de4d0a1705a4f0e8b735939c5d813c12753ce245e7b35f87f2a01"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
