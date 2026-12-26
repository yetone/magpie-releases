class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7717/magpie-cli-darwin-arm64"
      sha256 "4df3330b18eea6572232318eb14e626d2c6b5233643ebef2710e8b0671716fbc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7717/magpie-cli-darwin-amd64"
      sha256 "2065c83336c349151689eb022bbf0cb6fd363eeacc0903fd2d18c2cefddc0f8b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7717/magpie-cli-linux-arm64"
      sha256 "ee6dc93bcd875ce321dcd2c2f671b178c6b070355d5e864b3bd24da5110d0f6f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7717/magpie-cli-linux-amd64"
      sha256 "f22c3359a8c207434c9db80865207dda70f22ddb47b58dbaf19e1fb6303f252c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
