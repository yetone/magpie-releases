class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5757/magpie-cli-darwin-arm64"
      sha256 "935ab9f818c700ad7d674b7128d411bd0a1713b66ef35f5b894c532027f7984a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5757/magpie-cli-darwin-amd64"
      sha256 "0fd7a9d184c3d385a1ae6cd98f7d06480ef6de1a17584885daee399bdb593a85"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5757/magpie-cli-linux-arm64"
      sha256 "edf6d915a3025489c39093f5323913e13f0d1cc60a227664cf8d0921ee9c3b59"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5757/magpie-cli-linux-amd64"
      sha256 "788a767e21def79e6deb34a9cac697fe5a12620d134d16e22efcbdd73d892bcd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
