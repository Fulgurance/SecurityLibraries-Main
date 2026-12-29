class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr                                                  \
                                 --docdir=/usr/share/doc/#{versionName}                          \
                                 #{option(name: "Libunistring") ? "" : "--with-included-unistring"}    \
                                 --with-default-trust-store-pkcs11=\"pkcs11:\"",
                     path: inSourceBuildPath)
    end

    def build
        super

        runMakeCommand(path: inSourceBuildPath)
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       inSourceBuildPath)
    end

end
