class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5068/magpie-cli-darwin-arm64"
      sha256 "212db4a4321305588a85aa620070d77536850cbc89a68d0b339ae688843291c0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5068/magpie-cli-darwin-amd64"
      sha256 "8db66eda8991793ab11a0afad3ef3c8da0c0ff6331cb9068c4057a1b3f761578"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5068/magpie-cli-linux-arm64"
      sha256 "5d5dd280783b47f25441203d3e092cdfe97732caebe4b3223a8aa0554ce61645"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5068/magpie-cli-linux-amd64"
      sha256 "e39d7b878dea7ebcc37c875ca4d4d7947c4aa2e54867a238cedae990d8a8c06b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
