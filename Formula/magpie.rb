class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6936/magpie-cli-darwin-arm64"
      sha256 "c96c2a9c77e2c92c9228a3b1b45bdb9f2bc78c92bfeb74c962e8e810a2415082"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6936/magpie-cli-darwin-amd64"
      sha256 "659ac793cb2135676cfb31c3e635d7f68060bf5b3049a23650277ac77a754395"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6936/magpie-cli-linux-arm64"
      sha256 "60a93f4391e28878c5eb4ee3ada4ecf0a237a381cbc21c07f0981223e3aecc65"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6936/magpie-cli-linux-amd64"
      sha256 "005f5e956ec3a4f34b318899b50a28739cfff9b6d84ac9e0ee507dee79b6301b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
