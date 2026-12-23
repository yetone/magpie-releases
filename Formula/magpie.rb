class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7210/magpie-cli-darwin-arm64"
      sha256 "43e296d3c9f39e2cbda65377ccb1cf821a40a1df3621fa299a1848a23762117f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7210/magpie-cli-darwin-amd64"
      sha256 "07b9ea53d19aa4654fd7697e2c68ddac7bf44608e4398e4f9ec25872ae0d9038"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7210/magpie-cli-linux-arm64"
      sha256 "6206d0ffc11178faae64e33f62a54dfe60bd44c014e822c28d4da48a49169a14"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7210/magpie-cli-linux-amd64"
      sha256 "c77efae1fb10f1398d4c9bc90fad81aeb1497da0258f7155d204035e611f9742"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
