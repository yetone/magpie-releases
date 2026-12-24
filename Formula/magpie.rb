class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7355/magpie-cli-darwin-arm64"
      sha256 "55d01ddadf1b53a4f56bcef12546d35f3e1b9da103a719b8840ae55a1ef41784"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7355/magpie-cli-darwin-amd64"
      sha256 "0e1a8bfd669c87f51627a6a2f0d15d2218e9394cf44986ebe32e691396f4c317"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7355/magpie-cli-linux-arm64"
      sha256 "fe1da80debe435807940fbe0b7fab7aead75b2f3ce67718445d569df1acbed37"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7355/magpie-cli-linux-amd64"
      sha256 "59ea79bcdd4f2d923a9b3ace90c84770e284ededbfdf96d686ed4eb9a5f616c8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
