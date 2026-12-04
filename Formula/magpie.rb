class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5592/magpie-cli-darwin-arm64"
      sha256 "a334a479774930cc7367a97fb3ecab96bffb6822c7fae6ccb2ba2823dfda8d63"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5592/magpie-cli-darwin-amd64"
      sha256 "d340f8b5e19077e876b0bcadf3f792053c15542a32be0d2e6a870d1703dc4bf1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5592/magpie-cli-linux-arm64"
      sha256 "95e0a1e0c8a8f3807089ba59b08becee0b4e7b7a63b69ce2a79e07543a75abbf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5592/magpie-cli-linux-amd64"
      sha256 "0ac2bd603b5ce54cea40db275cb4f01ced1463cc74c0f2c936e40ed6d0ed13c3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
