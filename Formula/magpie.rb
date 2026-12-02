class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5444/magpie-cli-darwin-arm64"
      sha256 "cd7f7ee22588de5d165e71038f872a8f09b9cbcb7107e0adbb4664e1feb8fb3b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5444/magpie-cli-darwin-amd64"
      sha256 "fe8a62e2849ec7195e2f23e1ed8e8883aa4ffd77234ea1a8c3fa124ecd445052"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5444/magpie-cli-linux-arm64"
      sha256 "3ab677f1a830dda5c2b3362160ac8a393292849233f0d00bff1e8d9ec9c4acb6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5444/magpie-cli-linux-amd64"
      sha256 "65d9cee64955eeed47e30c6f7d610d44cbf74e8dd4e034d25d699646eb546fa8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
