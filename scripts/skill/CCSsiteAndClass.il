/*************************************************************************
* DISCLAIMER: The following code is provided for Cadence customers       *
* to use at their own risk. The code may require modification to         *
* satisfy the requirements of any user. The code and any modifications   *
* to the code may not be compatible with current or future versions of   *
* Cadence products. THE CODE IS PROVIDED "AS IS" AND WITH NO WARRANTIES, *
* INCLUDING WITHOUT LIMITATION ANY EXPRESS WARRANTIES OR IMPLIED         *
* WARRANTIES OF MERCHANTABILITY OR FITNESS FOR A PARTICULAR USE.         *
*************************************************************************/

techDeleteTechLibName(ddGetObj("tps65fs390isc"))

/*
USAGE:
======
Load the SKILL code in CIW:

load "CCSsiteAndClass.il"

Run in CIW:
CCSsiteAndClass("MYLIB")

Replace "MYLIB" with actual library name which has abstract views.
Essentially, it will run on all abstract views of given library and add
the same properties. Look at the code carefully, it has:

;; Below line is updating the CLASS
                  cv~>cellType="core"

;; Below line is updating the SITE
                  cv~>sitePattern=list(list("CoreSite" 0:0 "R0"))


So, you might need to modify the above lines in the code depending on
CLASS and SITE values you want. A list of valid properties is listed in
solution 11571350:

http://support.cadence.com/wps/mypoc/cos?uri=deeplinkmin:ViewSolution;solutionNumber=11571350

*/

procedure(CCSsiteAndClass(library)
let((libName cv)
libName=ddGetObj(library)
foreach(cellName libName~>cells
         if(exists(x cellName~>views~>name (x=="abstract"))
        then
        cv=dbOpenCellViewByType(library cellName~>name "abstract"  "maskLayout"  "a")
;; Below line is updating the CLASS
        cv~>cellType="core"

;; Below line is updating the SITE
        cv~>sitePattern=list(list("unitTile22T" 0:0 "R0"))

        dbSave(cv)
        ) ;if
    ) ;foreach
))

CCSsiteAndClass("tps65fs390isc")
