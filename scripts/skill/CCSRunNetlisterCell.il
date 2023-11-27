;;;----------------------- From here ------------------------------------

/*******************************************************************************
*  DISCLAIMER: The following code is provided for Cadence customers to use at *
*   their own risk. The code may require modification to satisfy the *
*   requirements of any user. The code and any modifications to the code may   *
*   not be compatible with current or future versions of Cadence products.     *
*   THE CODE IS PROVIDED "AS IS" AND WITH NO WARRANTIES, INCLUDING WITHOUT     *
*   LIMITATION ANY EXPRESS WARRANTIES OR IMPLIED WARRANTIES OF MERCHANTABILITY *
*   OR FITNESS FOR A PARTICULAR USE. *
*******************************************************************************/


procedure(CCSRunNetlisterCell(libName cellName viewName runDir simulatorName)
let( ( op runDirPath singleFile mvFile )

    runDirPath=strcat(runDir "/" cellName)
    simInitEnvWithArgs(runDirPath libName cellName viewName simulatorName nil)
    incFILE = ""
    setEQUIV = ""

    ;op=outfile(strcat(runDirPath "/si.env") "a")
    ;fprintf(op "incFILE=\"\" \n")
    ;fprintf(op "setEQUIV=\"\" \n")
    ;close(op)

    netlist()

    mvFile=sprintf(nil "mv -f ./%s/netlist ./%s/%s.cdl" runDirPath runDirPath cellName)
    singleFile=sprintf(nil "cat ./%s/%s.cdl >> ./%s/netlist.cdl" runDirPath cellName runDir)
    system(mvFile)
    system(singleFile)
    printf("Netlisting the cell:%L from Library:%L in the path:%L\n" cellName libName runDirPath)

 ) ; let
) ;procedure


procedure(CCSRunNetlisterLibrary(libName viewName runDir simulatorName)
let( (ddId cellList )

ddId=ddGetObj(libName)
cellList=setof(x ddId~>cells member(viewName x~>views~>name))

foreach(cell cellList
CCSRunNetlisterCell(libName cell~>name viewName runDir simulatorName)
);foreach

printf("Done With the Netlisting\n")

 ) ; let
) ;procedure

;;---------------------- Till Here --------------------------------------------------------

;CCSRunNetlisterCell("TestLibCDL" "inv_2x_hv" "schematic" "CDL" "auCdl")

;CCSRunNetlisterLibrary("TestLibCDL" "schematic" "CDL" "auCdl")
