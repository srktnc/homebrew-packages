class Navgrid < Formula
  desc "Find routes on four-way grids in C99"
  homepage "https://github.com/srktnc/navgrid.h"
  url "https://github.com/srktnc/navgrid.h/releases/download/v0.1.0/navgrid.h", using: :nounzip
  version "0.1.0"
  sha256 "fad8d08daa9d382feb95299c5a1ad6499755980eb6146fa667c7e6762d4d0880"
  license "MIT"

  def install
    include.install "navgrid.h"
  end

  test do
    assert_path_exists include/"navgrid.h"
  end
end
