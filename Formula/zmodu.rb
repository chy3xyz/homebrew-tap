class Zmodu < Formula
  desc "Compile-time modular application framework and runtime for Zig (CLI)"
  homepage "https://github.com/chy3xyz/zmodu"
  version "0.43.23"
  license "MIT"

  livecheck do
    url "https://github.com/chy3xyz/zmodu"
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/chy3xyz/zmodu/releases/download/v#{version}/zmodu-#{version}-aarch64-macos.tar.gz"
      sha256 "e6d11f4c98495ceba5a909712a469a252e7d5c4988d39dcd472889a260c7efaf"
    end
    on_intel do
      url "https://github.com/chy3xyz/zmodu/releases/download/v#{version}/zmodu-#{version}-x86_64-macos.tar.gz"
      sha256 "1151efc80a973e36b4d1b48dba821c57fa2f45edfb505d5f90f49187c3caa132"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chy3xyz/zmodu/releases/download/v#{version}/zmodu-#{version}-aarch64-linux.tar.gz"
      sha256 "a7f1448252e32ecc607f1382e1fccb92eb4579537b62061ba24c6df1f87821c9"
    end
    on_intel do
      url "https://github.com/chy3xyz/zmodu/releases/download/v#{version}/zmodu-#{version}-x86_64-linux.tar.gz"
      sha256 "3067401aab21efb213b4e151e4066bf4f64a5499fe2a11fc6219df942b5eba55"
    end
  end

  def install
    bin.install "zmodu"
  end

  test do
    # `zmodu --version` logs to stderr; capture both streams.
    assert_match version.to_s, shell_output("#{bin}/zmodu --version 2>&1")
    assert_match "Usage", shell_output("#{bin}/zmodu 2>&1")
  end
end
