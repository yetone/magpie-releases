class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6070/magpie-cli-darwin-arm64"
      sha256 "415f634582e1ceefb68c16da0917c4fd9128bd420083a1c50e85f46b36218f94"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6070/magpie-cli-darwin-amd64"
      sha256 "7600c29388cd31fbce2d74223f6503c1fbcc0f65caa4ae0b72d96460d4568997"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6070/magpie-cli-linux-arm64"
      sha256 "c265cb3b034c9afc8533066b34b7f619132b73bbe36fb866778f6d34b7cfceba"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6070/magpie-cli-linux-amd64"
      sha256 "8c41edb974a23393a9feced108e6d88ed55a3d2632aa3339b4b3642a1cce70c1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
