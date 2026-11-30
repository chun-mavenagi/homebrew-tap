require "formula"
require_relative "../magi_download_strategy.rb"

class Magi < Formula
  homepage "https://docs.mavenagi.com"
  url "https://github.com/mavenagi/highlander/releases/download/magi-v2.14.1/magi-2.14.1-macos.tar.gz", :using => MagiDownloadStrategy
  sha256 "eebd77a63b88bcacaab84381bd142ea0b0d9d2ea427fe394074d81f11f43cb55"
  
  def install
    bin.install "magi"
  end
  
  test do
      system "#{bin}/magi --help"
  end
end
