class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6622/magpie-cli-darwin-arm64"
      sha256 "3d76c296c9853c1b951e2a60da94e327a782405e931d02634e61b61f07c1407a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6622/magpie-cli-darwin-amd64"
      sha256 "8105202c50310a19af7202f71cae01ce7e7747a2d98199d6e61eb74929ac0fda"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6622/magpie-cli-linux-arm64"
      sha256 "65d93e2b361362f8a4569f58b2ba55943a3cfead77a30ff8e73c1ef25a822331"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6622/magpie-cli-linux-amd64"
      sha256 "79e8e669d1148231c4b1cbf042223643a67afc9291206c50d05069f835bb83aa"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
