class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6611/magpie-cli-darwin-arm64"
      sha256 "597177e9b9f833763ad3169fa432901f19e1ae42b28c7e5cae4a82a2ea906a14"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6611/magpie-cli-darwin-amd64"
      sha256 "fc47572e6eb03924e7ddc82daa95aefe016a00565901582b101b9b680fbda75a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6611/magpie-cli-linux-arm64"
      sha256 "79b980f976bbc2f7cdb3e09fcd1f629a3aaaa3fced4f1b74d7e1ef4bd08f9fce"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6611/magpie-cli-linux-amd64"
      sha256 "a4dab87e594215c8075d4ea6734bfb823d25e4521e229b17f17ee26a00a2261e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
