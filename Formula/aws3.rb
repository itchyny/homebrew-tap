class Aws3 < Formula
  desc 'Fast command compatible with aws s3'
  homepage 'https://github.com/itchyny/aws3'
  version '0.5.1'

  if OS.mac?
    if Hardware::CPU.arm?
      url 'https://github.com/itchyny/aws3/releases/download/v0.5.1/aws3-v0.5.1-aarch64-apple-darwin.zip'
      sha256 '2036fefa71ee346ac60bd6a2a795300c847d2a8cb8c99e6242327dac7ca04657'
    elsif Hardware::CPU.intel?
      url 'https://github.com/itchyny/aws3/releases/download/v0.5.1/aws3-v0.5.1-x86_64-apple-darwin.zip'
      sha256 'ede7bc19fd2d4cbf467ff5b0b3fde0695309975b7ea962bd645ca2da9f557faf'
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url 'https://github.com/itchyny/aws3/releases/download/v0.5.1/aws3-v0.5.1-aarch64-unknown-linux-musl.zip'
      sha256 '6875d9cfc4a586b65a20580ea83eb7552b37368527de9095e73e58f4a4f9c801'
    elsif Hardware::CPU.intel?
      url 'https://github.com/itchyny/aws3/releases/download/v0.5.1/aws3-v0.5.1-x86_64-unknown-linux-musl.zip'
      sha256 'a71402582c418853eac3b0447aee18bbef67847094c44ad481b67f52ee0b2a3d'
    end
  end

  head do
    url 'https://github.com/itchyny/aws3.git', branch: 'main'
    depends_on 'rust' => :build
  end

  def install
    if build.head?
      system 'cargo', 'install', *std_cargo_args
      generate_completions_from_executable(bin/'aws3', 'completion')
    else
      bin.install 'aws3'
      bash_completion.install 'completions/aws3.bash' => 'aws3'
      zsh_completion.install 'completions/_aws3'
      fish_completion.install 'completions/aws3.fish'
    end
  end

  test do
    system "#{bin}/aws3", '--version'
  end
end
