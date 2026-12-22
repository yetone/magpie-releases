class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7061/magpie-cli-darwin-arm64"
      sha256 "47840c0f1ffe816c0c34c449f955c1947341ed82f96f038222f81225c60c4abe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7061/magpie-cli-darwin-amd64"
      sha256 "84e175e53733d3c23d980398c76db367606ba718b6e7d5889ed077ce258674f6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7061/magpie-cli-linux-arm64"
      sha256 "0f51bbbd7f3d80f446ffb5d53dd643ffe0219db28364de006fc4f347619a7758"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7061/magpie-cli-linux-amd64"
      sha256 "6388fdd2d0556a9972e6573ebd0574671153429b5facb619f7ec9637eaafa46d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
