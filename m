Message-ID: <478791A1.2050001@redhat.com>
Date: Fri, 11 Jan 2008 10:56:17 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: v4 Dynamically allocate buffers for
	DMA descriptors
References: <1199658102.30959.10.camel@pisces.mit.edu>
	<59ad55d30801100725k44014236m2469e94d5aae3cf7@mail.gmail.com>
In-Reply-To: <59ad55d30801100725k44014236m2469e94d5aae3cf7@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enig30B78E0A88EB44ED95A5AD52"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig30B78E0A88EB44ED95A5AD52
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Kristian H=C3=B8gsberg wrote:
> On Jan 6, 2008 5:21 PM, David Moore <dcm@mit.edu> wrote:
>> This is the fourth version of my patch that replaces a fixed-length
>> buffer for DMA descriptors with a dynamically allocated linked-list of
>> buffers.
>>
>> As we discovered with the last attempt, new context programs are
>> sometimes queued from interrupt context, making it unacceptable to call
>> tasklet_disable() from context_get_descriptors().
>>
>> This version of the patch uses ohci->lock for all locking needs instead
>> of tasklet_disable/enable.  There is a new requirement that
>> context_get_descriptors() be called while holding ohci->lock.  It was
>> already held for the AT context, so adding the requirement for the iso
>> context did not seem particularly onerous.  In addition, this has the
>> side benefit of allowing iso queue to be safely called from concurrent
>> user-space threads, which previously was not safe.
>=20
> That looks great.  I was worried that we'd have to grab the lock
> during the entire context tasklet, which would be a problem when we
> have to do the context callback.  But as your patch shows, we only
> need to do it when manipulating the linked list so there's no problem
> there.  Very nice - the only thing I can think of is a stupid
> stylistic nit: I typically have a blank line before the final return
> statement in a function :)
>=20
> Thanks again, David.

I like it too. Only complaint I have at the moment is that it triggers lock=
dep
spew with lockdep validation turned on. Dunno if its a valid complaint, or =
if
there's simply some lockdep annotation required...


=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
[ INFO: possible recursive locking detected ]
2.6.24-0.147.rc7.git2.fc9.fw #1
---------------------------------------------
swapper/0 is trying to acquire lock:
 (&q->lock){++..}, at: [<ffffffff8102e710>] __wake_up+0x22/0x4f

but task is already holding lock:
 (&q->lock){++..}, at: [<ffffffff8102e710>] __wake_up+0x22/0x4f

other info that might help us debug this:
1 lock held by swapper/0:
 #0:  (&q->lock){++..}, at: [<ffffffff8102e710>] __wake_up+0x22/0x4f

stack backtrace:
Pid: 0, comm: swapper Not tainted 2.6.24-0.147.rc7.git2.fc9.fw #1

Call Trace:
 <IRQ>  [<ffffffff810569d2>] __lock_acquire+0x8b4/0xc4d
 [<ffffffff810544ba>] add_lock_to_list+0x78/0xa5
 [<ffffffff81057133>] lock_acquire+0x5a/0x73
 [<ffffffff8102e710>] __wake_up+0x22/0x4f
 [<ffffffff812750e7>] _spin_lock_irqsave+0x2d/0x5e
 [<ffffffff8102e710>] __wake_up+0x22/0x4f
 [<ffffffff810d2373>] ep_poll_safewake+0x8b/0xb6
 [<ffffffff810d31de>] ep_poll_callback+0xb7/0xc1
 [<ffffffff8102c06f>] __wake_up_common+0x41/0x74
 [<ffffffff8102e726>] __wake_up+0x38/0x4f
 [<ffffffff8818a7ca>] :firewire_core:fw_core_handle_request+0x1bd/0x1fa
 [<ffffffff81055c95>] trace_hardirqs_on+0xf0/0x12a
 [<ffffffff881971ed>] :firewire_ohci:handle_ar_packet+0xfb/0x10f
 [<ffffffff88198010>] :firewire_ohci:ar_context_tasklet+0xcd/0xde
 [<ffffffff8103d4cb>] tasklet_action+0x5d/0xb0
 [<ffffffff8103d3ad>] __do_softirq+0x5e/0xe0
 [<ffffffff81053e05>] lock_release_holdtime+0x27/0x49
 [<ffffffff8100d0bc>] call_softirq+0x1c/0x28
 [<ffffffff8100e686>] do_softirq+0x31/0x86
 [<ffffffff8103d30b>] irq_exit+0x4e/0x92
 [<ffffffff8100e819>] do_IRQ+0x13e/0x161
 [<ffffffff8100b053>] default_idle+0x0/0x51
 [<ffffffff8100b053>] default_idle+0x0/0x51
 [<ffffffff8100c446>] ret_from_intr+0x0/0xf
 <EOI>  [<ffffffff8101ce38>] lapic_next_event+0x0/0xa
 [<ffffffff8100b053>] default_idle+0x0/0x51
 [<ffffffff8100b08a>] default_idle+0x37/0x51
 [<ffffffff8100b088>] default_idle+0x35/0x51
 [<ffffffff8100b142>] cpu_idle+0x9e/0xc6
 [<ffffffff814a0b33>] start_kernel+0x301/0x30d
 [<ffffffff814a011d>] _sinittext+0x11d/0x124


--=20
Jarod Wilson
jwilson@redhat.com



--------------enig30B78E0A88EB44ED95A5AD52
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.7 (GNU/Linux)
Comment: Using GnuPG with Fedora - http://enigmail.mozdev.org

iD8DBQFHh5GhtO+bni+75QMRAl9xAJ9lFpg+RYBWW4ipdspEBer/mVi+iQCdGc8u
e866VEfDyGZEDxR02kwrG8g=
=2l1W
-----END PGP SIGNATURE-----

--------------enig30B78E0A88EB44ED95A5AD52--



