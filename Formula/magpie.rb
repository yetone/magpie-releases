class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7902/magpie-cli-darwin-arm64"
      sha256 "4d09c88cc79f1921d046f7b90d2c525c0d5acd5c0f3df34a4d04d014fe135a53"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7902/magpie-cli-darwin-amd64"
      sha256 "b7d9c2544d7207a825f2e49e47efef40874b5857495353dd6b7af13d47eb2711"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7902/magpie-cli-linux-arm64"
      sha256 "721484ccfdb893fe1965b33ce85b0563b7e292bec0d62a3aa77c0702883f3cb1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7902/magpie-cli-linux-amd64"
      sha256 "1d5be9f852078b733908ad74414b59a1ebbf0ee798d4e8808d63606eb1cfea23"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
