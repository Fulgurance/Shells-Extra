class Target < ISM::Software

    def prepareInstallation
        super

        createDirectory(path: "#{stagedPath}usr/share")

        copyDirectory(  path: "#{workPath}/Sources",
                        targetPath: "#{stagedPath}usr/share/ble")
    end

end
