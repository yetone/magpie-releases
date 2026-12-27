class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7838/magpie-cli-darwin-arm64"
      sha256 "a9a1dd0d33a08865ba5efd99e0bc6f66c92718e832f9cc92d97f2e08e04d6a50"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7838/magpie-cli-darwin-amd64"
      sha256 "2dc86634cee894ed3eeddbb4bf0d1adbe16d218a4d70484a1ac1c653574e4015"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7838/magpie-cli-linux-arm64"
      sha256 "6fd3bd2111b35c749fa317dca33c2a0dfe5414719386ed66a19405fe560d302d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7838/magpie-cli-linux-amd64"
      sha256 "5841c8602dba1002ef52a3a325f382532843247253839cc4311ef36c1fc053ee"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
