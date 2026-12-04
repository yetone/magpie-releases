class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5670/magpie-cli-darwin-arm64"
      sha256 "996235f6be721f5563afe11a9d17134c11514e4018409cebe4214c40774150ce"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5670/magpie-cli-darwin-amd64"
      sha256 "9b1efcd9bbb9198547d02e8913891845e6934d14fc274bdeb1d30491cd113578"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5670/magpie-cli-linux-arm64"
      sha256 "5385b1d84a545ce775aa2033e1e3d427e5a3dd128bb893a2c83eb5e345a77bae"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5670/magpie-cli-linux-amd64"
      sha256 "ffd8679023412ff660a8971bd1f23d02e7aa53a173dcf6310a6c2602888a1ae8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
