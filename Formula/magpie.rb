class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8258/magpie-cli-darwin-arm64"
      sha256 "a34fcd06e55fd1aa12430244bd6eaa4ddb1b09414e83da50d6d45576ee7c9a16"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8258/magpie-cli-darwin-amd64"
      sha256 "ea6401a10eaa03a07d1b8730f36d7b8dd158a299a4c2fe6ce89088e5003eaa03"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8258/magpie-cli-linux-arm64"
      sha256 "444a455fbaa0c3a6770daf80d17ceb61d785a9ff3cafe31d5648814993531b73"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8258/magpie-cli-linux-amd64"
      sha256 "3b34f19b15561dff40eaaf822bc19c8f705ee65d3853306d700eb9ccb873c5a1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
