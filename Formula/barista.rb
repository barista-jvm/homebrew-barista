class Barista < Formula
    desc "Shell-native Java version manager"
    homepage "https://github.com/barista-jvm/barista"                                                                                                  
    url "https://github.com/barista-jvm/barista/archive/refs/tags/v0.0.1.tar.gz"
    sha256 "5ac05b0f5246857be51860a1dc2286119893e99c1c1cb35931926ddd2785b019"                                                                                                                
    license "MIT"                                                                                                                                      
                                                                                                                                                       
    def install                                                                                                                                        
      bin.install "bin/barista"
      prefix.install "execs"
      prefix.install "completions"                                                                                                                     
      prefix.install "distributions"
      prefix.install "version.txt"                                                                                                                     
    end           
                                                                                                                                                       
    def caveats   
      <<~EOS
        Add barista to your shell by adding to ~/.zshrc or ~/.bashrc:                                                                                  
          eval "$(barista setup -)"                                                                                                                    
                                                                                                                                                       
        For fish, add to ~/.config/fish/config.fish:                                                                                                   
          barista setup fish | source
      EOS                                                                                                                                              
    end           

    test do
      assert_match "barista", shell_output("#{bin}/barista --version")
    end                                                                                                                                                

    def caveats
      <<~EOS
        Add barista to your shell by adding to ~/.zshrc or ~/.bashrc:
          eval "$(barista setup -)"

        For fish, add to ~/.config/fish/config.fish:
          barista setup fish | source
      EOS
    end

    test do
      assert_match "barista", shell_output("#{bin}/barista --version")
    end
  end