Subject: Re: [OOPS] csr1212_destroy_keyval
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20040226032442.GA28246@indigita.com>
References: <20040226032442.GA28246@indigita.com>
Message-Id: <1077769985.16817.33.camel@dell.kberg.us>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 25 20:43:03 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jim Radford <radford@indigita.com>
Cc: linux1394-devel@lists.sourceforge.net

Jim,
If you can easily reproduce this problem, could you try this patch?

Index: csr1212.c
===================================================================
--- csr1212.c   (revision 1163)
+++ csr1212.c   (working copy)
@@ -704,10 +704,11 @@
                        if (k->key.type == CSR1212_KV_TYPE_DIRECTORY) {
                                /* If the current entry is a directory, then move all
                                 * the entries to the destruction list. */
-                               tail->next = k->value.directory.dentries_head;
-                               if (k->value.directory.dentries_head)
+                               if (k->value.directory.dentries_head) {
+                                       tail->next = k->value.directory.dentries_head;
                                        k->value.directory.dentries_head->prev = tail;
-                               tail = k->value.directory.dentries_tail;
+                                       tail = k->value.directory.dentries_tail;
+                                }
                        }
                        free_keyval(k);
                        k = a;



On Wed, 2004-02-25 at 19:24, Jim Radford wrote:
> The recent csr1212 changes seem to have destabilized dynamically
> adding and removing unit directories.  With svn:1138 I get the
> following oops.
> 
> -Jim
> 
> Unable to handle kernel NULL pointer dereference at virtual address 00000000
>  printing eip:
> e0861cb4
> *pde = 00000000
> Oops: 0002 [#1]
> CPU:    0
> EIP:    0060:[<e0861cb4>]    Tainted: G S
> EFLAGS: 00010246
> EIP is at _csr1212_destroy_keyval+0xab/0xc5 [ieee1394]
> eax: 00000000   ebx: d8604bc0   ecx: ca539140   edx: 00000000
> esi: 00000000   edi: c772a560   ebp: df645f0c   esp: df645ee8
> ds: 007b   es: 007b   ss: 0068
> Process knodemgrd_0 (pid: 74, threadinfo=df644000 task=df68b310)
> Stack: c772a940 00000000 c772a8a0 00000000 ca539e80 ca539480 ce06f600 0000ffc0
>        0000ffc0 df645f28 e0861d39 ca539e80 ca539ec0 ce06f600 0000ffc0 0000ffc0
>        df645f58 e085f0d7 ca539ec0 c78dc828 ca539140 0000ffc0 ca539140 ce06f600
> Call Trace:
>  [<e0861d39>] csr1212_destroy_csr+0x6b/0x6d [ieee1394]
>  [<e085f0d7>] nodemgr_update_node+0x9d/0xdf [ieee1394]
>  [<e085f28f>] nodemgr_node_scan_one+0x176/0x1b7 [ieee1394]
>  [<e085f330>] nodemgr_node_scan+0x60/0x62 [ieee1394]
>  [<e085fa54>] nodemgr_host_thread+0x14f/0x1a2 [ieee1394]
>  [<e085f905>] nodemgr_host_thread+0x0/0x1a2 [ieee1394]
>  [<c0108cf9>] kernel_thread_helper+0x5/0xb
> 
> Code: 89 02 8b 43 08 85 c0 74 03 89 50 04 8b 43 0c 89 45 e0 0f b6
> 
> 
> -------------------------------------------------------
> SF.Net is sponsored by: Speed Start Your Linux Apps Now.
> Build and deploy apps & Web services for Linux with
> a free DVD software kit from IBM. Click Now!
> http://ads.osdn.com/?ad_id=1356&alloc_id=3438&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
-- 
Steve Kinneberg




