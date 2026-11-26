// Automated CPUEmulator test for Box.hack (K = 48: row 48..67, width 16 px = 1 word)
load Box.hack,
output-file BoxTest.out,
compare-to BoxTest.cmp,
output-list RAM[24576]%D2.6.2 RAM[17919]%D2.6.2 RAM[17920]%D2.6.2 RAM[17921]%D2.6.2 RAM[18527]%D2.6.2 RAM[18528]%D2.6.2 RAM[18529]%D2.6.2;

// Phase 1: no key pressed -> box remains white
set RAM[24576] 0,
repeat 200 { ticktock; }
output;

// Phase 2: key pressed -> black box appears across rows 48..67 with white number 48 inside
set RAM[24576] 65,
repeat 2000 { ticktock; }
output;

// Phase 3: key released -> box clears
set RAM[24576] 0,
repeat 2000 { ticktock; }
output;

// Phase 4: another key pressed -> box appears again
set RAM[24576] 32,
repeat 2000 { ticktock; }
output;
