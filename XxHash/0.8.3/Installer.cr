class Target < ISM::Software

    def build
        super

        runMakeCommand( arguments:  "PREFIX=/usr",
                    path: buildPath)
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "PREFIX=/usr    \
                                DESTDIR=#{stagedPath} install",
                    path:       buildPath)
    end

end
