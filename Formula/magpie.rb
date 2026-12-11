class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6202/magpie-cli-darwin-arm64"
      sha256 "23787cb4e535fe8bbbacd4f4bae85e97bbc9929ca9a302090c10bf2ce6e508cb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6202/magpie-cli-darwin-amd64"
      sha256 "b67c4fbe19f08d87c8cc103341b8221658699d16eba10f9d61e6c2eaca903874"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6202/magpie-cli-linux-arm64"
      sha256 "ebf170e1f71e286a8ba20eca8ffee4f21f4bd47354b5f42674aca0020a8cc489"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6202/magpie-cli-linux-amd64"
      sha256 "35ba65c26a96c03b3b043777aaef0bbbbb4a7341b64571895d20c9da6bae323f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
