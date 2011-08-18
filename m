MIME-Version: 1.0
Sender: ddennedy@gmail.com
In-Reply-To: <20110813152102.704c524d@stein>
References: <1397386.z0JjEZQvmx@nano> <20110804232458.1fccc379@stein>
	<20110807152018.44efbff0@stein> <2173149.AmF7ZcCkFc@nano>
	<20110812214346.1d768c57@stein> <20110813152102.704c524d@stein>
Date: Wed, 17 Aug 2011 20:15:57 -0700
Message-ID: <CABBVo1k9sGG-fgVWc8yucA=96haQ8Qw+nwij12Wa+FVqSXpNNw@mail.gmail.com>
Subject: Re: [PATCH] firewire: core: handle ack_busy when fetching the Config
	ROM
From: Dan Dennedy <dan@dennedy.org>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: tps <tps@netmaster.dk>, linux1394-devel@lists.sourceforge.net, =?ISO-8859-1?Q?Ren=E9_Fritz?= <rene@colorcube.de>

On Sat, Aug 13, 2011 at 6:21 AM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> On Aug 12 Stefan Richter wrote:
>> On Aug 12 Ren=E9 Fritz wrote:
>> > Is it right that more work has to be done in userland to fix camera co=
ntrol or
>> > can that be done in the module?
>>
>> One sure way to mitigate or even totally eliminate the problems would be
>> to change kino, dvgrab, and whatever other application code, to retry
>> failed read or write requests not immediately but to keep a small pause
>> between retries, at least after errno=3D=3DEAGAIN failures.
> [Whether this is a good way is another question.]
>
> This is what gscanbus does successfully:
>
> #define MAXTRIES 20
> #define DELAY 10000
>
> int cooked1394_read(raw1394handle_t handle, nodeid_t node, nodeaddr_t add=
r,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 size_t length, quadlet_t *buffer) {
> =A0 =A0 =A0 =A0int retval, i;
> =A0 =A0 =A0 =A0for(i=3D0; i<MAXTRIES; i++) {
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0retval =3D raw1394_read(handle, node, addr=
, length, buffer);
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0if( retval >=3D 0 ) return retval; =A0 =A0=
 =A0 =A0/* Everything is OK */
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0DEBUG_ACK_RCODE( raw1394_get_ack(raw1394_g=
et_errcode(handle)),
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0raw1394_get_rcode(raw1394_=
get_errcode(handle)) );
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0if( errno !=3D EAGAIN ) break;
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0usleep(DELAY);
> =A0 =A0 =A0 =A0}
> =A0 =A0 =A0 =A0perror("Error while reading from IEEE1394: ");
> =A0 =A0 =A0 =A0return retval;
> }
>
> Same with write requests. =A0The whole code:
> http://git.berlios.de/cgi-bin/gitweb.cgi?p=3Dgscanbus;a=3Dblob;f=3Draw139=
4util.c;h=3D0df8eff5b2f6e27a7eaa5ac263c001977289b937;hb=3DHEAD
>
> This happens to be almost the same retry strategy as in my kernel patch.
> Coincidence?
>
> (BTW, in my testing of the kernel patch, very very few of the read
> requests afer the first one succeeded without retry, many needed the one
> retry, and some needed even a second retry. =A0 More retries tended to be
> required if I lowered the first retry delay to less than the 10 milli-
> seconds. =A0I did not run extensive tests though to find something optimal
> for the one Panasonic NV-DX110 that I have got here.)
>
> dvgrab and kino use libavc1394 and libiec61883 instead of direct
> libraw1394 calls for this kind of I/O.
>
> This is what libavc1394 does with much lesser success than gscanbus:
>
> /* maximum number of retry attempts on raw1394 async transactions */
> #define MAXTRIES 20
> /* amount of delay in nanoseconds to wait before retrying raw1394 async t=
ransaction */
> #define RETRY_DELAY 20000

I checked the SVN log to see if there was some inadvertent regression,
and it has always been 20us. Obviously, this code was based on
gscanbus, but I have no idea when or how the digression occurred.

