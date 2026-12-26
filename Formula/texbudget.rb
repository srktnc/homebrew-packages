class Texbudget < Formula
  desc "Estimate packed GPU texture sizes in C++17"
  homepage "https://github.com/srktnc/texbudget"
  url "https://github.com/srktnc/texbudget/releases/download/v0.1.0/texbudget.hpp", using: :nounzip
  version "0.1.0"
  sha256 "2211a31684b5aa33451cb3d1c77eeb94dc02c2d8c2a2d9d016be9a1f8e5b90b9"
  license "MIT"

  def install
    (include/"texbudget").install "texbudget.hpp"
  end

  test do
    assert_path_exists include/"texbudget"/"texbudget.hpp"
  end
end
