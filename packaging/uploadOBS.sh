
  packageName="coriolis-pdk-ihpsg13g2-c4m"
  venvVersion="2.5.5"
 venvSnapshot="venv-al9-${venvVersion}.tar.gz"
      version="2024.10.15"
    obsCI_CNT="38"
     obsB_CNT="1"

 rpmSources=""
 rpmSources="${rpmSources} packaging/coriolis-pdk-ihpsg13g2-c4m.spec"
 rpmSources="${rpmSources} packaging/coriolis-pdk-ihpsg13g2-c4m-rpmlintrc"
 rpmSources="${rpmSources} packaging/patchvenv.sh"
 rpmSources="${rpmSources} ${venvSnapshot}"
 rpmSources="${rpmSources} coriolis-pdk-ihpsg13g2-c4m-${version}.tar.gz"

 debSources=""
 debSources="${debSources} packaging/coriolis-pdk-ihpsg13g2-c4m.dsc"
 debSources="${debSources} packaging/debian.changelog"
 debSources="${debSources} packaging/debian.control"
 debSources="${debSources} packaging/debian.copyright"
 debSources="${debSources} packaging/debian.rules"


 echo "Running uploadOBS.sh"

 source ./packaging/uploadUtils.sh

     doVEnv="false"
   doCommit="false"

 checkRundir $0
 parseArguments $*
 simpleBuildArchive
 runDoVEnv
 copyFiles
 buildObs
 buildLocalRpm
