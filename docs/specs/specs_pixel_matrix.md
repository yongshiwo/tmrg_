# Geometrical specifications for pixels and pixel array

## Pixel and array dimensions

- Pixel
    - Width (z-axiz pitch): **22.8 um**
    - Height (r-phi axis pitch): **20.8 um**
- Array of one tile
    - Number of *double* columns: **78**
    - Number of rows: **444**
- Physical dimensions
    - Matrix block boundary-box
        - Width: 1.5 + 78 * 2 * 22.8 + 1.5 = 3559.8 um
        - Height: 444 * 20.8 = 9235.2 um
- Unit bias boundary-box dimensions
    - Width: 1.5 + 78 * 2 * 22.8 + 1.5 = 3559.8 um
    - Height: 60 um

WARNING: the exact boundary box dimensions are being optimised in the floorplan tool by PVL.
The design values shall come from the floorplan flow and final numbers of boundary-box dimensions
above should be corrected by PVL.



## Illustrations

TODO: get from PVL a human friendly illustration for the pixel array and immediate surroundings and put it here.


## References

Parts of this specification were addressed in
[https://indico.cern.ch/event/1356911/?note=260132#66-mosaix-top-level-progress)](https://indico.cern.ch/event/1356911/?note=260132#66-mosaix-top-level-progress) and in the
linked topical [https://indico.cern.ch/event/1356644/](https://indico.cern.ch/event/1356644/)
