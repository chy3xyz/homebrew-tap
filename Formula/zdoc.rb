class Zdoc < Formula
  desc "Documentation website generator for a folder of Markdown"
  homepage "https://github.com/chy3xyz/zdoc"
  license "MIT"

  livecheck do
    url "https://github.com/chy3xyz/zdoc"
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/chy3xyz/zdoc/releases/download/v0.17.1/aarch64-macos.zip"
      sha256 "1db4b8d617df5d79eb4068895f1ec2be881d7894164019ffe13336abe6bbca1c"
    end
    on_intel do
      url "https://github.com/chy3xyz/zdoc/releases/download/v0.17.1/x86_64-macos.zip"
      sha256 "cac4379c663938174d5bd6a92eedb599ec0d128378a956a4b3f1c549116b8044"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chy3xyz/zdoc/releases/download/v0.17.1/aarch64-linux-musl.tar.xz"
      sha256 "a828239e395529f70ee2687e156731442cd9dbebf00c6bbd75d8c098718f94bd"
    end
    on_intel do
      url "https://github.com/chy3xyz/zdoc/releases/download/v0.17.1/x86_64-linux-musl.tar.xz"
      sha256 "90334fb087259d6e0deb078f93103ae73b760b0dee351e1a0bd5d06ee2ddcaa4"
    end
  end

  def install
    bin.install "zdoc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zdoc --version")
  end
end
