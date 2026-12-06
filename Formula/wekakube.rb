class Wekakube < Formula
  desc "CLI tool for managing Weka Kubernetes resources"
  homepage "https://github.com/weka/wekakube"
  version "1.21.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://weka.github.io/wekakube/releases/wekakube_1.21.4_darwin_arm64.tar.gz"
      sha256 "4c0cc04646f346cef3a27079d56c7946dcf30500e8c7e4bba19d907022d18d10"
    end
    on_intel do
      url "https://weka.github.io/wekakube/releases/wekakube_1.21.4_darwin_amd64.tar.gz"
      sha256 "783eebb1db55d8ee1e838489fd6c15f8a8157fb4ccea51175f363c5abb69ad3c"
    end
  end

  def install
    bin.install "wekakube"
  end

  test do
    system "#{bin}/wekakube", "--version"
  end
end
