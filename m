From: Olaf Hering <olh@suse.de>
Subject: Re: rmmod ohci1394 hangs with 2.6.6rc2, works with 2.6.5
Message-ID: <20040502183126.GA2948@suse.de>
References: <20040421112402.GA7570@suse.de>
Mime-Version: 1.0
In-Reply-To: <20040421112402.GA7570@suse.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May  2 11:33:04 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

 On Wed, Apr 21, Olaf Hering wrote:

>=20
> see attached message. rmmod the hostcontroller driver does not work
> anymore with 2.6.6rc2, but it did work ok with 2.6.5.
> this is required for powermanagement on intel.

Now it is rmmod ieee1394 with 2.6.6-rc3-mm1, the patch for rmmod
ohci1394 is still needed:


rmmod         D 000000000ff7c6fc     0  4255   3438                     (NO=
TLB)
Call Trace:
[c00000000001591c] .__switch_to+0x90/0xd8
[c00000000040f9c4] .schedule+0xa8/0x92c
[c00000000041076c] .wait_for_completion+0x11c/0x214
[d0000000003eadb4] .ieee1394_cleanup+0xc0/0x104 [ieee1394]
[c00000000006c800] .sys_delete_module+0x1e0/0x34c
[c0000000000107fc] .ret_from_syscall_1+0x0/0xa8



--=20
USB is for mice, FireWire is for men!

sUse lINUX ag, n=C3=9CRNBERG



