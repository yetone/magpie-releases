class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5953/magpie-cli-darwin-arm64"
      sha256 "02f8b8f425e971df15ad3688a56327f3b11d99f55d8c19270525646a83f04a79"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5953/magpie-cli-darwin-amd64"
      sha256 "4b4544f100980ba74ad27ecfd80e3bd37a2f3de5216b9c422efc2e0fabf9925a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5953/magpie-cli-linux-arm64"
      sha256 "ab5cf6f93dae82d69d836d6d7f724a69a5a3ae0f62a190c097e34546447e93f0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5953/magpie-cli-linux-amd64"
      sha256 "4ec6b9fe407e98c8be5329db0ef456bc8e5c14e957f3647d89854ac1fb1f3e42"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
