class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5948/magpie-cli-darwin-arm64"
      sha256 "385caa19baa2833198433197595aeaa297fde5348114f44a9233f3c7fe0ab6f9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5948/magpie-cli-darwin-amd64"
      sha256 "ce638dad0ec25b87b0a9aed6825526b8eb7e330ffcdb23baa75f811bf06f3f36"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5948/magpie-cli-linux-arm64"
      sha256 "06def0f7eca8691198f3abf2a835b44c94b3cbcddbbf1a3aeac46f9b9dc56fdf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5948/magpie-cli-linux-amd64"
      sha256 "5585cd33203d6739b6f76192300d8e1430f00249c9a82264ab8e38e850b17635"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
