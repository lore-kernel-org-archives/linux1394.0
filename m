Date: Sat, 13 Aug 2011 15:21:02 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: core: handle ack_busy when fetching the
	Config ROM
Message-ID: <20110813152102.704c524d@stein>
In-Reply-To: <20110812214346.1d768c57@stein>
References: <1397386.z0JjEZQvmx@nano> <20110804232458.1fccc379@stein>
	<20110807152018.44efbff0@stein> <2173149.AmF7ZcCkFc@nano>
	<20110812214346.1d768c57@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, tps <tps@netmaster.dk>, Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, =?UTF-8?B?UmVuw6k=?= Fritz <rene@colorcube.de>

On Aug 12 Stefan Richter wrote:
> On Aug 12 Ren=C3=A9 Fritz wrote:
> > Is it right that more work has to be done in userland to fix camera con=
trol or=20
> > can that be done in the module?
>=20
> One sure way to mitigate or even totally eliminate the problems would be
> to change kino, dvgrab, and whatever other application code, to retry
> failed read or write requests not immediately but to keep a small pause
> between retries, at least after errno=3D=3DEAGAIN failures.
[Whether this is a good way is another question.]

This is what gscanbus does successfully:

#define MAXTRIES 20
#define DELAY 10000

int cooked1394_read(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
                 size_t length, quadlet_t *buffer) {
	int retval, i;
	for(i=3D0; i<MAXTRIES; i++) {
		retval =3D raw1394_read(handle, node, addr, length, buffer);
		if( retval >=3D 0 ) return retval;	/* Everything is OK */
		DEBUG_ACK_RCODE( raw1394_get_ack(raw1394_get_errcode(handle)),
			raw1394_get_rcode(raw1394_get_errcode(handle)) );
		if( errno !=3D EAGAIN ) break;
		usleep(DELAY);
	}
	perror("Error while reading from IEEE1394: ");
	return retval;
}

Same with write requests.  The whole code:
http://git.berlios.de/cgi-bin/gitweb.cgi?p=3Dgscanbus;a=3Dblob;f=3Draw1394u=
til.c;h=3D0df8eff5b2f6e27a7eaa5ac263c001977289b937;hb=3DHEAD

This happens to be almost the same retry strategy as in my kernel patch.
Coincidence?

(BTW, in my testing of the kernel patch, very very few of the read
requests afer the first one succeeded without retry, many needed the one
retry, and some needed even a second retry.   More retries tended to be
required if I lowered the first retry delay to less than the 10 milli-
seconds.  I did not run extensive tests though to find something optimal
for the one Panasonic NV-DX110 that I have got here.)

dvgrab and kino use libavc1394 and libiec61883 instead of direct
libraw1394 calls for this kind of I/O.

This is what libavc1394 does with much lesser success than gscanbus:

/* maximum number of retry attempts on raw1394 async transactions */
#define MAXTRIES 20
/* amount of delay in nanoseconds to wait before retrying raw1394 async tra=
nsaction */
#define RETRY_DELAY 20000

int cooked1394_read(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
                    size_t length, quadlet_t *buffer)
{
	int retval, i;
	struct timespec ts =3D {0, RETRY_DELAY};
	for(i=3D0; i<MAXTRIES; i++) {
		retval =3D raw1394_read(handle, node, addr, length, buffer);
		if (retval < 0 && errno =3D=3D EAGAIN)
			nanosleep(&ts, NULL);
		else
			return retval;
	}
	return -1;
}

Same with write requests, and libiec61883 has exactly the same code.
http://libavc1394.svn.sourceforge.net/viewvc/libavc1394/trunk/libavc1394/co=
mmon/raw1394util.h?revision=3D25&view=3Dmarkup
http://libavc1394.svn.sourceforge.net/viewvc/libavc1394/trunk/libavc1394/co=
mmon/raw1394util.c?revision=3D54&view=3Dmarkup
http://dennedy.org/cgi-bin/gitweb.cgi?p=3Ddennedy.org/libiec61883.git;a=3Db=
lob;f=3Dsrc/cooked.c;h=3D6f41618fed4af94ae8aaa5abf189a4e40c01eb9a;hb=3DHEAD

Given that we are looking at 10 milliseconds versus mere 20 microseconds
of delay between retries, then *maybe* it really is true that the
ieee1394 core driver's additional overhead in transaction completion is
enough to get far fewer ack-busy failures with the old kernel stack.
(ohci1394's tasklet wakes ieee1394's khpsbpkt thread which wakes the
user thread.  In contrast, firewire-ohci's tasklet wakes the user thread
directly.)

In addition to read and write transactions, libiec61883 needs to perform
lock transactions.  These do not have busy retries at all:

int
iec61883_plug_set(raw1394handle_t h, nodeid_t n, nodeaddr_t a, quadlet_t va=
lue)
{
	quadlet_t compare, swap, new;
	int result;
=09
	/* get the current register value for comparison */
	result =3D iec61883_plug_get( h, n, a, &compare );
	if (result >=3D 0)
	{
		/* convert endian */
		compare =3D htonl(compare);
		swap =3D htonl(value);
		result =3D raw1394_lock( h, n, CSR_REGISTER_BASE + a, EXTCODE_COMPARE_SWA=
P, swap, compare, &new);
		if (new !=3D compare)
			result =3D -EAGAIN;
	}
	return result;
}

Oops, does raw1394_lock write to &new even if it fails?  Perhaps it
does, but if so then it for sure is an undocumented implementation
detail.

The libiec61883 internal callers of iec61883_plug_set do not check for
-EAGAIN, they fail without retry.

Dan,
what is your opinion about the order of magnitude of latency that
could be accepted by libavc1394 and libiec61883 clients in contexts
which use the blocking read/ write/ lock transaction APIs?  In
theory, such contexts /should/ be prepared to work with latencies
in the ballpark of maximum 1394 split transaction timeouts, which
may be several seconds.

And what might be the best way forward to get these old camcorders
going?  At this point, it looks to me as if there really is nothing
in firewire-ohci's low-level code or firewire-core's bus management
code that could impact the issue.  So,
  - we could increase the delays in libavc1394's and libiec61883's
    cooked1394_read/write and add delayed retries to
    iec61883_plug_set.
  - We could leave these libraries untouched and add delayed retries
    after ack-busy transaction completions into libraw1394's
    raw1394_read/write/lock implementations, at least in the juju
    backend, but maybe even on top of both backends.
  - We could attempt to add a generic transaction completion delay
    to firewire-core's transaction infrastructure or cdev
    infrastructure.  Which might be difficult to implement.

In any case, I really should get down now and alter libraw1394 to
divert any raw1394_read() calls for the Configuration ROM register
to firewire-core's config ROM cache.  That would cure dvgrab's and
kino's "rom1394_1 warning: read failed: 0x0000fffff0000414" for
good.  But CMP and FCP accesses may still be an issue then.

PS:
My Panasonic NV-DX110 is so old that its user manual describes how the
i.LINK terminal can be used to digitally transfer video to and from
"other Digital Video equipment (for example another Movie Camera of the
same type)", but it nowhere mentions that this can be used to interface
with personal computers too.  Only still image transfer to PCs by means
of a special RS-232 based interface kit is described in the manual.

PPS:
On a totally unrelated note, here somebody describes some cool hacks
around that RS-232 connection:  http://dvzone.tripod.com/id8.htm
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D=3D =3D--- -=3D=3D-=3D
http://arcgraph.de/sr/



