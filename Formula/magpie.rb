class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7252/magpie-cli-darwin-arm64"
      sha256 "70ea7282c5e7bf5fb995ce3a5f26d31dff555108c9201d1d28edadcc7787360e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7252/magpie-cli-darwin-amd64"
      sha256 "2b8296b92cd3382007c34e330c59a306ae40910db4e6ca006eada628639fcb84"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7252/magpie-cli-linux-arm64"
      sha256 "8361a4f52391d34c50ba00a90b56efc839da0c8ea120d7bd23e1f17bc4304744"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7252/magpie-cli-linux-amd64"
      sha256 "10ac79296e28163667bc21a9db256ff2fcba9f92d1b4dab86d5fbef7d0886d9e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
