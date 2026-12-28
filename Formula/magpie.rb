class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7910/magpie-cli-darwin-arm64"
      sha256 "8d4463d410b70f2e6f22627f22cf5ab8b8a466de6d78539dfa3c719b5a00f824"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7910/magpie-cli-darwin-amd64"
      sha256 "32afe545184ccd19ef77cf662cdb0d91e66101624a7f0fb27f0b42ddd2ad6666"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7910/magpie-cli-linux-arm64"
      sha256 "16410ecc675fcc5bbd9f1ea414f6221004ec0c59d03876e47de610fbaf51e4b7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7910/magpie-cli-linux-amd64"
      sha256 "c0494631f1abe97343ddb00ef0d2cda1197fb184f55111cd11aa1cade096eee7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
