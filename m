From: Olaf Hering <olh@suse.de>
Subject: Re: Fw: 2.6.4-rc1-mm2 ieee1394 and/or framebuffer crash
Message-ID: <20040312233130.GA31228@suse.de>
References: <20040308145240.6c61993d.akpm@osdl.org>
Mime-Version: 1.0
In-Reply-To: <20040308145240.6c61993d.akpm@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 12 15:32:04 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@osdl.org>
Cc: linux1394-devel@lists.sourceforge.net

 On Mon, Mar 08, Andrew Morton wrote:


I see the same with plain 2.6.4-rc2 on ibook2 600mhz, while doing pulls
in various kernel trees, happend times in list_del() in
hpsb_packet_sent().=20
packet points to bogus data. Odd, r10 contains the same value as ecx if
I remember correctly, in both crashes, looks like LIST_POISON*.

I'm in X, no VC changes, r128 fb driver.

     af0:       3d 20 00 20     lis     r9,32
     af4:       81 44 00 04     lwz     r10,4(r4)
     af8:       3c 00 00 10     lis     r0,16
     afc:       81 64 00 00     lwz     r11,0(r4)
     b00:       60 00 01 00     ori     r0,r0,256
     b04:       61 29 02 00     ori     r9,r9,512
     b08:       7c 83 23 78     mr      r3,r4
dead:b0c:       91 6a 00 00     stw     r11,0(r10)
     b10:       90 04 00 00     stw     r0,0(r4)
     b14:       38 00 00 03     li      r0,3
     b18:       91 4b 00 04     stw     r10,4(r11)
     b1c:       91 24 00 04     stw     r9,4(r4)
     b20:       98 04 00 13     stb     r0,19(r4)
     b24:       80 01 00 14     lwz     r0,20(r1)
     b28:       38 21 00 10     addi    r1,r1,16
     b2c:       7c 08 03 a6     mtlr    r0
     b30:       48 00 0f 60     b       1a90 <queue_packet_complete>


> Begin forwarded message:
>=20
> Date: Mon, 08 Mar 2004 11:42:44 -0800
> From: Torrey Hoffman <thoffman@arnor.net>
> To: Linux-Kernel List <linux-kernel@vger.kernel.org>
> Subject: 2.6.4-rc1-mm2 ieee1394 and/or framebuffer crash
>=20
>=20
> I got this while switching VC consoles during a large, long rsync backup
> from my workstation's RAID0 "/home" to an external firewire drive.  I'm
> using the Radeon framebuffer, if that matters?=20=20
>=20
> I doubt it was a coincidence that the crash happened while switching
> consoles, since the rsync had been running for a long time before the
> crash.
>=20
> The kernel was compiled with SMP, preempt, HT scheduluer support,
> register parameter passing, various kernel debug options.
>=20
> Copied by hand from a digicam pic of the screen, hopefully accurately.
>=20
> ---
>  printing eip:
> f983e944
> *pde =3D 00000000
> Oops: 0000 [#1]
> PREEMPT SMP
> CPU:    1
> EIP:    0060:[<f983e944>]   Not tainted VLI
> EFLAGS: 00010047
> EIP is at hpsb_packet_sent+0x1d/0x91 [ieee1394]
> eax: 00000009   ebx: f6f68000   ecx: 00200200   edx: ef9d3ac4
> esi: 00000001   edi: ef9d3ac4   ebp: f2421f24   esp: f2421f20
> ds: 007b   es: 007b   ss: 0068
> Process rsync (pid: 20642, threadinfo=3Df2420000 task=3Df1729800)
> Stack: f6f6a1bc f2421f54 f98595b3 00010800 f7fff080 00000000 f2421f6c f6f=
6a1e7
>        00000292 f6f6a078 f6f6a1fc 00000000 f2420000 f2421f6c c01281f0 c04=
066ac
>        00000001 c03d7aa8 0000000a f2421f80 c0127f39 00000046 f2420000 000=
00012
> Call Trace:
>  [<f98595b3>] dma_trm_tasklet+0xac/0x1be [ohci1394]
>  [<c01281f0>] tasklet_action+0x65/0xae
>  [<c0127f39>] __do_softirq+0xa5/0xa7
>  [<c0127f6c>] do_softirq+0x31/0x33
>  [<c010aa87>] do_IRQ+0x155/0x1b9
>  [<c02fb728>] common_interrupt+0x18/0x20
>=20
> Code: 8e c6 0f b6 8e 92 00 00 00 e9 ec fe ff ff 55 89 e5 43 88 4a 15 89 c=
3 0f b6
>  42 17 a8 02 75 77 83 f9 02 74 45 f0 ff 4a 30 8b 4a 0f <39> 11 75 30 8b 0=
2 39 50
>  04 75 1f 89 48 04 89 01 c7 42 04 00 02
> <0>Kernel panic: fatal exception in interrupt
> In interrupt handler - not syncing
>  _ interrupt handler - not syncingin interrupt8b 4a 04 <39> 11 75 30 8b 0=
2 39 50
>=20
>=20
> --=20
> Torrey Hoffman <thoffman@arnor.net>
>=20
> -
> To unsubscribe from this list: send the line "unsubscribe linux-kernel" in
> the body of a message to majordomo@vger.kernel.org
> More majordomo info at  http://vger.kernel.org/majordomo-info.html
> Please read the FAQ at  http://www.tux.org/lkml/
>=20
>=20
>=20
> -------------------------------------------------------
> This SF.Net email is sponsored by: IBM Linux Tutorials
> Free Linux tutorial presented by Daniel Robbins, President and CEO of
> GenToo technologies. Learn everything from fundamentals to system
> administration.http://ads.osdn.com/?ad_id=3D1470&alloc_id=3D3638&op=3Dcli=
ck
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>=20

--=20
USB is for mice, FireWire is for men!

sUse lINUX ag, n=C3=9CRNBERG



