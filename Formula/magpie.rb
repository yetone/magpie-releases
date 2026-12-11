class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6197/magpie-cli-darwin-arm64"
      sha256 "cb518bfa29387cb2a5a18e3cf1fd602b1324553b7e00ed54be6d3d2c6748b862"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6197/magpie-cli-darwin-amd64"
      sha256 "cdca8cf95142b45681465c458b2fadbacff28b4a8069f5ea4a534400cc90c4e0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6197/magpie-cli-linux-arm64"
      sha256 "7a86fb972105d2c554437a0c34168a044ba555e8a67169772894f52acc3a700a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6197/magpie-cli-linux-amd64"
      sha256 "fda946ce80eee73dac4e6a4c1ee7ed92530bad471853db272e04dde95f48c1a8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
