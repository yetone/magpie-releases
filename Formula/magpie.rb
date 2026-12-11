class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6181/magpie-cli-darwin-arm64"
      sha256 "db9fc5a8a9b9c45f4a16e0aae0d6613471d9d73e6883ad286ccfed2c9e4df9d5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6181/magpie-cli-darwin-amd64"
      sha256 "e2dca939551b4eb7b6dbd3bfaee54c303b56d08b875162a21db507e2169d4154"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6181/magpie-cli-linux-arm64"
      sha256 "9c2dc9b97a92e46391eac051fc6f544772b3d0d4342af70c905aebf22538f842"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6181/magpie-cli-linux-amd64"
      sha256 "5c759580962dd2320887c67db845c0e3b75efb6da617ec67513da0370ed018d9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
