class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7312/magpie-cli-darwin-arm64"
      sha256 "71c2f66614487dc9c01812ef320656e3dbd8311a67eacf454df48d3ba5a4153d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7312/magpie-cli-darwin-amd64"
      sha256 "36f3eb3b1386688882b4410faa5595aa9ce1d3b464631f1800b4e129c5f66e77"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7312/magpie-cli-linux-arm64"
      sha256 "f37d5bcba74d5af266e7efe14f19e69285e42acb9db5c998fee478b574f7556b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7312/magpie-cli-linux-amd64"
      sha256 "55a8e053772ba53acef181d2cf49c2cea08bb714b3ab8743ae39fa8998c76ac0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
