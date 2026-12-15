class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6572/magpie-cli-darwin-arm64"
      sha256 "d8e5ba064ffa19f7ac6f7b99909e2cd7144af9bb82e572ae74ebaf699af4fd16"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6572/magpie-cli-darwin-amd64"
      sha256 "90d45dbe5577af12fc34c912fa0e66499ca7f63b67cdfdb2ad6eed0619b7ba20"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6572/magpie-cli-linux-arm64"
      sha256 "147641fbaa8add32781382719eb67ad3977c86957d414551b3b800b49baea4d6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6572/magpie-cli-linux-amd64"
      sha256 "b5d2706b08db7acd6d6a6763bbffc3df46a28579ab4a94ce5153a360133fe33c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
