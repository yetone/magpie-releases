class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5808/magpie-cli-darwin-arm64"
      sha256 "dc400b81d87b4420b712dcbc84079e7ff698d07da83ef64101e8c1435b3439fc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5808/magpie-cli-darwin-amd64"
      sha256 "c3a62ba2625a4ea55f75de926982a389efb61048a67da70530845c100e018d8e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5808/magpie-cli-linux-arm64"
      sha256 "9593d3aef4edd0a168b55719ed604a572b69dd3cf1e7b26b74627885e14d3a5a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5808/magpie-cli-linux-amd64"
      sha256 "25e15dddde2aa7deddb0828bb010305e21b5aa748c9e74e5dac37724d899475c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
