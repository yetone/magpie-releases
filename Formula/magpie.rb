class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5850/magpie-cli-darwin-arm64"
      sha256 "9034b52069bc770883794ada207943a738afc8ff56b408e2ff8bfe9313b5d99f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5850/magpie-cli-darwin-amd64"
      sha256 "5bfaf3f50a4153bdb52dcee289af20ea38f4bb29ef496972b6df30b1ce4c1666"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5850/magpie-cli-linux-arm64"
      sha256 "9d8af5ceffd839eb542201b98e86b16698cd8dfd5dfff88ee70b7b1f0c4bbbaa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5850/magpie-cli-linux-amd64"
      sha256 "87455b90c9814bdb1a4a8862add4f8eeb152bf0dc96592c7228fedb75438af98"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
