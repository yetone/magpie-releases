class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5458/magpie-cli-darwin-arm64"
      sha256 "6897a3323285e659e1d8eaf3ddb041b3a03956fffb8e2309203679e8abcafcff"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5458/magpie-cli-darwin-amd64"
      sha256 "fe39b7492808a781b8a55aea0dba9eca0d6932dc37453c6ccbb3d11a741077f8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5458/magpie-cli-linux-arm64"
      sha256 "2895dd2061e78b4c41627fc3219d7b02d5e645df80d23cf2d719097a54889003"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5458/magpie-cli-linux-amd64"
      sha256 "2917d2270880e22a42b847d9ca561745aabece2568386ac769849986676e2e2e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
