Message-ID: <3DF47FC3.4070803@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: bug in node manager
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec  9 03:36:04 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

A few days ago I by accident loaded the 1394 driver with the node 
manager enabled (usually I disable it, because I do not need it and made 
bad experiences like crashes), and I got an oops:

ieee1394: ConfigROM quadlet transaction error for node 03:1023
ieee1394: ConfigROM quadlet transaction error for node 04:1023
ieee1394: Node added: ID:BUS[03:1023]  GUID[0814435100000786]  [<NULL>] 
(Unknown)
Unable to handle kernel paging request at virtual address 5a5a5a5a
  printing eip:
caf3b234
*pde = 00000000
Oops: 0000
CPU:    0
EIP:    0010:[<caf3b234>]    Not tainted
EFLAGS: 00013246
eax: 00000000   ebx: 00000000   ecx: c41f478c   edx: c41f41b4
esi: c41f478c   edi: 5a5a5a5a   ebp: c03dff48   esp: c03dff3c
ds: 0018   es: 0018   ss: 0018
Process knodemgrd (pid: 2275, stackpage=c03df000)
Stack: 0000ffc4 c41f41b4 f064a0c2 c03dff64 caf3b450 c41f41b4 f064a0c2 
0000ffc4
        00000003 08144351 c03dffb0 caf3b6d7 c41f41b4 f064a0c2 c42f8000 
0000ffc4
        00000003 0000ffc4 04ffc994 31333934 f064a0c2 08144351 00000739 
00000000
Call Trace:    [<caf3b450>] [<caf3b6d7>] [<caf3b7be>] [<caf708b0>] 
[<caf3b858>]
   [<c0107236>] [<caf3b7f0>]

Code: 8b 07 0f 18 00 8b 45 08 83 c0 2c 39 c7 75 cd 8d 65 f4 5b 5e

It turned out, that that oops occurred in the function 
nodemgr_bind_drivers. It seems, that the linked list 
ne->unit_directories contains an invalid pointer.
I suspect, that if reading of a unit directory fails, that list might 
somehow get corrupt.

Maybe this can help some nodemanager guy to locate a bug...

Manfred




