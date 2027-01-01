class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8221/magpie-cli-darwin-arm64"
      sha256 "f58561c671d79b98421187ffd702243b92483dfe3151097eabc9222f8cd3d7c6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8221/magpie-cli-darwin-amd64"
      sha256 "c301ac77cce5655299ce618a5d8f49e429b700f555156923225372071dde56ae"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8221/magpie-cli-linux-arm64"
      sha256 "4dfdfcbe4f3a888cb7b8c649ac121a8a3aa2278978e3d964ffc177c13c7235b5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8221/magpie-cli-linux-amd64"
      sha256 "b0821bff312f3ff283227a4dc66d0be2c81f72e302b4d76d0d81576d7a6c67a3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
