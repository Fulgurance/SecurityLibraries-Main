class Target < ISM::Software

    def prepare
        super

        runAutoreconfCommand(   arguments:  "-fiv",
                                path:       buildPath)
    end

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr      \
                                 --without-python    \
                                 #{option(name: "Swig") ? "--with-python3" : "--without-python3"}",
                     path: buildPath)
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
