class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7725/magpie-cli-darwin-arm64"
      sha256 "7318b64208e15d0ee2b376643de641b48199d541978b47ee12bb2b0cd94c40e9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7725/magpie-cli-darwin-amd64"
      sha256 "04558dc4353d5add9b0c8486867e0c3652649e258360bd7af8386cd9eb48ce8f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7725/magpie-cli-linux-arm64"
      sha256 "63724c17dceae4db7222a2028553978224e6edce009898509174c2a3bd1f99a8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7725/magpie-cli-linux-amd64"
      sha256 "4615b3e6265db36c4ba7f51f059a72b278175b0c39fda2140cdd669232155254"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
