class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8269/magpie-cli-darwin-arm64"
      sha256 "0bbd252c0d1fb42f519b09376822745c7ebf6c02219e1eca6f0331b95ce2bddb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8269/magpie-cli-darwin-amd64"
      sha256 "e2626daba48d42106c0b66a76a14d14b80012a84265eb1276603be6d1f423909"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8269/magpie-cli-linux-arm64"
      sha256 "4e1eadfd026407a87c2f1c29492ac49e9c4bb319d6a2ef3a2b2333697648236b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8269/magpie-cli-linux-amd64"
      sha256 "8ed83b842c3bfd50d4249b3ec9ff2335467f836d1542fedbaf152906befce61b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
