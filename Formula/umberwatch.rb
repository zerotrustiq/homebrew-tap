class Umberwatch < Formula
  desc "Shows what AI desktop apps sent off your machine"
  homepage "https://github.com/zerotrustiq/umberwatch"
  version "0.1.2"
  license "PolyForm-Noncommercial-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/zerotrustiq/umberwatch/releases/download/v0.1.2/umberwatch-aarch64-apple-darwin"
      sha256 "76814e2fe55ccb64b0e6ee36c7b9d4de3558546612ba5cf046c7f0fd426c49a2"
    end
    on_intel do
      url "https://github.com/zerotrustiq/umberwatch/releases/download/v0.1.2/umberwatch-x86_64-apple-darwin"
      sha256 "4ac3effd5d30d7596c980081394b8cb83da3ee0b3e6fb20c2cdfd7b3927edcd9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/zerotrustiq/umberwatch/releases/download/v0.1.2/umberwatch-x86_64-unknown-linux-musl"
      sha256 "77416340152b98b62c0f13465765c7fcb6e14587c01172232e4d4387ce450131"
    end
  end

  def install
    bin.install Dir["umberwatch-*"].first => "umberwatch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/umberwatch --version")
  end
end
