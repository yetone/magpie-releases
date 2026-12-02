class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5365/magpie-cli-darwin-arm64"
      sha256 "057c3a439b43be53a3f91f106b0ee8ff3e2045b4e0d7fdc3967cc1c1a94130fd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5365/magpie-cli-darwin-amd64"
      sha256 "566d7b47de3fd780bc50b03359f4bec8b996bfbf2d85f17a268a1b9897e91610"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5365/magpie-cli-linux-arm64"
      sha256 "62f9b56eb75207aa9a772e45f4e6f8f715515164e2dead3b951a1ea698c4b2f0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5365/magpie-cli-linux-amd64"
      sha256 "8c2b6e1f0049b6fbfb8da08cc730f798aa8a3a9f44584255a226e6e2aa7c2f8d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
