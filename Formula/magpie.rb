class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5465/magpie-cli-darwin-arm64"
      sha256 "263661e5d48cc87195527c71ba12b7367401aaff8132006ff3fc60d91e8746b0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5465/magpie-cli-darwin-amd64"
      sha256 "e5f86de8822234913933acee853b46c47a9526d77521c0f2b04b7904d8dc31c5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5465/magpie-cli-linux-arm64"
      sha256 "cd8eba585ee2221c112b8b70a44c1dd94025490248d7eba82a13ec79e716d30a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5465/magpie-cli-linux-amd64"
      sha256 "358b89e6b3a7b5ac4c4a8bd7cdb083e5aea8367e74dd1943b193eae9576aea1c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
