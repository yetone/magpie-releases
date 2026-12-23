class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7175/magpie-cli-darwin-arm64"
      sha256 "2e7d0682b22306c282c1594420e5eef09c558aa80203b69e85d5a45215dc30a6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7175/magpie-cli-darwin-amd64"
      sha256 "63f4de11f3b91c8a8dd24f2ebf12cf6e743544d2a0fd191c6f62ae7cbdb6dd74"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7175/magpie-cli-linux-arm64"
      sha256 "4cef4c10ef0e2861e640b77ae803eb42ac943895a1462a769eb4f3c4c940a585"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7175/magpie-cli-linux-amd64"
      sha256 "414de97808e1b16171e4190fb9c6acb82aaa0e273a092af3c350997673aadd4b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
