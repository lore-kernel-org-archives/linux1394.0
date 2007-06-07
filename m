Message-ID: <a5536fa20706071009i5ceacf3bsd8202b72bdbfb619@mail.gmail.com>
Date: Thu, 7 Jun 2007 10:09:17 -0700
From: "Russel Hill" <russh347@gmail.com>
Subject: PHY reg timeout
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_9489_22185294.1181236157302"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

------=_Part_9489_22185294.1181236157302
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

This is very odd. We have a machine which has been around a while. It has a
9 firewire devices. Two of them are more-or-less generic Linux boxes. The
remaining 7 are custom hardware. When we power the system down cold (all
devices) and power back up, one of the Linux boxes reports lots of PHY reg
timeouts when we try to initialize the receive contexts (I don't know
exactly . If we reset (or power cycle) just that Linux box, all is well. If
we cold boot with the firewire cables unplugged from this Linux box, then
plug them in, all is well. rmmod hung when I tried it.

Recently we upgraded from 2.6.12 to 2.6.17.3, in that process we upgraded
libraw1394 to svn version 172. There were no significant changes to the
hardware.  Prior to the upgrade, this problem did not occur.

We've built many of these systems. Only 3 of them are experiencing this
problem. Of course, none of them are in a convenient situation for debug.
They run 24/7. Arranging downtime to diagnose this is troublesome. Getting
to them also requires a certain amount of travel.

I have a couple of experiments I'd like to run: can I clear it with a bus
reset from another device, can I track down a specific device or branch of
the topology that seems to correlate with the problem.

I would appreciate any thoughts others might have. In the meantime, I'll
keep trying to reproduce this in the lab.

Thanks,
Russel Hill

------=_Part_9489_22185294.1181236157302
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
MIME-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"

This is very odd. We have a machine which has been around a while. It has a 9 firewire devices. Two of them are more-or-less generic Linux boxes. The remaining 7 are custom hardware. When we power the system down cold (all devices) and power back up, one
of the Linux boxes reports lots of PHY reg timeouts when we try to
initialize the receive contexts (I don&#39;t know exactly . If we reset (or power cycle) just that
Linux box, all is well. If we cold boot with the firewire cables
unplugged from this Linux box, then plug them in, all is well. rmmod
hung when I tried it.<br><br>Recently we upgraded from 2.6.12 to <a href="http://2.6.17.3">2.6.17.3</a>, in that process we upgraded libraw1394 to svn version 172. There were no significant changes to the hardware.&nbsp; Prior to the upgrade, this problem did not occur.
<br><br>We&#39;ve built many of these systems. Only 3 of them are experiencing this problem. Of course, none of them are in a convenient situation for debug. They run 24/7. Arranging downtime to diagnose this is troublesome. Getting to them also requires a certain amount of travel.
<br><br>I have a couple of experiments I&#39;d like to run: can I clear it with a bus reset from another device, can I track down a specific device or branch of the topology that seems to correlate with the problem.<br><br>
I would appreciate any thoughts others might have. In the meantime, I&#39;ll keep trying to reproduce this in the lab.<br><br>Thanks,<br>Russel Hill<br>

------=_Part_9489_22185294.1181236157302--



