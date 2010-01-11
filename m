Date: Mon, 11 Jan 2010 22:25:00 +0100
From: =?ISO-8859-15?Q?H=E5kan_Johansson?= <f96hajo@chalmers.se>
Subject: Re: read_cycle_timer backwards for sub-cycle 0000, 0001
In-Reply-To: <4B4AE827.8090205@s5r6.in-berlin.de>
Message-ID: <alpine.DEB.1.10.1001112115100.4054@org-pc51.fy.chalmers.se>
References: <alpine.DEB.1.10.0912302251280.19198@org-pc51.fy.chalmers.se>
	<4B3BE2B7.5030301@s5r6.in-berlin.de>
	<4B4AE827.8090205@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="276953968-288919289-1263245108=:4054"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Pieter Palmers <pieterp@joow.be>

--276953968-288919289-1263245108=:4054
Content-Type: text/plain; charset="iso-8859-1"; format=flowed
Content-Transfer-Encoding: 8bit



On Mon, 11 Jan 2010, Stefan Richter wrote:

> Stefan Richter wrote on 2009-12-31:
>> This is consistent with what I heard from Pieter (Cc'd) already:  Some
>> controllers do not perform cycle timer register accesses atomically.  In
>> these two examples, the controller missed to show that the cycleTimer
>> part should already be increased.
>>
>> There is also a second failure mode encountered with other controllers:
>> Sometimes the register read returns all zeros.
> [...]
>> We could note these two known hardware quirks in libraw1394's inline
>> function reference documentation.
>
> Or more than that:
>
> As soon as a firewire-cdev client uses the read-cycleTimer ioctl, the
> kernel could start a timer loop which continuously takes cycleTimer
> samples.  This could be done either always or only if the hardware is
> known to be one of the faulty ones.  The loop would be stopped again
> once the last client who ever used the ioctl closed its fd.
>
> The ioctl would be modified to check the currently read cycleTimer based
> on one or two (?) which were read previously and corrects the current
> value accordingly.
>
> With this scheme, only the first ioctl (or first two?) would be
> unreliable.  Or we start the timer loop already at open() if the
> hardware is known buggy.
>
> Plus, we could modify testlibraw like Håkan did.  Then, if we make the
> timer loop conditional on known bad controllers, we could ask end users
> which report problems that could be time stamp related to run that test
> so that we can add new IDs to the driver's controller quirks list.  (As
> Jay already suggested, and as is implemented in the sbp2 drivers, we can
> also provide a module parameter to activate quirk handling at run-time
> as a short-term measure for end users.)
>
> Since we have two not quite unimportant users of this ioctl --- FFADO
> and libdc1394 --- it may be worth to move this workaround for hardware
> bugs into the kernel.  Opinions?
> -- 
> Stefan Richter
> -=====-==-=- ---= -=-==
> http://arcgraph.de/sr/
>

A perhaps simpler alternative to a timer loop could be that known faulty 
hardware does (at least) three measurements in every call, and require the 
midpoint to fit reasonably to an interpolation of the outer two ones.  If 
it does not, redo the measurement.  Also if any of the measurements are 
equal redo.  To simplify further, also if the cycle_seconds or 
cycle_counters are not equal, redo.  (to avoid having to thing about any 
wrap).  The requirement would then be that do_gettimeofday() takes more 
than one/two cycle_offset ticks, to not trip the equality tests.

Something like

for ( i = 0; i < 10; i++)
{
   c1 = GET_CYCLE_COUNTER;
   t1 = do_gettimeofday();
   c2 = GET_CYCLE_COUNTER;
   t2 = do_gettimeofday();
   c3 = GET_CYCLE_COUNTER;

   if (c1 >= c2 || c2 >= c3) // equal or backwards
     continue;
   if (((c1 ^ c2) & 0xfffff000) || ((c2 ^ c3) & 0xfffff000)) // wrap
     continue;

   c_expect = ((c1 & 0xfff) + (c2 & 0xfff)) / 2;

   margin = ((t2 - t1) /* in microseconds */ + 1) * 24;

   if ((c_expect - MARGIN) < (c2 & 0xfff) &&
       (c_expect + MARGIN) > (c2 & 0xfff))
     return success; // using c2 and t2
}
return failure;

the margin I am not so sure about, perhaps safer to do two more 
do_gettimeofday() and then use a t0 and t3.

I'm bogged down in a thesis writing, so have not had any chance to do any 
further tests since last time, just had this approximate idea of how I 
thought about dealing with the issue without having to 'calibrate' the 
clock.

Is there any failure mode which could defy such a check?

Cheers,
Håkan
--276953968-288919289-1263245108=:4054--



