class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7591/magpie-cli-darwin-arm64"
      sha256 "60bd4c355af1266bc5afbd1b990738dff9d12485f14e2fa6cfbea62f3a1da581"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7591/magpie-cli-darwin-amd64"
      sha256 "4bfd4a0d049c1dd3e9fb685095b0c4c1a40a5092fa225b7829c79d382da9c7bb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7591/magpie-cli-linux-arm64"
      sha256 "dd943b83184f405dc9024de219e89ef3ad017a14862bc3dd231b29292a2247a6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7591/magpie-cli-linux-amd64"
      sha256 "60046ecfd0cec05efd28de2328aa5984ec52ca1c1922d9efa30e5733e5f97fac"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
