class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5801/magpie-cli-darwin-arm64"
      sha256 "f9f431068e98446ea4ce15a61ec99b0c2097c4f993692512463cb40bdefe1c71"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5801/magpie-cli-darwin-amd64"
      sha256 "3d6e77b7bcf9257c2e62e49dfbcb18beed7ea79f100e72a3d638af358752651c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5801/magpie-cli-linux-arm64"
      sha256 "f526ec61da55d83c5ed6559202fded6355f0132dd5ba371d871105735e11e595"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5801/magpie-cli-linux-amd64"
      sha256 "738adfa6df54cd171f8f08df957bde127c3272ee172637e6d757dbaaa64f8fa0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
