class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5517/magpie-cli-darwin-arm64"
      sha256 "448db2f06be01f1166ed7bf8930cc597bd832fa3afe34671bfc02d32242b9d1e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5517/magpie-cli-darwin-amd64"
      sha256 "1f511a20d686a6c096b2237ba0582840ef434923da4da6c783d54493625f29be"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5517/magpie-cli-linux-arm64"
      sha256 "d01153f192fb4bb695a7e5f94de2eda0e7ad47ec0211a9f7f1e90d174a2f1f5e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5517/magpie-cli-linux-amd64"
      sha256 "67128a2730aef38846d8d4e115b64fec8c1ca27a978c740439f8bfd548f13429"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
