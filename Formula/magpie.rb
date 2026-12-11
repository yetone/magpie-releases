class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6216/magpie-cli-darwin-arm64"
      sha256 "79f48f3160979a07809ebb26822ba69269eae90e779668db24f9e49aebd2131d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6216/magpie-cli-darwin-amd64"
      sha256 "eb6172ded8c537e226b4cf7f43486b0c8bf8d2dfba9593da648bcbbeb76c312d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6216/magpie-cli-linux-arm64"
      sha256 "40eb05a2eee28512fa218a32ac0ea8b4bdda65ef1e3e66fee2c75efc7f50a43e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6216/magpie-cli-linux-amd64"
      sha256 "cd05f19f94318dbbe7a43d4ec57a0ef8015a5f4035867409eab3a43bdbe65722"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
