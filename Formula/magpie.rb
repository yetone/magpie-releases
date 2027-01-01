class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8223/magpie-cli-darwin-arm64"
      sha256 "3327bf61d0e642ae26ffa553ada37510c7efaad2acf537e047ac843b0aa494c4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8223/magpie-cli-darwin-amd64"
      sha256 "12a579c228e2c8c2e1f1ec8445041ddbdf8f8b23ece9c6dce227129eb714f1f0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8223/magpie-cli-linux-arm64"
      sha256 "fbc2f5eb8d24368353d7edcea2c8666141985bd97363aeb655dff6ccd2994c95"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8223/magpie-cli-linux-amd64"
      sha256 "3843709e4732492eb2267b260ddd5db4f656e8409438b1c54c5673d61d9e202b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
