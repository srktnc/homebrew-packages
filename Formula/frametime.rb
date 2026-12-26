class Frametime < Formula
  desc "Track frame times and percentiles in C99"
  homepage "https://github.com/srktnc/frametime.h"
  url "https://github.com/srktnc/frametime.h/releases/download/v0.1.0/frametime.h", using: :nounzip
  version "0.1.0"
  sha256 "e4b4a37d1373a8c3894fcaa79642698d9f59951b7572b0ddf3238fb90caa6add"
  license "MIT"

  def install
    include.install "frametime.h"
  end

  test do
    assert_path_exists include/"frametime.h"
  end
end
