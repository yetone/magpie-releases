class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5833/magpie-cli-darwin-arm64"
      sha256 "64adf606f66316f4620664e7f51f08722c6d44b928bae23d04c471402b04a0bb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5833/magpie-cli-darwin-amd64"
      sha256 "ba2074e60ad3eed9d7a47dec74150d37d2cddfbf1dc1071630fe6772d4155bd1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5833/magpie-cli-linux-arm64"
      sha256 "9b05ccf56247357dfdc06aa413b87d409b32a1d98ed73b596b46577e8d41995e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5833/magpie-cli-linux-amd64"
      sha256 "e3ffb6a981ea6ffa354f2d27fb7f6442b51dbb1494ded566f84776dbaa754629"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
