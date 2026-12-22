class Target < ISM::Software

    def configure
        super

        runPythonCommand(   arguments:  "configure.py --prefix=/usr",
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
