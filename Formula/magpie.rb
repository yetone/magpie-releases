class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7987/magpie-cli-darwin-arm64"
      sha256 "8dfd12ab0375cb03f3b35a260fb475f138df52ae3211ea65683b1e9fcb8f4b60"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7987/magpie-cli-darwin-amd64"
      sha256 "2fe3a6725b3c58435084eaa26edfcc9a09b95311d95301aded6e318f0056af2c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7987/magpie-cli-linux-arm64"
      sha256 "d414ba423a341f10a2178f26ccdbe768cbf4aebf9b6dced2859ada9c941f3bbd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7987/magpie-cli-linux-amd64"
      sha256 "dd7e08c1436e43ef93c97a9e94a7c16eba2de245377adef78c0c34e132a1257e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
