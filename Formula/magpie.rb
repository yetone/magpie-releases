class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6004/magpie-cli-darwin-arm64"
      sha256 "700639385bed3f0d3a5bcfe310bd130f15b94fe5f34f3aef2069da88157176fe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6004/magpie-cli-darwin-amd64"
      sha256 "7418122d4640bd5663aa1aef530642245f728e73b3bae73f97d07b58c5fd809c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6004/magpie-cli-linux-arm64"
      sha256 "898f7f2bd974a97e76e6d8ac76fddbe6e95d288a685b36496e9e872ca2e19b19"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6004/magpie-cli-linux-amd64"
      sha256 "21e4bd643e83bae63fadc4560eb17a1c6cf0de3507827bcf288430d9a23181ab"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
