class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7449/magpie-cli-darwin-arm64"
      sha256 "859890b6790cd497c573510a548f104b83284889381dbcef50d20c45680e03e4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7449/magpie-cli-darwin-amd64"
      sha256 "b9cda09f385d108a9d04c6238677e490857499bd71f96b85a910ca2b86594aab"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7449/magpie-cli-linux-arm64"
      sha256 "cd32c35fe69c065668c631b9a2c355f9c0c59d24d245abb7edea0023914dfb43"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7449/magpie-cli-linux-amd64"
      sha256 "040ac6ea692f6827a02832c1ba92bb3ac2a4be001d42be5a1f12b624a92a5cdd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