>
> int cooked1394_read(raw1394handle_t handle, nodeid_t node, nodeaddr_t add=
r,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0size_t length, quadlet_t *buffer)
> {
> =A0 =A0 =A0 =A0int retval, i;
> =A0 =A0 =A0 =A0struct timespec ts =3D {0, RETRY_DELAY};
> =A0 =A0 =A0 =A0for(i=3D0; i<MAXTRIES; i++) {
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0retval =3D raw1394_read(handle, node, addr=
, length, buffer);
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0if (retval < 0 && errno =3D=3D EAGAIN)
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0nanosleep(&ts, NULL);
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0else
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0return retval;
> =A0 =A0 =A0 =A0}
> =A0 =A0 =A0 =A0return -1;
> }
>
> Same with write requests, and libiec61883 has exactly the same code.
> http://libavc1394.svn.sourceforge.net/viewvc/libavc1394/trunk/libavc1394/=
common/raw1394util.h?revision=3D25&view=3Dmarkup
> http://libavc1394.svn.sourceforge.net/viewvc/libavc1394/trunk/libavc1394/=
common/raw1394util.c?revision=3D54&view=3Dmarkup
> http://dennedy.org/cgi-bin/gitweb.cgi?p=3Ddennedy.org/libiec61883.git;a=
=3Dblob;f=3Dsrc/cooked.c;h=3D6f41618fed4af94ae8aaa5abf189a4e40c01eb9a;hb=3D=
HEAD
>
> Given that we are looking at 10 milliseconds versus mere 20 microseconds
> of delay between retries, then *maybe* it really is true that the
> ieee1394 core driver's additional overhead in transaction completion is
> enough to get far fewer ack-busy failures with the old kernel stack.
> (ohci1394's tasklet wakes ieee1394's khpsbpkt thread which wakes the
> user thread. =A0In contrast, firewire-ohci's tasklet wakes the user thread
> directly.)
>
> In addition to read and write transactions, libiec61883 needs to perform
> lock transactions. =A0These do not have busy retries at all:
>
> int
> iec61883_plug_set(raw1394handle_t h, nodeid_t n, nodeaddr_t a, quadlet_t =
value)
> {
> =A0 =A0 =A0 =A0quadlet_t compare, swap, new;
> =A0 =A0 =A0 =A0int result;
>
> =A0 =A0 =A0 =A0/* get the current register value for comparison */
> =A0 =A0 =A0 =A0result =3D iec61883_plug_get( h, n, a, &compare );
> =A0 =A0 =A0 =A0if (result >=3D 0)
> =A0 =A0 =A0 =A0{
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0/* convert endian */
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0compare =3D htonl(compare);
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0swap =3D htonl(value);
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0result =3D raw1394_lock( h, n, CSR_REGISTE=
R_BASE + a, EXTCODE_COMPARE_SWAP, swap, compare, &new);
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0if (new !=3D compare)
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0result =3D -EAGAIN;
> =A0 =A0 =A0 =A0}
> =A0 =A0 =A0 =A0return result;
> }
>
> Oops, does raw1394_lock write to &new even if it fails? =A0Perhaps it
> does, but if so then it for sure is an undocumented implementation
> detail.
>
> The libiec61883 internal callers of iec61883_plug_set do not check for
> -EAGAIN, they fail without retry.
>
> Dan,
> what is your opinion about the order of magnitude of latency that
> could be accepted by libavc1394 and libiec61883 clients in contexts
> which use the blocking read/ write/ lock transaction APIs? =A0In
> theory, such contexts /should/ be prepared to work with latencies
> in the ballpark of maximum 1394 split transaction timeouts, which
> may be several seconds.

The applications are not picky about the latency, but anything over a
few hundred ms might be exposed in the UI and simply make it
uncomfortable.

> And what might be the best way forward to get these old camcorders
> going? =A0At this point, it looks to me as if there really is nothing
> in firewire-ohci's low-level code or firewire-core's bus management
> code that could impact the issue. =A0So,
> =A0- we could increase the delays in libavc1394's and libiec61883's
> =A0 =A0cooked1394_read/write and add delayed retries to
> =A0 =A0iec61883_plug_set.

I am fine with increasing them to 10 or 20 ms!

> =A0- We could leave these libraries untouched and add delayed retries
> =A0 =A0after ack-busy transaction completions into libraw1394's
> =A0 =A0raw1394_read/write/lock implementations, at least in the juju
> =A0 =A0backend, but maybe even on top of both backends.

Hmm, not sure I like that.

> =A0- We could attempt to add a generic transaction completion delay
> =A0 =A0to firewire-core's transaction infrastructure or cdev
> =A0 =A0infrastructure. =A0Which might be difficult to implement.

or that

> In any case, I really should get down now and alter libraw1394 to
> divert any raw1394_read() calls for the Configuration ROM register
> to firewire-core's config ROM cache. =A0That would cure dvgrab's and
> kino's "rom1394_1 warning: read failed: 0x0000fffff0000414" for

yes, I know to see other thread.

> good. =A0But CMP and FCP accesses may still be an issue then.

Yeah, I have a JVC that does not respond to many AVC FCP requests, and
this might be why. I will give it a try.

> PS:
> My Panasonic NV-DX110 is so old that its user manual describes how the
> i.LINK terminal can be used to digitally transfer video to and from
> "other Digital Video equipment (for example another Movie Camera of the
> same type)", but it nowhere mentions that this can be used to interface
> with personal computers too. =A0Only still image transfer to PCs by means
> of a special RS-232 based interface kit is described in the manual.

I have a PV-DV910, which I bought in 1997, I believe.

--=20
+-DRD-+



