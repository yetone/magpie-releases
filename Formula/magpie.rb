class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5728/magpie-cli-darwin-arm64"
      sha256 "e34b6f79cf5d02013229f5b64fcd62491aec460828a3fe36372aa5def6c1f7e0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5728/magpie-cli-darwin-amd64"
      sha256 "51254cea2b901d4bb31383cd09d84d3fff40953cf1581feb058bf0cbfd2fd4b2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5728/magpie-cli-linux-arm64"
      sha256 "5e993e181662e5e03ec7e3965fc4787bf75221418bf9e3cb4e9f73f1713ca96a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5728/magpie-cli-linux-amd64"
      sha256 "227ed32edff24f3e76fd991aaafc088acd4f28a43dadccc2a8a6426998a5bd99"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
