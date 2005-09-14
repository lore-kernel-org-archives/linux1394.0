Message-ID: <43289D9B.1080109@monom.org>
From: Daniel Wagner <wagi@monom.org>
MIME-Version: 1.0
Subject: Re: [Freebob-devel] Re: hotplug events missing
References: <200509112318.47650.wagi@monom.org> <4324B040.1040102@s5r6.in-berlin.de> <43253E9F.5090806@monom.org> <432708CA.4040803@dennedy.org> <432720AA.7030806@monom.org> <43273225.7000409@s5r6.in-berlin.de> <43273D6D.7010301@dennedy.org>
In-Reply-To: <43273D6D.7010301@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 14 15:02:00 2005
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, freebob-devel@lists.sourceforge.net

>>I think what Dan meant was to rely only on the already available hotplug 
> 
> 
> Correct. I believe everything desired can be achieve quite easily using 
> existing hotplug and libraw1394 functionality.

Ok, this sounds also good to me. I just wanted to find a more generic
way for the 1394 hotplug events and not to come up with something which
is very freebob specific.

>>"add" event. That event starts a daemon. You could put all high-level 
>>protocol knowledge into such a daemon as you like. And the daemon could 
>>shut itself down as soon as all relevant external nodes were removed.
> 
> 
> Jody McIntyre took issue with a daemon (for seemingly valid reasons), 
> and according to Daniel Wagner's new driver architecture there is no 
> daemon requirement for the freebob or jack functionality (outside jackd 
> itself, of course). So, instead of a daemon, I merely suggest a separate 
> app thread or some inclusion of polling raw1394 in the app's main loop.

If there is generic daemon where application can register plugins or
hotplug scripts which are triggered then this daemon might be not
rejected by the distros. But I really don't know that :)

>>There are still software distribution related problems remaining: First 
>>and foremost, you add dependency on a new kernel feature. Furthermore 
>>you still need to provide enhanced hotplug scripts.

Yep, this is very true.

> I volunteer to look into hal and dbus integration.

Great. Maybe you find out how hal and dbus wants hotplug events handling.

Now, I will write a small daemon which should be started with the first
'add' event and stopped when the last 'removed' event is coming from the
ieee1394 subsystem. The daemon will listen for bus resets and in case of
such an event it will call hotplug scrips in /etc/hotplug.d/ieee1394.
Freebob will install a script under /etc/hotplug.d/ieee1394

cheers,
daniel



