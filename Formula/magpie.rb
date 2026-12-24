class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7349/magpie-cli-darwin-arm64"
      sha256 "682ebb58ef0a138ace78f06e258087d974a454695b7e77a1e4fab67d05d95014"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7349/magpie-cli-darwin-amd64"
      sha256 "aa021e229fea4619b14b4f49a0a3073d19e6df182d85b226e800b227a4de6ba9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7349/magpie-cli-linux-arm64"
      sha256 "4c83e44e8ccccc947a2c2a7f2a43b5bb29dd8771d14d62aef134a95b6727a817"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7349/magpie-cli-linux-amd64"
      sha256 "a0288e4270e8e277ccda592bc5e652238f72791024b277205d5d9a0ff1189df1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
