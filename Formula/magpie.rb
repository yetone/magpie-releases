class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5644/magpie-cli-darwin-arm64"
      sha256 "f64750fd4a428b656a4089da4ac3aabe6cc9522f6b333172749fe671544937a4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5644/magpie-cli-darwin-amd64"
      sha256 "320a07d687df494302187eac7d1273ca47b708c5132112e7a04d1e5f2bc574c2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5644/magpie-cli-linux-arm64"
      sha256 "ca30ba8dcce956b25fa11afbc4b83e31119228a0db5dde1988b6bb118280b3c3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5644/magpie-cli-linux-amd64"
      sha256 "98ad55a3fbbdaa78902a3b8ed9fb1940906034253f32a0f4550144060ebc09b6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
