class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7332/magpie-cli-darwin-arm64"
      sha256 "8cbf73739830a7739e007fa13b60ca9935f3d7834ad5d56592ec12b9d7fcdf6a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7332/magpie-cli-darwin-amd64"
      sha256 "be9041c74be8b5c51720513619de8f5d8816702be6d5a01e0505940a56f0bfbc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7332/magpie-cli-linux-arm64"
      sha256 "2d14dae62f2af284ed23e3520cbe3c4547584bd64477f752a7645eded9a7a0d1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7332/magpie-cli-linux-amd64"
      sha256 "efc815c883feb08a7450a3232f7c437602a2051c694ec16fe76da9a092713e88"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
