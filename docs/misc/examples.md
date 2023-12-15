# Examples

The following are examples for documenters on how to use parsed text to generate diagrams.

See more on [https://kroki.io/](https://kroki.io/)

## Wavedrom

```wavedrom
{ signal: [
  { name: "CLK_40",   wave: "p..................................." },
  { name: "SYNC_INTERNAL",   wave: "0..1..0...1..0...1..0...1..0...1..0.", node: "...a" },
  { name: "TIMEBASE",   wave: "2...22222222222222222222222222222222", data: "16h'FFFF 0 1 2 3 4 5 6 0 1 2 3 4 5 6 0 1 2 3 4 5 6 0 1 2 3 4 5 6 0 1 2 3",  node: "....b"},
  { name: "WINDOW_MARK",   wave: "0....10.....10.....10.....10.....10..", node: ".....c"},
  { name: "INTEGRATION_FSM",   wave: "x23...54.....564....54.....564....564", data: ["Idle", "armed", "wait", "integrating", "wait", "frame", "integrating", "drop", "integrating", "wait", "frame", "integrating", "wait", "frame"], node: "......d" },
  { name: "CLR_RO",   wave: "1......0............................" },
  { name: "CLR_INT",   wave: "1......0............10..............." },
  { name: "FRAME",   wave: "0.............10............10.....10"  },
  { name: "INTEGRATION_WINDOW",   wave: "x......3......4......5......6......7.", data: ["INTG_WINDOW_0", "INTG_WINDOW_1","INTG_WINDOW_2", "INTG_WINDOW_3", ""] },
  { name: "DISC_OUT",  wave: "x0......1....0..1..0.....1......0...." },
  { name: "INT_REG",   wave: "x.0.....1.....0.1....0...1..0........",},
  { name: "RO_REG",   wave: "x0............1.......0.....1....0..."},
  { name: "PIX_RST",  wave: "x.0...................pl.........pl.."  },
],
  edge: [
    'a~b ', 'c-~>d',
  ]

  }
```

## BlockDiag

```blockdiag
blockdiag {
  Kroki -> generates -> "Block diagrams";
  Kroki -> is -> "very easy!";

  Kroki [color = "greenyellow"];
  "Block diagrams" [color = "pink"];
  "very easy!" [color = "orange"];
}
```

## PacketDiag

```packetdiag
packetdiag {
  colwidth = 32;
  node_height = 72;

  0-15: Source Port;
  16-31: Destination Port;
  32-63: Sequence Number;
  64-95: Acknowledgment Number;
  96-99: Data Offset;
  100-105: Reserved;
  106: URG [rotate = 270];
  107: ACK [rotate = 270];
  108: PSH [rotate = 270];
  109: RST [rotate = 270];
  110: SYN [rotate = 270];
  111: FIN [rotate = 270];
  112-127: Window;
  128-143: Checksum;
  144-159: Urgent Pointer;
  160-191: (Options and Padding);
  192-223: data [colheight = 3];
}
```
