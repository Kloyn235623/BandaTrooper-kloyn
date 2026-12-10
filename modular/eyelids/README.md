# Moving eyelids

Port of [cmss13 PR13216](https://github.com/cmss13-devs/cmss13/pull/13216), source revision `5af338db5da5a78e424dee94d71185d9b717fb14`.

Human and Yautja eyes use a separate overlay and bounded animation timers. Life handles ordinary blinking; emotes, unconsciousness, voluntary sleep, revival, flashlights and flaying use the same state. Death and deletion cancel timers. Other species retain their existing eyes.

Original human and Yautja base sprites are retained from the PR. Module-local source face/damage sheets supply the added Yautja eyes and changed final flaying state, preserving this fork's custom face paint and other damage states.

Commands: `*closeeyes`, `*openeyes`, `*nap`, `*sleep`, `*wake`. Moving or being shaken wakes a nap. Existing blink, rapidblink, glare, stare, sneeze, snore and pain emotes animate the eyes. Closing eyes hides vision and gives the source PR's small eye protection bonus. Helping a corpse while targeting its eyes closes them.

Focused verification: build with `-DCIBUILDING -DEYELID_TESTS -DEMOTE_TRANSLATION_TESTS`, then run the native unit-test world. Tests also export real engine renders under ignored `output/upstream-ports/`.
