From: Jim Radford <radford@indigita.com>
Subject: [OOPS] csr1212_destroy_keyval
Message-ID: <20040226032442.GA28246@indigita.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 25 19:35:05 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

The recent csr1212 changes seem to have destabilized dynamically
adding and removing unit directories.  With svn:1138 I get the
following oops.

-Jim

Unable to handle kernel NULL pointer dereference at virtual address 00000000
 printing eip:
e0861cb4
*pde = 00000000
Oops: 0002 [#1]
CPU:    0
EIP:    0060:[<e0861cb4>]    Tainted: G S
EFLAGS: 00010246
EIP is at _csr1212_destroy_keyval+0xab/0xc5 [ieee1394]
eax: 00000000   ebx: d8604bc0   ecx: ca539140   edx: 00000000
esi: 00000000   edi: c772a560   ebp: df645f0c   esp: df645ee8
ds: 007b   es: 007b   ss: 0068
Process knodemgrd_0 (pid: 74, threadinfo=df644000 task=df68b310)
Stack: c772a940 00000000 c772a8a0 00000000 ca539e80 ca539480 ce06f600 0000ffc0
       0000ffc0 df645f28 e0861d39 ca539e80 ca539ec0 ce06f600 0000ffc0 0000ffc0
       df645f58 e085f0d7 ca539ec0 c78dc828 ca539140 0000ffc0 ca539140 ce06f600
Call Trace:
 [<e0861d39>] csr1212_destroy_csr+0x6b/0x6d [ieee1394]
 [<e085f0d7>] nodemgr_update_node+0x9d/0xdf [ieee1394]
 [<e085f28f>] nodemgr_node_scan_one+0x176/0x1b7 [ieee1394]
 [<e085f330>] nodemgr_node_scan+0x60/0x62 [ieee1394]
 [<e085fa54>] nodemgr_host_thread+0x14f/0x1a2 [ieee1394]
 [<e085f905>] nodemgr_host_thread+0x0/0x1a2 [ieee1394]
 [<c0108cf9>] kernel_thread_helper+0x5/0xb

Code: 89 02 8b 43 08 85 c0 74 03 89 50 04 8b 43 0c 89 45 e0 0f b6



