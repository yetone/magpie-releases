class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5572/magpie-cli-darwin-arm64"
      sha256 "b073ccd9cbe8f64ba680b8dcbd11cf41f4c83c898f96bdbcf86d51d1e851fd8b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5572/magpie-cli-darwin-amd64"
      sha256 "1bae2d31bd3667a01550b8341de9364d04c679a71ffa3be77f051caa870c10a6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5572/magpie-cli-linux-arm64"
      sha256 "2bdffd1afce0925a39880c2d810ed7e80ad47e56742a71350abef2c641c813ac"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5572/magpie-cli-linux-amd64"
      sha256 "a2ba89cde37dc08cd2cd65d52fbed11c08d17072bc57dd2d8dda6a0cdfca5471"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
