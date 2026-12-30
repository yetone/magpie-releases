class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8049/magpie-cli-darwin-arm64"
      sha256 "4b1d5991b950aaea9ba63d872c6ba1664191ee6dd19826f02704c815a2480312"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8049/magpie-cli-darwin-amd64"
      sha256 "bc6b972ac6879dd47a49b479616366a4b30b98f8c1565a6787ee1dc0c7aa41ca"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8049/magpie-cli-linux-arm64"
      sha256 "d1706aa2dac9122e61062c5d0e68d6505abb09629f8a82d78ca800add07b96df"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8049/magpie-cli-linux-amd64"
      sha256 "6cbb9b4488def8affecfb0481a354394a6e729b79dfa65eb714f1f6e9e39ad8e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
