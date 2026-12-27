class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7886/magpie-cli-darwin-arm64"
      sha256 "6d8f53a59c828095175acc608436e48debbee6ab23626e8be951c5d2a6202bf7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7886/magpie-cli-darwin-amd64"
      sha256 "99ec637a76be0e1f7e62012c70c82e865828578353867193ce4cb0b0660bd95a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7886/magpie-cli-linux-arm64"
      sha256 "07b9970bef2bf2d0c7591dfa438829eebe76fd1070dcdbd3b5d8de3823bdf4e6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7886/magpie-cli-linux-amd64"
      sha256 "0f3f11325e56bcb473e25adb99b62d0f383dcffb3b68d4d6d9cb788c7f38fd48"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
