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


WARNING (2023-12-21): at the time of this writing the exact boundary box dimensions of the blocks might still be optimised in the floorplan tool by PVL.
Refer to OA cell  rsufp/rsufp/layout of MOSAIX SOS repo for the executable specification of the exact dimensions.




## References

Parts of this specification were addressed in
[https://indico.cern.ch/event/1356911/?note=260132#66-mosaix-top-level-progress)](https://indico.cern.ch/event/1356911/?note=260132#66-mosaix-top-level-progress) and in the
linked topical [https://indico.cern.ch/event/1356644/](https://indico.cern.ch/event/1356644/)
