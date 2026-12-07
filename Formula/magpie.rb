class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5864/magpie-cli-darwin-arm64"
      sha256 "f914c437b1fd30db4e32f8dfa4c134c1094846646ebde526a2705c9b9367eadf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5864/magpie-cli-darwin-amd64"
      sha256 "a33de7add8bd226e15a34409ef25e44b9218b5ac622d99cc00f86cb1d0719423"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5864/magpie-cli-linux-arm64"
      sha256 "14c454d96b7b2257c7d94f8eeff6cce60b3cb916abbba20444a00e8ae7ca6c1f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5864/magpie-cli-linux-amd64"
      sha256 "83f081100bceb4c273cd1dfc3bed017bbd05ea7f6b8db7d2388e04f901b678bf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
