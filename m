Message-ID: <3F02FF83.7090502@caldera.fr>
From: Thierry Pierron <thierry@caldera.fr>
MIME-Version: 1.0
Subject: SBP2 & bus reset
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  2 08:53:12 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi folks,

I've tested the ieee1394 modules from the svn repo, quoted some weeks ago.
Well, I see some improvements, but there is some residual incompatibilities
that annoyingly remains along the version.

1. SBP2 behaviour

Well, I've already reported that once, but here's again the problem : SBP2
module is mainly able to handle SCSI command set. It works fine for such devices,
but sadly, for the others that does not support SCSI as command set, SBP2
module is just useless, and worst, it can block the access to the device.

For example, here's the decoded CSR ROM content of a device (actually a 1394 printer,
a Canon W7200), that uses 1394.3 (PPDT) as command set:
Decoding from fffff0000400 to fffff0000800 (length = 1024)
Output file is rom.ffc0
Decoding Header Information:
   Info length = 4
   CRC length  = 101
   CRC value   = 0x1790
Decoding Bus Info Block:
   Bus Name                              = "1394"
   Isochronous Ressource Manager Capable = 0
   Cycle Master Capable                  = 0
   Isochronous Capable                   = 0
   Bus Master Capable                    = 0
   Reserved                              = 0
   Node Vendor ID                        = 0x000085
   Chip ID                               = 0x140000072c
Decoding Root Directory:
   Directory length = 7
   Directory CRC    = 0x77aa
   03  000085
   81  Textual leaf
       Vendor Spec ID = 00000000
       Vendor Lang ID = 00000000
       43616e6f  Cano
       6e000000  n...
   81  Textual leaf
       Vendor Spec ID = 80000000
       Vendor Lang ID = 00000409
       43006100  C.a.
       6e006f00  n.o.
       6e000000  n...
   0c  008380
   d1  Unit directory
       12  00609e
       13  010483
       38  005029
       39  005029
       3b  000001
       3c  00000f
       54  004000
       3a  400a08
       14  020000
       81  Textual leaf
           Vendor Spec ID = 00000000
           Vendor Lang ID = 00000000
           4d46473a  MFG:
           43616e6f  Cano
           6e3b4d44  n;MD
           4c3a4c61  L:La
           72676520  rge
           466f726d  Form
           61742057  at W
           37323030  7200
           3b434c53  ;CLS
           3a505249  :PRI
           4e544552  NTER
           3b444553  ;DES
           3a43616e  :Can
           6f6e204c  on L
           61726765  arge
           20466f72   For
           6d617420  mat
           57373230  W720
           303b434d  0;CM
           443a4741  D:GA
           524f2c43  RO,C
           5043413b  PCA;
       da  Unit directory
           12  005029
           13  005029
           b0  Leaf directory
               43504341  CPCA
               2d505249  -PRI
               4e542d4a  NT-J
               4f420043  OB.C
               5043412d  PCA-
               53555045  SUPE
               52564953  RVIS
               4f520043  OR.C
               5043412d  PCA-
               4f544845  OTHE
               52530000  RS..
       17  000085
       81  Textual leaf
           Vendor Spec ID = 00000000
           Vendor Lang ID = 00000000
           31333934  1394
           20507269   Pri
           6e746572  nter
       81  Textual leaf
           Vendor Spec ID = 80000000
           Vendor Lang ID = 00000409
           31003300  1.3.
           39003400  9.4.
           20005000   .P.
           72006900  r.i.
           6e007400  n.t.
           65007200  e.r.
   d8  Unit directory
       99  Leaf directory
           5052494e  PRIN
           54455200  TER.
       da  Unit directory
           12  005029
           13  005029
           b0  Leaf directory
               43504341  CPCA
               2d505249  -PRI
               4e542d4a  NT-J
               4f420043  OB.C
               5043412d  PCA-
               53555045  SUPE
               52564953  RVIS
               4f520043  OR.C
               5043412d  PCA-
               4f544845  OTHE
               52530000  RS..
       d1  Unit directory
           12  00609e
           13  010483
           38  005029
           39  005029
           3b  000001
           3c  00000f
           54  004000
           3a  400a08
           14  020000
           81  Textual leaf
               Vendor Spec ID = 00000000
               Vendor Lang ID = 00000000
               4d46473a  MFG:
               43616e6f  Cano
               6e3b4d44  n;MD
               4c3a4c61  L:La
               72676520  rge
               466f726d  Form
               61742057  at W
               37323030  7200
               3b434c53  ;CLS
               3a505249  :PRI
               4e544552  NTER
               3b444553  ;DES
               3a43616e  :Can
               6f6e204c  on L
               61726765  arge
               20466f72   For
               6d617420  mat
               57373230  W720
               303b434d  0;CM
               443a4741  D:GA
               524f2c43  RO,C
               5043413b  PCA;
           da  Unit directory
               12  005029
               13  005029
               b0  Leaf directory
                   43504341  CPCA
                   2d505249  -PRI
                   4e542d4a  NT-J
                   4f420043  OB.C
                   5043412d  PCA-
                   53555045  SUPE
                   52564953  RVIS
                   4f520043  OR.C
                   5043412d  PCA-
                   4f544845  OTHE
                   52530000  RS..
           17  000085
           81  Textual leaf
               Vendor Spec ID = 00000000
               Vendor Lang ID = 00000000
               31333934  1394
               20507269   Pri
               6e746572  nter
           81  Textual leaf
               Vendor Spec ID = 80000000
               Vendor Lang ID = 00000409
               31003300  1.3.
               39003400  9.4.
               20005000   .P.
               72006900  r.i.
               6e007400  n.t.
               65007200  e.r.
   99  Leaf directory
       5052494e  PRIN
       54455200  TER.

