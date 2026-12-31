class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8176/magpie-cli-darwin-arm64"
      sha256 "a05184cbee828077186fbc5d9aa1496063fc1480c1f55b89883d3658fe388949"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8176/magpie-cli-darwin-amd64"
      sha256 "a15c33c38a876cf717949bd7b400da1a4fa7b67a55f54c9d72e53b19a81e972c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8176/magpie-cli-linux-arm64"
      sha256 "30315339c446e0dbbefe963efa28f1ae2c02242bc22ed69168cea68442b5c56e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8176/magpie-cli-linux-amd64"
      sha256 "3f79566a52977dad041f8717efd95a0a80c95102a34478c455598fa93cc82360"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
