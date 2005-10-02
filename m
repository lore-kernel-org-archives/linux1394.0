From: Grzegorz Piotr Jaskiewicz <gj@kdemail.net>
Subject: oops on firewire pcmcia card removal - 2.6.14rc3
MIME-Version: 1.0
Content-Type: Multipart/Mixed;
  boundary="Boundary-00=_lBDQDxor3VWfg99"
Message-Id: <200510022109.25768@gj-laptop>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct  2 12:13:27 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--Boundary-00=_lBDQDxor3VWfg99
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

in case this didn't made it in first place (can't see it on archives)
-- 
GJ

Binary system, you're either 1 or 0...
dead or alive ;)

--Boundary-00=_lBDQDxor3VWfg99
Content-Type: message/rfc822;
  name="forwarded message"
Content-Transfer-Encoding: 7bit
Content-Description: Grzegorz Piotr Jaskiewicz <gj@kdemail.net>: Re: Fw: oops on firewire pcmcia card removal
Content-Disposition: inline

From: Grzegorz Piotr Jaskiewicz <gj@kdemail.net>
Organization: KDE
To: Andrew Morton <akpm@osdl.org>
Subject: Re: Fw: oops on firewire pcmcia card removal
Date: Sat, 1 Oct 2005 17:33:13 +0200
User-Agent: KMail/1.8.91
Cc: linux1394-devel@lists.sourceforge.net
References: <20050929024529.042e32ca.akpm@osdl.org>
In-Reply-To: <20050929024529.042e32ca.akpm@osdl.org>
X-Face: ?m}EMc-C]"l7<^`)a1NYO-(=?utf-8?q?=27xy3=3A5V=7B82Z=5E-/D3=5E=5BMU8IHkf=24o=60=7E=25CC5D4=5BGhaIgk?=
 =?utf-8?q?/=24oN7=0A=09Y7=3Bf=7D!?=(<IG>ooAGiKCVs$m~P1B-8Vt=]<V,FX{h4@fK/?Qtg]5ofD|P~&)q:6H>
 =?utf-8?q?=7E1Nt2fh=0A=09s-iKbN=24=2ENe=5E1?=(4tdwmmW>ew'=LPv+{{=YE=LoZU-5kfYnZSa`P7Q4pW]tKmUk`@&}M,
 =?utf-8?q?dn-=0A=09Kh=7BhA=7B=7ELs4a=24NjJI?=@1_f')]3|_}!GoJZss[Q$D-#l^.4GxPp[p:s<S~B&+6)
MIME-Version: 1.0
Message-Id: <200510011733.21484@gj-laptop>
X-UID: 39
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

follow up, this time on 2.6.14rc3 (rc2 didn't worked here):
Same problem, no vmware:


thinkpaddie kernel: Unable to handle kernel NULL pointer dereference at 
virtual address 00000000
 printing eip:
e1e2a8ae
*pde = 00000000
Oops: 0000 [#1]
Modules linked in: dv1394 raw1394 binfmt_misc rfcomm l2cap bluetooth deflate 
zlib_deflate twofish serpent aes
 blowfish des sha256 crypto_null af_key joydev ide_cd cdrom 8250_pnp 
snd_intel8x0m 8250_pci 8250 serial_core snd_intel8x0 snd_ac97_codec snd_ac97
_bus tpm_nsc tpm_infineon tpm_atmel tpm usbhid uhci_hcd usbcore isofs 
zlib_inflate eth1394 tun irtty_sir sir_dev irda radeon drm ohci1394 intel_a
gp evdev nvram snd_pcm_oss snd_pcm snd_timer snd_page_alloc snd_mixer_oss 
agpgart ieee1394 pcmcia yenta_socket rsrc_nonstatic pcmcia_core rtc 3c5
9x mii nfs lockd nfs_acl sunrpc
CPU:    0
EIP:    0060:[pg0+563566766/1068798976]    Not tainted VLI
EFLAGS: 00010282   (2.6.14-rc3)
EIP is at dv1394_remove_host+0x20/0xd8 [dv1394]
eax: e1ab0014   ebx: 00000000   ecx: e1e26c14   edx: e1e2cb20
esi: 00000000   edi: e1e2b0fd   ebp: de94de10   esp: de94ddf4
ds: 007b   es: 007b   ss: 0068
Process pccardd (pid: 2094, threadinfo=de94c000 task=df9bda70)
Stack: d1120000 e1e26c0c de94de10 e1a77c81 e1e2cb20 e1ab0048 d1120000 de94de34
       e1a77e6c d1120000 d1120000 df9bda70 00000282 e1e2cb20 e1ab0048 d1120000
       de94de54 e1a78804 e1e2cb20 d1120000 00000000 d1120000 e1a706ac d1121ee0
Call Trace:
 [show_stack+159/213] show_stack+0x9f/0xd5
 [show_registers+351/495] show_registers+0x15f/0x1ef
 [die+209/330] die+0xd1/0x14a
 [do_page_fault+515/1663] do_page_fault+0x203/0x67f
 [error_code+79/84] error_code+0x4f/0x54
 [pg0+559689324/1068798976] __unregister_host+0x1b/0xa9 [ieee1394]
 [pg0+559691780/1068798976] highlevel_remove_host+0x3c/0x69 [ieee1394]
 [pg0+559688122/1068798976] hpsb_remove_host+0x42/0x6c [ieee1394]
 [pg0+559643195/1068798976] ohci1394_pci_remove+0x6f/0x266 [ohci1394]
 [pci_device_remove+32/55] pci_device_remove+0x20/0x37
 [__device_release_driver+90/116] __device_release_driver+0x5a/0x74
 [device_release_driver+35/53] device_release_driver+0x23/0x35
 [bus_remove_device+105/125] bus_remove_device+0x69/0x7d
 [device_del+51/105] device_del+0x33/0x69
 [device_unregister+18/32] device_unregister+0x12/0x20
 [pci_destroy_dev+41/121] pci_destroy_dev+0x29/0x79
 [pci_remove_bus_device+49/56] pci_remove_bus_device+0x31/0x38
 [pci_remove_behind_bridge+45/70] pci_remove_behind_bridge+0x2d/0x46
 [pg0+558893224/1068798976] cb_free+0x24/0x5f [pcmcia_core]
 [pg0+558876192/1068798976] shutdown_socket+0x64/0xaf [pcmcia_core]
 [pg0+558876483/1068798976] socket_shutdown+0x34/0x3a [pcmcia_core]
 [pg0+558877831/1068798976] socket_remove+0x12/0x43 [pcmcia_core]
 [pg0+558877961/1068798976] socket_detect_change+0x51/0x88 [pcmcia_core]
 [pg0+558878405/1068798976] pccardd+0x185/0x1fb [pcmcia_core]
 [kernel_thread_helper+5/11] kernel_thread_helper+0x5/0xb
Code: e8 9e 7a 31 de 83 c4 38 5b 5d c3 55 89 e5 57 56 53 83 ec 10 8b 45 08 8b 
98 28 1d 00 00 8b 80 20 1d 00 0
0 8b 70 04 bf fd b0 e2 e1 <ac> ae 75 08 84 c0 75 f8 31 c0 eb 04 19 c0 0c 01 85 
c0 0f 85 98

ta

-- 
GJ

Binary system, you're either 1 or 0...
dead or alive ;)

--Boundary-00=_lBDQDxor3VWfg99--



