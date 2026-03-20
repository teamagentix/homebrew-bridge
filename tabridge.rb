class Tabridge < Formula
  desc "TeamAgentix Local Bridge - connects TeamAgentix to local LLMs on networked machines (Ollama, LM Studio)"
  homepage "https://teamagentix.com"
  version "1.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://bridge.teamagentix.ai/TAbridge-macos-arm64"
      sha256 "4fdc1e5726b0decfc94a4b897ee56069c7917840956975ca792442bf9044e007"
    else
      url "https://bridge.teamagentix.ai/TAbridge-macos-x64"
      sha256 "c48cf1f25aaa74a4738009c83b83422fd42d6e6940f14a4bcb4d13852dcaab3b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://bridge.teamagentix.ai/TAbridge-linux-arm64"
      sha256 "04da37fd374816c2c1a967a0d61c3d03c4654d2e7675a64e9413c3d57947038e"
    else
      url "https://bridge.teamagentix.ai/TAbridge-linux-x64"
      sha256 "04b82b6b84952b079b038e6b07561b7d61af4f325259da228810dfad3fcc5d31"
    end
  end

  def install
    bin.install Dir["TAbridge-*"].first => "tabridge"
  end

  test do
    assert_match "TeamAgentix", shell_output("#{bin}/tabridge --help 2>&1", 0)
  end
end
