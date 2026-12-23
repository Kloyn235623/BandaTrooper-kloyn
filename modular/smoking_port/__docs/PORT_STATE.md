# Smoking and UPP port
Source: cmss13-devs/cmss13 PR12387 at 8d5c04bb163d9e44800fb420254858fb804db005.
Adds five original cigarette packets, wrapped Spanish cigars/cases, progressive burning and sounds, cigarette cartons, UPP vendors, source map object updates, plus their original dependencies. All 25 changed graphic/audio resources are retained byte-for-byte under this module; shared native atlases are preserved.
Native adapters: garb storage and rendering, cigarette carton overlays without altering ammunition/grenade behavior, string vending slogans, heavy-shotgun type names. Burn stages use elapsed fraction rather than exact remaining-time equality, so every cigarette/cigar lifetime advances reliably despite tick size. Native pipes and donor cigar art remain valid.
The source was WIP and contained merge-conflict markers/duplicated map objects; those artifacts are resolved rather than spawned. Map changes port only the applicable object deltas to existing native layouts. The absent Rostock ship and absent source USCM LZ1 are not introduced as new ships/maps by this retouch-only PR.
Verification: normal DM+TGUI builds and static resource/map checks. Gameplay verification not run under the current user waiver.

Follow-up: exact source Type23 box markings and a dedicated deployed subtype prevent missing text/content frames. No source-specific Type23/cigarette-carton hand/back frame exists in upstream carry atlases; those views use scaled original inventory art rather than missing native states.