Or if you prefer, the raw content:
0xf0000400  04 65 17 90  31 33 39 34  00 ff a0 12  00 00 85 14  .e..1394........
0xf0000410  00 00 07 2c  00 07 77 aa  03 00 00 85  81 00 00 06  ...,..w.........
0xf0000420  81 00 00 0a  0c 00 83 80  d1 00 00 15  d8 00 00 0d  ................
0xf0000430  99 00 00 10  00 04 6d c8  00 00 00 00  00 00 00 00  ......m.........
0xf0000440  43 61 6e 6f  6e 00 00 00  00 05 57 d0  80 00 00 00  Canon.....W.....
0xf0000450  00 00 04 09  43 00 61 00  6e 00 6f 00  6e 00 00 00  ....C.a.n.o.n...
0xf0000460  00 03 1c 9e  99 00 00 03  da 00 00 14  d1 00 00 04  ................
0xf0000470  00 02 9c 68  50 52 49 4e  54 45 52 00  00 0e 40 b4  ...hPRINTER...@.
0xf0000480  12 00 60 9e  13 01 04 83  38 00 50 29  39 00 50 29  ..`.....8.P)9.P)
0xf0000490  3b 00 00 01  3c 00 00 0f  54 00 40 00  3a 40 0a 08  ;...<...T.@.:@..
0xf00004a0  14 02 00 00  81 00 00 24  da 00 00 04  17 00 00 85  .......$........
0xf00004b0  81 00 00 12  81 00 00 17  00 03 76 7b  12 00 50 29  ..........v{..P)
0xf00004c0  13 00 50 29  b0 00 00 01  00 0b 90 47  43 50 43 41  ..P).......GCPCA
0xf00004d0  2d 50 52 49  4e 54 2d 4a  4f 42 00 43  50 43 41 2d  -PRINT-JOB.CPCA-
0xf00004e0  53 55 50 45  52 56 49 53  4f 52 00 43  50 43 41 2d  SUPERVISOR.CPCA-
0xf00004f0  4f 54 48 45  52 53 00 00  00 05 86 89  00 00 00 00  OTHERS..........
0xf0000500  00 00 00 00  31 33 39 34  20 50 72 69  6e 74 65 72  ....1394.Printer
0xf0000510  00 08 57 54  80 00 00 00  00 00 04 09  31 00 33 00  ..WT........1.3.
0xf0000520  39 00 34 00  20 00 50 00  72 00 69 00  6e 00 74 00  9.4...P.r.i.n.t.
0xf0000530  65 00 72 00  00 18 94 0d  00 00 00 00  00 00 00 00  e.r.............
0xf0000540  4d 46 47 3a  43 61 6e 6f  6e 3b 4d 44  4c 3a 4c 61  MFG:Canon;MDL:La
0xf0000550  72 67 65 20  46 6f 72 6d  61 74 20 57  37 32 30 30  rge.Format.W7200
0xf0000560  3b 43 4c 53  3a 50 52 49  4e 54 45 52  3b 44 45 53  ;CLS:PRINTER;DES
0xf0000570  3a 43 61 6e  6f 6e 20 4c  61 72 67 65  20 46 6f 72  :Canon.Large.For
0xf0000580  6d 61 74 20  57 37 32 30  30 3b 43 4d  44 3a 47 41  mat.W7200;CMD:GA
0xf0000590  52 4f 2c 43  50 43 41 3b  00 00 00 00  00 00 00 00  RO,CPCA;........


Actually, the SBP2 auto-login into any SBP2-compliant device is not so annoying here,
because PPDT allow multiple login at a given time. Hopefully.

Sadly it's not the case, for example with some other devices (usually Epson), which
uses a more archaic protocol (known as PWG):

Decoding Header Information:
   Info length = 4
   CRC length  = 109
   CRC value   = 0x7c88
Decoding Bus Info Block:
   Bus Name                              = "1394"
   Isochronous Ressource Manager Capable = 0
   Cycle Master Capable                  = 0
   Isochronous Capable                   = 0
   Bus Master Capable                    = 0
   Reserved                              = 0
   Cycle Clock Accuracy                  = 255
   Maximal Record Length                 = 10
   Reserved                              = 0
   Node Vendor ID                        = 0x000048
   Chip ID                               = 0x00000111c5
Decoding Root Directory:
   Directory length = 6
   Directory CRC    = 0xce30
   03  000048
   81  Leaf directory
       Vendor Spec ID = 80000000
       Vendor Lang ID = 00000409
       45005000  E.P.
       53004f00  S.O.
       4e000000  N...
   81  Leaf directory
       Vendor Spec ID = 00000000
       Vendor Lang ID = 00000000
       4550534f  EPSO
       4e000000  N...
   0c  008380
   d8  Unit directory
       18  005029
       d1  Unit directory
           12  00609e
           13  010483
           38  005029
           39  005029
           3b  000001
           3c  000001
           54  004000
           3a  400a08
           14  020000
           81  Leaf directory
               Vendor Spec ID = 00000000
               Vendor Lang ID = 00000000
               4d46473a  MFG:
               4550534f  EPSO
               4e3b434d  N;CM
               443a4553  D:ES
               43504c32  CPL2
               2c455343  ,ESC
               504c3355  PL3U
               2c424443  ,BDC
               3b4d444c  ;MDL
               3a537479  :Sty
               6c757320  lus
               50726f20  Pro
               31303030  1000
               3043463b  0CF;
               434c533a  CLS:
               5052494e  PRIN
               5445523b  TER;
               4445533a  DES:
               4550534f  EPSO
               4e205374  N St
               796c7573  ylus
               2050726f   Pro
               20313030   100
               30304346  00CF
               3b000000  ;...
           17  000000
           81  Leaf directory
               Vendor Spec ID = 80000000
               Vendor Lang ID = 00000409
               31003300  1.3.
               39003400  9.4.
               20005000   .P.
               72006900  r.i.
               6e007400  n.t.
               65007200  e.r.
           81  Leaf directory
               Vendor Spec ID = 00000000
               Vendor Lang ID = 00000000
               31333934  1394
               20507269   Pri
               6e746572  nter
           d4  Unit directory
               14  020001
               17  000000
               81  Leaf directory
                   Vendor Spec ID = 80000000
                   Vendor Lang ID = 00000409
                   31003300  1.3.
                   39003400  9.4.
                   20005000   .P.
                   72006900  r.i.
                   6e007400  n.t.
                   65007200  e.r.
                   20005300   .S.
                   74006100  t.a.
                   74007500  t.u.
                   73000000  s...
               81  Leaf directory
                   Vendor Spec ID = 00000000
                   Vendor Lang ID = 00000000
                   31333934  1394
                   20507269   Pri
                   6e746572  nter
                   20537461   Sta
                   74757300  tus.
   d1  Unit directory
       12  00609e
       13  010483
       38  005029
       39  005029
       3b  000001
       3c  000001
       54  004000
       3a  400a08
       14  020000
       81  Leaf directory
           Vendor Spec ID = 00000000
           Vendor Lang ID = 00000000
           4d46473a  MFG:
           4550534f  EPSO
           4e3b434d  N;CM
           443a4553  D:ES
           43504c32  CPL2
           2c455343  ,ESC
           504c3355  PL3U
           2c424443  ,BDC
           3b4d444c  ;MDL
           3a537479  :Sty
           6c757320  lus
           50726f20  Pro
           31303030  1000
           3043463b  0CF;
           434c533a  CLS:
           5052494e  PRIN
           5445523b  TER;
           4445533a  DES:
           4550534f  EPSO
           4e205374  N St
           796c7573  ylus
           2050726f   Pro
           20313030   100
           30304346  00CF
           3b000000  ;...
       17  000000
       81  Leaf directory
           Vendor Spec ID = 80000000
           Vendor Lang ID = 00000409
           31003300  1.3.
           39003400  9.4.
           20005000   .P.
           72006900  r.i.
           6e007400  n.t.
           65007200  e.r.
       81  Leaf directory
           Vendor Spec ID = 00000000
           Vendor Lang ID = 00000000
           31333934  1394
           20507269   Pri
           6e746572  nter
       d4  Unit directory
           14  020001
           17  000000
           81  Leaf directory
               Vendor Spec ID = 80000000
               Vendor Lang ID = 00000409
               31003300  1.3.
               39003400  9.4.
               20005000   .P.
               72006900  r.i.
               6e007400  n.t.
               65007200  e.r.
               20005300   .S.
               74006100  t.a.
               74007500  t.u.
               73000000  s...
           81  Leaf directory
               Vendor Spec ID = 00000000
               Vendor Lang ID = 00000000
               31333934  1394
               20507269   Pri
               6e746572  nter
               20537461   Sta
               74757300  tus.

The PWG is a lot more simple than PPDT, moreover it allow only one connection (SBP2
login) at a time. Sending SBP2-encapsulated SCSI request is of course useless with it.


I can suggest some improvements that can be done :
* Perform a login only to request from an upper layer (from user space, like on Mac OS X).
   Well, the actual design seems to not allow this. But think of it for future.

* Use some info in the CSR rom, especially CSR_Command_Set_Specifier_ID (0x38) and
   CSR_Command_Set (0x39) entries of unit directory. For PPDT and PWG these equals both to
   0x005029, whereas SCSI/SBP2 it equals to 0x00609e / 0x0104d8.

   SBP2/SCSI compliant device:
   Directory length = 4
   Directory CRC    = 0x0f09
   03  0008c3
   81  Textual leaf
       Vendor Spec ID = 00000000
       Vendor Lang ID = 00000000
       436f6e74  Cont
       65782020  ex
   0c  0083c0
   d1  Unit directory
       12  00609e
       13  010483
       38  00609e
       39  0104d8
       54  004000
       3a  000a08
       3d  000004
       14  060000
       17  00001f
       81  Textual leaf
           Vendor Spec ID = 00000000
           Vendor Lang ID = 00000000
           434f5547  COUG
           41522054  AR T
           78203336  x 36
           2b202020  +

2. Unusual bus reset

This is extremely strange, but totally reproductible. Actually, there are 2 specific devices
that causes strange phenomenon inside ieee stack:
Jul  2 16:49:05 thierry kernel: ieee1394: received packet: ffc24150 ffc0fffd 00000860 08000000
Jul  2 16:49:05 thierry kernel: ieee1394: send packet 400: ffc04170 ffc20000 00000000 08000000
Jul  2 16:49:05 thierry kernel: ohci1394_0: Inserting packet for node 00:1023, tlabel=16, tcode=0x7, speed=2
Jul  2 16:49:05 thierry kernel: ohci1394_0: cycleTimer: 45a29a0e timeStamp: 00007a29
Jul  2 16:49:05 thierry kernel: ohci1394_0: Waking transmit DMA ctx=1
Jul  2 16:49:05 thierry kernel: ohci1394_0: IntEvent: 00020000
Jul  2 16:49:05 thierry kernel: ohci1394_0: irq_handler: Bus reset requested
Jul  2 16:49:05 thierry kernel: ohci1394_0: Cancel request received
Jul  2 16:49:05 thierry kernel: ohci1394_0: AT dma reset ctx=1, aborting transmission
Jul  2 16:49:05 thierry kernel: ohci1394_0: IntEvent: 00000012
Jul  2 16:49:05 thierry kernel: ohci1394_0: Got respTxComplete interrupt status=0x0000004F
Jul  2 16:49:05 thierry kernel: ohci1394_0: Got RQPkt interrupt status=0x00008409
Jul  2 16:49:05 thierry kernel: ohci1394_0: Single packet rcv'd
Jul  2 16:49:05 thierry kernel: ohci1394_0: Got phy packet ctx=0 ... discarded
Jul  2 16:49:05 thierry kernel: ohci1394_0: IntEvent: 00010000
Jul  2 16:49:05 thierry kernel: ohci1394_0: SelfID interrupt received (phyid 2, root)
Jul  2 16:49:05 thierry kernel: ohci1394_0: SelfID packet 0x807f8090 received

This shows in the first line a request from target node (ffc0, ffc2 is the linux node), to get a 2Kb
memory chunk from a custom ARM. On the next line I try to transfer this 2Kb to ffc0 (I've exactly
transferred 32Kb, at that point).

But sadly in the middle of the request, a bus reset occur (although I absolutly never ask for it).
The thing I'd like to clarify is from where this bus reset can be triggered ? I suspect from outside
of ieee stack, since it is detected by ohci level.

The very strange thing, is that it is always at that point.


Thank for any idea,


Thierry Pierron





