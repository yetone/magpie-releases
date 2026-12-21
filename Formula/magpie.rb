class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7027/magpie-cli-darwin-arm64"
      sha256 "af4522c98174a8d715c2e5b90941d575243d94099b12591a4baa634572720b30"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7027/magpie-cli-darwin-amd64"
      sha256 "eed6d3e52c750365e75f75397b389c426165fd23b07b8931aa30f27398da5d6c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7027/magpie-cli-linux-arm64"
      sha256 "7af889a5978e13843e1eb129e7e0ea4d33402bf5bc6549a711acc4a0b0d8b88d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7027/magpie-cli-linux-amd64"
      sha256 "a6a933c61b150e7bc1d25ffc4354d6a1d1998e77469e8bb9811eb0b685d23d6a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
