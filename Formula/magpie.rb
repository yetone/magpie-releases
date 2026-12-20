class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6909/magpie-cli-darwin-arm64"
      sha256 "aae9f4d4cb057038fd490403fd2bb9779853d7673ba8a846987e80fbeae73433"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6909/magpie-cli-darwin-amd64"
      sha256 "76774967d0c871da2f1acd5abfc49f00ca2d6cf793386540249cac3d7a5beab7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6909/magpie-cli-linux-arm64"
      sha256 "42acc9906d9d2afc52fda1706f2bb310c4e71da8117b9d7ace36410d967640ea"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6909/magpie-cli-linux-amd64"
      sha256 "928061d0efc682cb6ccb758d0622c1ced225191c344cbea5b74ebfd83feca845"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
