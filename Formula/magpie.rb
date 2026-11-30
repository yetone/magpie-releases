class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5204/magpie-cli-darwin-arm64"
      sha256 "0302e1e76ddedf5f046b9dfb7f08ab8609bf797d04d372ac53cc37b6f89c6811"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5204/magpie-cli-darwin-amd64"
      sha256 "c4573bec3a8395097bc89851eb3d688b5b388593fcd48ed011952c88d9e57cc2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5204/magpie-cli-linux-arm64"
      sha256 "23cf511efaf7cafd4c6e0a61402cc249cc6435885b9eccce8890aafdc2560326"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5204/magpie-cli-linux-amd64"
      sha256 "a1ccd4c687c55b039c05a0ab56b4cf0420aa87e814cf5a3bcc8d3c793f661948"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
