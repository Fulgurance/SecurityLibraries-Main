class Target < ISM::Software

    def configure
        super

        runCmakeCommand(arguments:  "-DCMAKE_INSTALL_PREFIX=/usr                                \
                                    -DCMAKE_BUILD_TYPE=Release                                  \
                                    -DSBINDIR=/usr/bin                                          \
                                    -DLIBDIR=/usr/lib                                           \
                                    -DSYSCONFDIR=/etc                                           \
                                    -DLOCALSTATEDIR=/var                                        \
                                    #{sourcePath}",
                        path:       buildPath)
    end

    def build
        super

        runMakeCommand(path: buildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       buildPath)
    end

end
