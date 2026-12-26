class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7751/magpie-cli-darwin-arm64"
      sha256 "873e7c1eee429021af56b82e615eef88e31a059b63d048f967a2638e578b1240"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7751/magpie-cli-darwin-amd64"
      sha256 "8dd9bc9a7d8d96aa39cc41d50ec0966ed1ef1b09a6869ceef1f9383d5dfb3196"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7751/magpie-cli-linux-arm64"
      sha256 "ca001906bc6c9da87a3465c47bf85279426647641eddbcfd25310765460fb161"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7751/magpie-cli-linux-amd64"
      sha256 "e82fa7d5970e506919e6b8f0c56960e0060e40b2f79221c08e7d1ccf6273fc85"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
