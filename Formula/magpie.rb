class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7488/magpie-cli-darwin-arm64"
      sha256 "a88dd459ff1419e2496de9e4168a35e669126c6a8432ff53bc3cb477c32df1a3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7488/magpie-cli-darwin-amd64"
      sha256 "59da17373cb2704645ae9ce29ef04589dd0cef8c41db4273a2b7b8b9e2641400"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7488/magpie-cli-linux-arm64"
      sha256 "22e8c218899594c4e54e616c86b86e57c69eb64add18d8eee02598a5aba5141c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7488/magpie-cli-linux-amd64"
      sha256 "a0313b09ac10a686d1733283ca6da51b90f8c965e278dad91a93829e1107a74a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
