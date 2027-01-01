class Umberwatch < Formula
  desc "Shows what AI desktop apps sent off your machine"
  homepage "https://github.com/zerotrustiq/umberwatch"
  version "0.1.1"
  license "PolyForm-Noncommercial-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/zerotrustiq/umberwatch/releases/download/v0.1.1/umberwatch-aarch64-apple-darwin"
      sha256 "bd868b4c2df4ef44c150b3f0848c1735327e954d3cab2aaae9730bad6d43df9c"
    end
    on_intel do
      url "https://github.com/zerotrustiq/umberwatch/releases/download/v0.1.1/umberwatch-x86_64-apple-darwin"
      sha256 "35b55365c83ced8e4b5d3150b3cd04989939e516758fe89c54f3e805e713d377"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/zerotrustiq/umberwatch/releases/download/v0.1.1/umberwatch-x86_64-unknown-linux-musl"
      sha256 "06a58c7f44893489bab1a3eed1590ff94190109c9212cb4c01bb56db1474ef5d"
    end
  end

  def install
    bin.install Dir["umberwatch-*"].first => "umberwatch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/umberwatch --version")
  end
end
