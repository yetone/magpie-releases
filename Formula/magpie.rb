class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6927/magpie-cli-darwin-arm64"
      sha256 "c654fc0b58e1e8f6285de51ae742aef6c896868b7877f463219c7a523edebb04"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6927/magpie-cli-darwin-amd64"
      sha256 "7c353602199dedbaeeb3d410f0f680e31d9c72406bbc734eb8ffd975afc29827"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6927/magpie-cli-linux-arm64"
      sha256 "614741838c2d8557b4bf3c4094e7ed8bc7a76ec94739173d63c0755c06243af6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6927/magpie-cli-linux-amd64"
      sha256 "c59f1148ded5abea5a34fad6246c96991fad6c4c3045ebfd824ca8dc4dde7280"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
