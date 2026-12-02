class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5352/magpie-cli-darwin-arm64"
      sha256 "c9ffbe3a276a71bd0b59c6084873d579d6b76f9a00fd3638ef8a42b372fa704f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5352/magpie-cli-darwin-amd64"
      sha256 "63f6c439eed0cefce444987f2445346a5d803a8435da49a96b96f3e76079cc43"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5352/magpie-cli-linux-arm64"
      sha256 "be72c5fd65e519d453b4f80885f556e3e935b76d21f5d873d43065ce8490883a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5352/magpie-cli-linux-amd64"
      sha256 "b53176eb0cd7b009a6fb2b6d251eed39ef82c4efcbd80b5d624ea452ecf7a952"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
