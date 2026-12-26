class Scopeprofiler < Formula
  desc "Record nested C++17 profiling scopes"
  homepage "https://github.com/srktnc/scopeprofiler"
  url "https://github.com/srktnc/scopeprofiler/releases/download/v0.1.0/scopeprofiler.hpp", using: :nounzip
  version "0.1.0"
  sha256 "2b1478157dc13cc51ba8c9061971fddf758302deed48418af87137f277fec6ab"
  license "MIT"

  def install
    include.install "scopeprofiler.hpp"
  end

  test do
    assert_path_exists include/"scopeprofiler.hpp"
  end
end
