class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5269/magpie-cli-darwin-arm64"
      sha256 "742d61ee38102583f4290bd2c1f4aa04cd62efc0bbb775804713e395a4b89168"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5269/magpie-cli-darwin-amd64"
      sha256 "2f8301fc50a9a5d3bc451047c11366ef6693b8f2ea6e084458046745c273a25b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5269/magpie-cli-linux-arm64"
      sha256 "762d8689d413fb0118df327788a399bac3f60a7ce573b9323f3bf3c0719e66af"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5269/magpie-cli-linux-amd64"
      sha256 "5a3ba718177c391f36154746213210ee94b75aead7407ba14530e4447bad33b0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
