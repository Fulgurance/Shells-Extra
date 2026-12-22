class Target < ISM::Software
    
    def prepareInstallation
        super

        createDirectory(path: "#{stagedPath}usr/share")

        copyDirectory(  path: "#{workPath}/Sources",
                        targetPath: "#{stagedPath}usr/share/ble")
    end

    def showInformations
        super

        showInfo(message: "After the installation, if you wish to use Ble, add this to your .bashrc file:")
        showInfoCode(message: "[[ $- == *i* ]] && source /usr/share/ble/ble.sh --attach=none")
        showInfoCode(message: "[[ ${BLE_VERSION-} ]] && ble-attach                          ")
    end

end
