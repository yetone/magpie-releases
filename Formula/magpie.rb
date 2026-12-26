class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7766/magpie-cli-darwin-arm64"
      sha256 "b3327ece531787900dfe525072726cfc615ede73228947615aebc1ebf9c8389e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7766/magpie-cli-darwin-amd64"
      sha256 "8eb546404a83f5ca76f7f23cddb9ccfbecf77b4c5509bb6e6326a893a50a8483"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7766/magpie-cli-linux-arm64"
      sha256 "a8741a314058868ebd3e936fe3da1dcff492d87a8078a51637a2519e8fcd61a2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7766/magpie-cli-linux-amd64"
      sha256 "5e45f779b07e59c4fbad4e269493b4b874238194161d0a0ae793c5566f5af160"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
