class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5124/magpie-cli-darwin-arm64"
      sha256 "f660ccf2ba284262ec1f40955d6938a07fff40bec8b826d9ac1c344695875615"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5124/magpie-cli-darwin-amd64"
      sha256 "625b77ded92838f8b8ea8bc0f4ee8a265f6c96cfcc6df0b5795b5f104119e2c4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5124/magpie-cli-linux-arm64"
      sha256 "a903ce83e29981f788afe74ceef42ef525653ec78715f0444efbac650c3fd3c2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5124/magpie-cli-linux-amd64"
      sha256 "700aeeafa997e6fd81191fa4a9a4cdba2c0f87e8965352f3c398e9f3c5a771ff"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
