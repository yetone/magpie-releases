class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8139/magpie-cli-darwin-arm64"
      sha256 "692cb215b81ae2adbe826de3bdbe48d74e8b08ebff0c1ad6bd3e32041fc18a15"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8139/magpie-cli-darwin-amd64"
      sha256 "6e7539810f64b5c6e129ede7de94abd6351bf853055ba2b3ea4e440d966d866b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8139/magpie-cli-linux-arm64"
      sha256 "97db8a75485a085118b3f54787409f11a1369994aa68bb81e21acc39b65904a3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8139/magpie-cli-linux-amd64"
      sha256 "4bb9d218c5cfa38167b7c6eb1ff49fdf2dcb03b49867ecdb775ed0d1a6c8d415"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
