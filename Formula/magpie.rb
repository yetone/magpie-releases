class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7935/magpie-cli-darwin-arm64"
      sha256 "1ef9f653c3219f1e5dbb71e77b3902d2d84e800519cb627cd5655aff24563052"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7935/magpie-cli-darwin-amd64"
      sha256 "831abd8b0b532c05c8492d0189f014adc0e61c47c8f8983d47d842cc20a168dd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7935/magpie-cli-linux-arm64"
      sha256 "3054dc0f6aa34008abe6f52e6ee8bd94a16b481d75326a0381fcfd1979e70c1e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7935/magpie-cli-linux-amd64"
      sha256 "6a64a34a4dbe5559ec6fcbb95d3874a1d607bc0fd85b9653309ff00a8b253a28"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
