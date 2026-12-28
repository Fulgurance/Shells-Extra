class Target < ISM::Software

    def prepareInstallation
        super

        createDirectory(path: "#{stagedPath}usr/share")

        copyDirectory(  path: "#{workspacePath}/Sources",
                        targetPath: "#{stagedPath}usr/share/ble")
    end

end
