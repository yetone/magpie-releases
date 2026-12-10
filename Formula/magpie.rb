class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6155/magpie-cli-darwin-arm64"
      sha256 "103ec37dc7961c75eb8daf1b3231e13387b2e1911ab7da9cb72467b17ea032fe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6155/magpie-cli-darwin-amd64"
      sha256 "6840d8f6e23e1ad9525d5a0f7c71eee42e599134962e986e8cbc252f9acd5d28"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6155/magpie-cli-linux-arm64"
      sha256 "0e0c998daae6a125fd4385d73a03fa7335f6b34bc73815fb3f760448e26327b8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6155/magpie-cli-linux-amd64"
      sha256 "8333cdd7dc913b110dc26fa360901f9e28956cf5cd0bba6f72dce63358e2a20e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
