# netgen LVS setup for this project: compare transistor type, W, L and connectivity.
# Diffusion area/perimeter (as/ad/ps/pd) are ignored because schematic values use the class formula.
foreach dev {CMOSN CMOSP} {
    foreach ckt {-circuit1 -circuit2} {
        catch {property "$ckt $dev" remove as ad ps pd nrd nrs m}
        catch {property "$ckt $dev" tolerance {w 0.001} {l 0.001}}
        # source and drain are interchangeable (pin names, not numbers: "1 3" is silently ignored, found in P3)
        catch {permute "$ckt $dev" drain source}
    }
}
