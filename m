MIME-Version: 1.0
Sender: ddennedy@gmail.com
In-Reply-To: <CABBVo1n71dkhdt3zQxjjzzRibQG6cuL0JrQsZ8-aAgSr2xHpOg@mail.gmail.com>
References: <1397386.z0JjEZQvmx@nano> <20110804232458.1fccc379@stein>
	<20110807152018.44efbff0@stein> <2173149.AmF7ZcCkFc@nano>
	<20110812214346.1d768c57@stein> <20110813152102.704c524d@stein>
	<20110813174420.34d342d8@stein> <20110813185405.5e627915@stein>
	<CABBVo1n71dkhdt3zQxjjzzRibQG6cuL0JrQsZ8-aAgSr2xHpOg@mail.gmail.com>
Date: Wed, 17 Aug 2011 22:33:24 -0700
Message-ID: <CABBVo1mxJ0PMmzMB+eeBddLA3xiGCfbFp7EFuiJLzD8qhMffhA@mail.gmail.com>
Subject: Re: [PATCH libraw1394] retry raw1394_read/write/lock/lock64 with
	delays after ack-busy
From: Dan Dennedy <dan@dennedy.org>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Aug 17, 2011 at 8:24 PM, Dan Dennedy <dan@dennedy.org> wrote:
> On Sat, Aug 13, 2011 at 9:54 AM, Stefan Richter
> <stefanr@s5r6.in-berlin.de> wrote:
>> Applications or higher-level libraries have retry strategies of their own
>> in place, but they don't work too well sometimes. =A0For example, old
>> Panasonic camcorders require pauses in the order of several milliseconds
>> between response of a former transaction and request of the next one,
>> but libavc1394 and libiec61883 retry already after 20 microseconds.
>>
>> This change cures all FCP transaction failures ("send oops") in kino and
>> dvgrab that I was getting with Panasonic NV-DX110.
>>
>> The additional latency in raw1394_read/write/lock/lock64 appears to be
>> the better alternative compared to terminal I/O failures. =A0Besides, a
>> caller of this blocking request API should at least in theory be
>> prepared to cope with transaction durations in the order of a few second=
s.
>
> OK, even though I said I preferred libavc1394 in previous reply, maybe
> it is nicer to let all users of libraw1394 benefit, and the change
> should be negligible to other applications for your reasons below.

I tested this, and it did not significantly improve the behavior of
AV/C transport commands on my problematic JVC camera. However, any
additional delays it imposed were not noticeable,and I am satisfied
with the confirmation reports from all of the testers.
What did improve AV/C reliability was to disable (in code) transport
status polling (every 125 ms) and transport status tests prior to
issuing a command (prevents issues like play twice =3D play slow).
Doubling the polling interval and inserting a 250ms sleep between test
and command did not help.

>
>> IEEE 1394 specifies split transaction timeouts of up to 8 seconds. =A0An
>> application which needs more control should use the non-blocking request
>> API, i.e. raw1394_start_read/write/lock/lock64.
>>
>> We specifically only retry after ack-busy, not after any of the other
>> types of transaction failures that may or may not succeed if retried.
>>
>> This change is only done in the firewire-core backend (a.k.a. juju).
>> The same could be added to the raw1394 backend (a.k.a. linux1394) but is
>> not as important there, perhaps because transaction completion latency
>> in the ieee1394 core very much increases the success rate of existing
>> retry code in libavc1394 and friends.
>
> fine with me
>
>> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
>> ---
>> With this and the kernel patch, dvgrab, kdenlive, and kino work fine for=
 me.
>>
>> =A0src/fw.c | =A0 25 ++++++++++++++++++++++++-
>> =A01 files changed, 24 insertions(+), 1 deletions(-)
>>
>> diff --git a/src/fw.c b/src/fw.c
>> index fc51e2f..aeb1f37 100644
>> --- a/src/fw.c
>> +++ b/src/fw.c
>> @@ -1281,7 +1281,7 @@ sync_callback(raw1394handle_t handle, void *data, =
raw1394_errcode_t err)
>> =A0}
>>
>> =A0static int
>> -send_request_sync(raw1394handle_t handle, int tcode,
>> +_send_request_sync(raw1394handle_t handle, int tcode,
>> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0nodeid_t node, nodeaddr_t addr,
>> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0size_t in_length, void *in, size_t ou=
t_length, void *out)
>> =A0{
>> @@ -1309,6 +1309,29 @@ send_request_sync(raw1394handle_t handle, int tco=
de,
>> =A0 =A0 =A0 =A0return (errno ? -1 : 0);
>> =A0}
>>
>> +static int
>> +send_request_sync(raw1394handle_t handle, int tcode,
>> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 nodeid_t node, nodeaddr_t addr,
>> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 size_t in_length, void *in, size_t out=
_length, void *out)
>> +{
>> + =A0 =A0 =A0 fw_handle_t fwhandle =3D handle->mode.fw;
>> + =A0 =A0 =A0 int i, ret;
>> +
>> + =A0 =A0 =A0 /*
>> + =A0 =A0 =A0 =A0* Retry after ack-busy, but give the responder some bre=
athing room.
>> + =A0 =A0 =A0 =A0* 10 ms delay between retries is proper for ancient cam=
corders.
>> + =A0 =A0 =A0 =A0*/
>> + =A0 =A0 =A0 for (i =3D 1; ; i++) {
>> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 ret =3D _send_request_sync(handle, tcode, =
node, addr,
>> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0in_length, in, out_length, out);
>> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 if (ret =3D=3D 0 || i =3D=3D 10 || fwhandl=
e->err !=3D -RCODE_BUSY)
>> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 break;
>> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 usleep(i * 10000);
>
> man usleep says
>
> =A0 =A0 =A0 4.3BSD, POSIX.1-2001. =A0POSIX.1-2001 declares =A0this =A0fun=
ction =A0obsolete;
> =A0 =A0 =A0 use =A0nanosleep(2) =A0instead. =A0 POSIX.1-2008 removes the =
specification of
> =A0 =A0 =A0 usleep().
>
>
>> + =A0 =A0 =A0 }
>> +
>> + =A0 =A0 =A0 return ret;
>> +}
>> +
>> =A0int
>> =A0read_config_rom(fw_handle_t handle, nodeid_t node, nodeaddr_t addr,
>> =A0 =A0 =A0 =A0 =A0 =A0 size_t length, quadlet_t *buffer)
>> --
>> 1.7.3.4
>>
>>
>>
>> --
>> Stefan Richter
>> -=3D=3D=3D=3D=3D-=3D=3D-=3D=3D =3D--- -=3D=3D-=3D
>> http://arcgraph.de/sr/
>>
>
>
>
> --
> +-DRD-+
>



--=20
+-DRD-+



