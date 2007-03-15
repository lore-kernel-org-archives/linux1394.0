Message-ID: <45F9780E.4000509@s5r6.in-berlin.de>
Date: Thu, 15 Mar 2007 17:45:02 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 6/6] Add ref-counting for sbp2_device and hold a ref while
	we have work scheduled.
References: <11739080981462-git-send-email-krh@redhat.com>	
	<1173908104316-git-send-email-krh@redhat.com>	
	<11739081041564-git-send-email-krh@redhat.com>	
	<11739081051218-git-send-email-krh@redhat.com>	
	<11739081052510-git-send-email-krh@redhat.com>	
	<117390810625-git-send-email-krh@redhat.com>	
	<45F87D08.6030400@s5r6.in-berlin.de>
	<59ad55d30703150906v9cc7795oe44f00b7fa5b177c@mail.gmail.com>
In-Reply-To: <59ad55d30703150906v9cc7795oe44f00b7fa5b177c@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>
Cc: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@redhat.com>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian Høgsberg wrote:
>> > @@ -650,10 +670,14 @@ static int sbp2_probe(struct device *dev)
>> >                         unit->device.bus_id,
>> >                         sd->workarounds, firmware_revision, model);
>> >
>> > +     get_device(&unit->device);
>> > +
>> >       /* We schedule work to do the login so we can easily
>> > -      * reschedule retries. */
>> > +      * reschedule retries. Always get the ref before scheduling
>> > +      * work.*/
>> >       INIT_DELAYED_WORK(&sd->work, sbp2_login);
>> > -     schedule_delayed_work(&sd->work, 0);
>> > +     if (schedule_delayed_work(&sd->work, 0))
>> > +             kref_get(&sd->kref);
>> >
>> >       return 0;
>> >  }
[...]
> Wether I get the ref
> before or after scheduling doesn't actually matter, since I hold a
> reference throughout the duration of the callback.  Put another way,
> if it was unsafe to get the ref after scheduling it's also unsafe to
> get it before.  I'd just change the comment to something like:
> 
>   "Unless the work is already scheduled, we take a references to the
> sbp2_device, which will be put once the work finishes."

  - sbp2_probe or sbp2_update schedules the work but didn't _get the
    sd yet.
  - sbp2_probe or sbp2_update is preempted.
  - The work does its part, then _puts the sd.
  - sd's use count drops to zero. (If that was impossible for some
    reason, the _gets and _puts you added were not necessary in the
    first place.)
  - sd is discarded.
  - sbp2_probe or sbp2_update comes back and likes to _get the sd.

Extremely unlikely but not guaranteedly impossible, or is it?

I mean, /if/ we have the laudable idea to reference-count shared data,
we do it in a way so that race conditions are impossible rather than
just extremely unlikely.
-- 
Stefan Richter
-=====-=-=== --== -====
http://arcgraph.de/sr/



