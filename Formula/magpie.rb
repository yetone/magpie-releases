class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5853/magpie-cli-darwin-arm64"
      sha256 "48cfc22514af6aba1c708a4fdd4df48a1cdf69de322b3af34a9411d0494f4327"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5853/magpie-cli-darwin-amd64"
      sha256 "f0c407a1dd15d7394e02ccd68843f978f19b00291074f625cfa1656b08671d66"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5853/magpie-cli-linux-arm64"
      sha256 "0092a306e39f3edac353486eac5fbf55d1f9b5f9c271215ddb7e1e7291e8a4e3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5853/magpie-cli-linux-amd64"
      sha256 "f49005755c1c2dbcd8d7de31b9d0233fe31de98f8ad4f08eb0d90b5d0875dece"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
