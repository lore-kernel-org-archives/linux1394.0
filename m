From: Olaf Hering <olh@suse.de>
Subject: hpsb_free_packet(), kernel BUG in __kfree_skb at net/core/skbuff.c:225!
Message-ID: <20040319211113.GA30067@suse.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 19 13:12:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

this is 2.6.4 on the ibook, with rev 1190. maybe its related to ppp, it
was about to disconnect the dsl connection. a bk pull was running for the w=
hile, the=20
'Verifying consistency of the RESYNC tree'

Mar 19 22:02:39 ibook pppd[1551]: LCP terminated by peer
Mar 19 22:02:39 ibook kernel: Warning: kfree_skb passed an skb still on a l=
ist (from e9d9e140).
Mar 19 22:02:39 ibook kernel: kernel BUG in __kfree_skb at net/core/skbuff.=
c:225!
Mar 19 22:02:39 ibook kernel: Oops: Exception in kernel mode, sig: 5 [#1]
Mar 19 22:02:39 ibook kernel: NIP: C011EDE4 LR: C011EDE4 SP: E70D9F70 REGS:=
 e70d9ec0 TRAP: 0700    Not tainted
Mar 19 22:02:39 ibook kernel: MSR: 00029032 EE: 1 PR: 0 FP: 0 ME: 1 IR/DR: =
11
Mar 19 22:02:39 ibook kernel: TASK =3D e7e03160[2087] 'khpsbpkt' Last sysca=
ll: -1
Mar 19 22:02:39 ibook kernel: GPR00: C011EDE4 E70D9F70 E7E03160 00000045 E7=
FA4BA0 3CCBF700 C02511C8 C02511C4
Mar 19 22:02:39 ibook kernel: GPR08: E7139A80 C020373C E7E03160 E70D9E90 1C=
9A806C 1001D930 00000001 10001300
Mar 19 22:02:39 ibook kernel: GPR16: 00000000 00000000 00000000 00000000 00=
000000 00000000 1000126C 00000000
Mar 19 22:02:39 ibook kernel: GPR24: 100163B8 10016358 100162C4 00000000 00=
000000 E9D9E140 E72476E0 E9E0AC08
Mar 19 22:02:39 ibook kernel: Call trace:
Mar 19 22:02:39 ibook kernel:  [e9d9e140] hpsb_free_packet+0x60/0x70 [ieee1=
394]
Mar 19 22:02:39 ibook kernel:  [e98be0a4] sbp2_free_packet+0x20/0x34 [sbp2]
Mar 19 22:02:39 ibook kernel:  [e9d9fbb4] hpsbpkt_thread+0xcc/0xec [ieee139=
4]
Mar 19 22:02:41 ibook kernel:  [c000ab78] kernel_thread+0x44/0x60
Mar 19 22:02:41 ibook kernel: ieee1394: sbp2: aborting sbp2 command



--=20
USB is for mice, FireWire is for men!

sUse lINUX ag, n=C3=9CRNBERG



