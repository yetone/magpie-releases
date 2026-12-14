class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6482/magpie-cli-darwin-arm64"
      sha256 "71f77851703509e20867969dc62dc4d765f3a6e3272fa2f4f2057559cdad4b33"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6482/magpie-cli-darwin-amd64"
      sha256 "714b2d489ac537aae0ce8d7e54e1546931dbfe988c8dbd096538608f3cae5919"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6482/magpie-cli-linux-arm64"
      sha256 "d8966a53343b4b7e3257d4799c209958b4300390a446f2170dcb90578c657f50"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6482/magpie-cli-linux-amd64"
      sha256 "f6408fd22af08b178abf66a73eb3feddc94be5792b3e74dad09173234486d0a6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
