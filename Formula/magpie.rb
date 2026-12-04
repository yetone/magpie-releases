class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5683/magpie-cli-darwin-arm64"
      sha256 "ac2b9b8fc61928ef50b66cccbac58ed7dfcde580530b37480b2ddd2b1373e877"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5683/magpie-cli-darwin-amd64"
      sha256 "1478b0a8dc40bc4a58ba5fe7ecf65b3c733c8b4ebf0d15e6bf4581a71b6ad83a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5683/magpie-cli-linux-arm64"
      sha256 "d1679b0480e66335de1365869cc5f71e0c943f6ddb33e3ea0a1ca857640894aa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5683/magpie-cli-linux-amd64"
      sha256 "ec2fb40ef97f3996343ecc27dc019ddce65fbdc0896a9fc1099452dc40c29ed6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
