class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5887/magpie-cli-darwin-arm64"
      sha256 "3a556a2db673359ac174d37c1f9e6c01a005252d04986c4661e3781abdc30e3c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5887/magpie-cli-darwin-amd64"
      sha256 "fd9322d17d7a7f9c72e22151128ebceccf1646a018ed4041dc59be2ba2350b80"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5887/magpie-cli-linux-arm64"
      sha256 "80f1ae80e5b501d8faed06d8368f05c5fc55e2806a3f64ec941e325945e3de54"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5887/magpie-cli-linux-amd64"
      sha256 "697a4c81cac6722c2db1e84a92ce190d1e45e20df3b701dd3a7779f8ce272fc6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
