class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7776/magpie-cli-darwin-arm64"
      sha256 "e10a6384acbbfcd1504e04a5f0f8a672b7dd0f7d813662b42a835a5616050022"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7776/magpie-cli-darwin-amd64"
      sha256 "82175c62091ff2d5891d54106a36e7fb8560d7d1791dc872a2990da37da6c7e3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7776/magpie-cli-linux-arm64"
      sha256 "c5131605a8eaa4498435f01b5d6d201cfad89dfc6e51e923bdd420e9c6826b08"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7776/magpie-cli-linux-amd64"
      sha256 "7d9ac5f074b61cf88af23b587fca87e237f4c9a0d94f1a34771a5f54494fd1a8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
