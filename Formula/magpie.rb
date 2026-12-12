class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6290/magpie-cli-darwin-arm64"
      sha256 "f1ccfc1917f429ccad6445af26b5cb46cdbee76f47dbf695e963519cbd627198"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6290/magpie-cli-darwin-amd64"
      sha256 "a49a809d90ef5409dde50dd6986011a502ad2e138817769b0104ac5ca05ca72c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6290/magpie-cli-linux-arm64"
      sha256 "8c2a18256e08f65d04c7eaff7d8f156e477a4c53aa46998f43e7173fdd380ebd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6290/magpie-cli-linux-amd64"
      sha256 "2b326d326f9489ca4705e87e10a108bfbd4f5419b00dc5e832d82b0beba7460b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
