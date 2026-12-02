class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5442/magpie-cli-darwin-arm64"
      sha256 "5bf95a764319eba4086db3fb6e0bca91d5d620ab4b75250d367985eedaf84b4c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5442/magpie-cli-darwin-amd64"
      sha256 "e0d1d79481d9982c673a8bfca2e58e160c0b01b004684db60f0e2b056b1d7f88"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5442/magpie-cli-linux-arm64"
      sha256 "a69f8eb2c952df5b2e9df69288b5d67164d2f93d42ff1fa375e79e66a15ca943"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5442/magpie-cli-linux-amd64"
      sha256 "7b44c54ec0b981f6db1c116e816043a3dd7ed2d33850a1ad4ffa5903e3e3f5f4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
