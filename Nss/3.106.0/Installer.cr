class Target < ISM::Software

   def build
        super

        runMakeCommand(arguments:   "BUILD_OPT=1                                            \
                                NSPR_INCLUDE_DIR=/usr/include/nspr                      \
                                USE_SYSTEM_ZLIB=1                                       \
                                ZLIB_LIBS=-lz                                           \
                                NSS_ENABLE_WERROR=0                                     \
                                USE_64=#{architecture(architecture: "x86_64") ? "1" : "0"}            \
                                NSS_USE_SYSTEM_SQLITE=#{option(name: "Sqlite") ? "1" : "0"}   \
                                NSS_DISABLE_GTESTS=1",
                path:           buildPath)
    end
    
    def prepareInstallation
        super

        createDirectory(path: "#{stagedPath}/usr/lib/pkgconfig")
        createDirectory(path: "#{stagedPath}/usr/include/nss")
        createDirectory(path: "#{stagedPath}/usr/bin")

        dirMatch(path: "dist", pattern: "Linux*/lib/*.so", type: :work).each do |path|
            filepath = targetPath != "/" ? path.sub(targetPath,"") : path
            filename = filepath.lchop(filepath[0..filepath.rindex("/")])
            destination = "#{stagedPath}usr/lib/#{filename}"

            copyFile(   path: filepath,
                        targetPath: destination)
        end

        dirMatch(path: "dist", pattern: "Linux*/lib/*.chk", type: :work).each do |path|
            filepath = targetPath != "/" ? path.sub(targetPath,"") : path
            filename = filepath.lchop(filepath[0..filepath.rindex("/")])
            destination = "#{stagedPath}usr/lib/#{filename}"

            copyFile(   path: filepath,
                        targetPath: destination)
        end

        copyFile(   path: "#{workspacePath}/dist/Linux*/lib/libcrmf.a",
                    targetPath: "#{stagedPath}usr/lib/")

        dirMatch(path: "dist", pattern: "public/nss/*", type: :work).each do |path|
            filepath = targetPath != "/" ? path.sub(targetPath,"") : path
            filename = filepath.lchop(filepath[0..filepath.rindex("/")])
            destination = "#{stagedPath}usr/include/nss/#{filename}"

            copyFile(   path: filepath,
                        targetPath: destination)
        end

        dirMatch(path: "dist", pattern: "private/nss/*", type: :work).each do |path|
            filepath = targetPath != "/" ? path.sub(targetPath,"") : path
            filename = filepath.lchop(filepath[0..filepath.rindex("/")])
            destination = "#{stagedPath}usr/include/nss/#{filename}"

            copyFile(   path: filepath,
                        targetPath: destination)
        end

        copyFile(   path: "#{workspacePath}/dist/Linux*/bin/{certutil,pk12util}",
                    targetPath: "#{stagedPath}usr/bin/")

        copyFile(   path: "#{buildPath}/config/nss-config",
                    targetPath: "#{stagedPath}usr/bin/nss-config")

        copyFile(   path: "#{buildPath}/config/nss.pc",
                    targetPath: "#{stagedPath}/usr/lib/pkgconfig/nss.pc")

        if option(name: "P11-Kit")
            createSymlink(   target: "./pkcs11/p11-kit-trust.so",
                        path:   "#{stagedPath}usr/lib/libnssckbi.so",
                        type:   :symbolicLinkByOverwrite)
        end
    end

end
