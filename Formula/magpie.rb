class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7476/magpie-cli-darwin-arm64"
      sha256 "773b25ca87af776a36c3777108a11b3bfdae48952e961ae83d1442ac6023305d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7476/magpie-cli-darwin-amd64"
      sha256 "42694800945a85bd26600dacaee519fe79647c1f3d0c713b9cbd368eca3dfeb1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7476/magpie-cli-linux-arm64"
      sha256 "29508a9484e18f89b4925d8a66ecf73bb20ace3325c8bd0b2ece838781d65b4a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7476/magpie-cli-linux-amd64"
      sha256 "f693d4b30ab0ceea9b271e437edc2b29d8723a23f7ca8c01cb9d7582ac4fdcf9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
