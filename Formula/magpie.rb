class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7690/magpie-cli-darwin-arm64"
      sha256 "4e3539c23e4fadf1d678137f4377a50c818cb1003efd31c4218b30f0d074345d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7690/magpie-cli-darwin-amd64"
      sha256 "a4026279ec68c21e701293a90632934ebbd6ff738bef2c25b40668d15513223a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7690/magpie-cli-linux-arm64"
      sha256 "5763490f07b8a7490eb808b9dc7bbb2eaf9d8ac16ad83970931667980df9875f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7690/magpie-cli-linux-amd64"
      sha256 "763c2ac1f8dffbef1b12c49be5eaf6ba99e6e0ac51b9ec430da04f9259a03434"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
