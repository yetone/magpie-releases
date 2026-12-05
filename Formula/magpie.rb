class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5762/magpie-cli-darwin-arm64"
      sha256 "9c7b418a092d907638886a2191bdbcfbb4693262046574c2a04924d77674091b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5762/magpie-cli-darwin-amd64"
      sha256 "bc96c106e9dd8746129a395dd7040b279049dcf8a68f104275a2adb91ee7a46c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5762/magpie-cli-linux-arm64"
      sha256 "90c27e44d373feb1033ebd21db5c2e61342ad837af55d9d5d5120600995cabf4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5762/magpie-cli-linux-amd64"
      sha256 "ffc1c7216ffd61d3b68fe2245c75b50c69e8314dc611bfce4ad8b3d63a39a9c6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
