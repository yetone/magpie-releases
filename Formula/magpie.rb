class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5597/magpie-cli-darwin-arm64"
      sha256 "1523af13ee65757e1c75023a4632a24101adce03b35179a20245b1538c35208b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5597/magpie-cli-darwin-amd64"
      sha256 "eec330f1b2a71c8c397137282652cee907952fb1dc3c4debf743783c66098e61"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5597/magpie-cli-linux-arm64"
      sha256 "5c83ad1ddfee444c798e999649e7da36f4fcfa91e067a5b9ec01b8c8a6c78771"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5597/magpie-cli-linux-amd64"
      sha256 "bfdc1c5d7f2b6d6346f37d5ec126f73ff10335bf9797a94f2dd89f8853fe3914"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
