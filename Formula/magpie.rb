class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6066/magpie-cli-darwin-arm64"
      sha256 "cfa88ae73c0271576b16d69d4b35b0d2a5dc36a6ee3f8f28116a2ef21e74b6b0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6066/magpie-cli-darwin-amd64"
      sha256 "a866f572ded70aa0627bc8be5eda822edc4ad6b211b0ba2e8f7bd56e585c1b57"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6066/magpie-cli-linux-arm64"
      sha256 "ad4892a614363180c467e08c2ff17c54365f9af0c31b150ed22e2a7002f074c0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6066/magpie-cli-linux-amd64"
      sha256 "18e77d66a76304b07aa670ed0089e3b5760103a55dbc0631547f7bfe4e85ed4c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
