class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr                  \
                                 --enable-hashes=strong,glibc    \
                                 --enable-obsolete-api=no        \
                                 --disable-static                \
                                 --disable-failure-tokens",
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
