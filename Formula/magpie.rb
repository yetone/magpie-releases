class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7429/magpie-cli-darwin-arm64"
      sha256 "0acef009d9a5f23e2faf2b66030813b23e5df6a8fb8c1cce68573c6aab042477"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7429/magpie-cli-darwin-amd64"
      sha256 "a8cdf95458179b5ef5c3c68b364bc0322c2871b4a04080c475282a0e71c9fbe6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7429/magpie-cli-linux-arm64"
      sha256 "6b95b48902ad4d1a9a23edd5daeae64014e912ca024dca0dc541ab14c101b97c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7429/magpie-cli-linux-amd64"
      sha256 "d428335e0951108ffacf275a4428a779caa5741bedfba36b1dafbfce0ebc0324"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
