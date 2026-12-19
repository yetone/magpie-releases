class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6788/magpie-cli-darwin-arm64"
      sha256 "a0767291a25b9b5e5f18564410ed259e87b7898c158795df4b1b642519a0a421"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6788/magpie-cli-darwin-amd64"
      sha256 "6f34478e6f864279865d18db9896dc99ffa15d51f1771cac17826e98fa186068"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6788/magpie-cli-linux-arm64"
      sha256 "043105e823691d97c95ca266ddc401b305e4654b456e1330b6453977657196b1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6788/magpie-cli-linux-amd64"
      sha256 "c24ab1a2a5268829fc599f45c04447d09b4f2d3143ec1133527f4f95abf06451"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
