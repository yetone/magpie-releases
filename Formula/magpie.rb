class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5867/magpie-cli-darwin-arm64"
      sha256 "65a34efaffff6cb8d1e36b81e548292e6aa819351a38f1b622899d6505cdbee3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5867/magpie-cli-darwin-amd64"
      sha256 "3456be922fbf4eee1d4d28911ca11eed7ddd175eaf7e5c116931a918cfc450e1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5867/magpie-cli-linux-arm64"
      sha256 "37456e822d6ffa6d1611c999ca75e3b8d089bc21a99888de475824bcb846b9eb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5867/magpie-cli-linux-amd64"
      sha256 "03f6effec4a192a3b9c08e3c8be1ec0a89bfa618cb87c915ae4fc8240f6cd9b7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
