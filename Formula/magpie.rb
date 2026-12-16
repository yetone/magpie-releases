class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6625/magpie-cli-darwin-arm64"
      sha256 "6f1b94a304e27a8e7fa557d1b91bdc86807bd052e9d1cb1deccf4def260ddbd9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6625/magpie-cli-darwin-amd64"
      sha256 "5db993e82acc5d957042b406f0c86b46fa0512bcda58fe0e0a19c6bdaa4b2719"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6625/magpie-cli-linux-arm64"
      sha256 "6ccecc700a17c8ed7a43a55b7d4ba7fa1ded4fceebfd6afc6b684f97e2d829e5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6625/magpie-cli-linux-amd64"
      sha256 "ba5161e588ba3635211f1f25690e6705fd59d4d703df556dd7c22eccdd30d504"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
