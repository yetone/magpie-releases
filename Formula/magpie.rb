class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5097/magpie-cli-darwin-arm64"
      sha256 "d3bab617b788f93c7763a7e44eb60a534c3fecb1949ba9461380da1663767fb0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5097/magpie-cli-darwin-amd64"
      sha256 "e7cd5ec6538af964751f53046165ed9130bb15aa341eed60ba740f63eabe4c5b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5097/magpie-cli-linux-arm64"
      sha256 "7307f1651f4fccea6e39065c9fe11bc20f9c8d9276496adfd370b93d1d54f17e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5097/magpie-cli-linux-amd64"
      sha256 "d26464676f65e69ef2238a86420bcd44eaf37d2ebe2219be46d5f44d3842aa5a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
