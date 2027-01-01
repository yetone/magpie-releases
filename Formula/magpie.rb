class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8199/magpie-cli-darwin-arm64"
      sha256 "892d3e585cd068b873961ffb69cf8bb638c94e9674d94361521fb091bda29b56"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8199/magpie-cli-darwin-amd64"
      sha256 "396c15c096695489d27a2bb7c1c8c0279a2818c9aadda67b182365a96a122f31"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8199/magpie-cli-linux-arm64"
      sha256 "4e959fd10dcdd38320cf64d2650cc1a6b93ba276fbe2209d0191a3a6a51d182d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8199/magpie-cli-linux-amd64"
      sha256 "1ffe19205e6bc2892ee0bd3c217c576135868b119166527b3a933713910d269a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
