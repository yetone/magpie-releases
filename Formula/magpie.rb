class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6463/magpie-cli-darwin-arm64"
      sha256 "4b39cb6948f4bc408d1f3e536e9b614fa12e57b54c0c7cffdd7c1a20d2777bc7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6463/magpie-cli-darwin-amd64"
      sha256 "3905ec5f3a0884d694c8d084755ff5d0a613448bf3861364de847635b7a334ec"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6463/magpie-cli-linux-arm64"
      sha256 "098bf3867530585f8688f8ed5174d23647b84f9c0d15539b549ab50bd8b52938"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6463/magpie-cli-linux-amd64"
      sha256 "3bfffbf76e6f7a211d1a63ccbed947bbaa15c35435949454fb782ae3dc7066c3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
